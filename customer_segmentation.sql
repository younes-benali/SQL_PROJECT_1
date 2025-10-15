WITH customer_ltv AS (
SELECT 
      customerkey,
      cleaned_name,
      SUM(total_net_revenue ) AS total_ltv
      

FROM cohort_analysis  
GROUP BY 
         customerkey,
         cleaned_name
         
   ),

   median AS (
SELECT 
PERCENTILE_CONT(0.75)  WITHIN GROUP (ORDER BY total_ltv) AS mediane_75,
PERCENTILE_CONT(0.25)  WITHIN GROUP (ORDER BY total_ltv) AS mediane_25
FROM customer_ltv

),
  customer_seg AS (
SELECT 
      customerkey,
      cleaned_name,
      total_ltv,
      CASE
      	  WHEN  total_ltv >  mediane_75 THEN '3- HIGH VALUE' 
      	  WHEN  total_ltv <  mediane_25 THEN '1- LOW VALUE' 
      	  ELSE '2- MID VALUE'
      END AS customer_segment
      

FROM customer_ltv,
     median
GROUP BY 
         customerkey,
         cleaned_name,
         total_ltv,
         customer_segment

)

SELECT 
      customer_segment,
      SUM(total_ltv) AS ltv_total,
      COUNT(DISTINCT customerkey) AS customer_count,
      AVG(total_ltv)
     
FROM customer_seg  
      
GROUP BY customer_segment      

