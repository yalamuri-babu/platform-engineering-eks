provider "aws" {
  region = var.region
}

module "vpc" {
  source = "../../modules/vpc"

  region         = var.region
  name           = var.name
  environment    = var.environment
  vpc_cidr       = var.vpc_cidr
  public_subnets = var.public_subnets
  azs            = var.azs
}
