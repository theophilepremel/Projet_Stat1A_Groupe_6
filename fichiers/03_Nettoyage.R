loto <- loto_row |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

loto <- loto |>
  select(
    -date_de_forclusion,
    -numero_7,
    -devise,
    -...50)

saving_path = 'diffusion/projet/input/loto.csv'

aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = saving_path,
  bucket = bucket_name,
  opts = list("region" = "")
)
