-- Projeto: Análise de ROI de Marketing Digital
-- Objetivo: Limpar os nomes dos canais (padronização) e calcular o ROI por canal

SELECT 
    CASE 
        WHEN UPPER(m.canal) LIKE 'INST%' OR UPPER(m.canal) = 'IG' THEN 'Instagram'
        WHEN UPPER(m.canal) LIKE 'GOOG%' OR UPPER(m.canal) = 'G-ADS' THEN 'Google Ads'
        WHEN UPPER(m.canal) LIKE 'FACE%' OR UPPER(m.canal) = 'FB' THEN 'Facebook'
        ELSE m.canal 
    END AS canal_limpo,
    SUM(m.investimento) AS total_gasto,
    SUM(v.valor_venda) AS total_ganho,
    -- Cálculo do ROI: ((Ganho - Custo) / Custo) * 100
    ROUND(((SUM(v.valor_venda) - SUM(m.investimento)) / NULLIF(SUM(m.investimento), 0)) * 100, 2) AS roi_porcentagem
FROM marketing_ads m
INNER JOIN vendas_crm v ON m.id_campanha = v.id_campanha
GROUP BY canal_limpo
ORDER BY roi_porcentagem DESC;
