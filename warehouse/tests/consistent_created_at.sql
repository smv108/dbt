SELECT 
    *
FROM
    {{ ref('dim_listings_cleansed') }} as dlc
    INNER JOIN
    {{ ref('fct_reviews') }} as fr
    ON dlc.LISTING_ID = fr.LISTING_ID
WHERE CREATED_AT > REVIEW_DATE
LIMIT 10