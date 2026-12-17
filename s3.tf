module "s3_deploy_bucket" {
  source                                = "terraform-aws-modules/s3-bucket/aws"
  version                               = "3.15.1"
  bucket                                = "ps-sandpit-deploy"
  control_object_ownership              = true
  object_ownership                      = "BucketOwnerEnforced"
  block_public_policy                   = true
  block_public_acls                     = true
  ignore_public_acls                    = true
  restrict_public_buckets               = true
  attach_deny_insecure_transport_policy = true
  lifecycle_rule = [
    {
      id     = "clean-images"
      status = "Enabled"
      filter = {
        prefix = "images/"
      }
      expiration = {
        days = 60
      }
      noncurrent_version_expiration = {
        noncurrent_days = 60
      }
    },
    {
      id     = "clean-pipeline"
      status = "Enabled"
      filter = {
        prefix = "pipelines/"
      }
      noncurrent_version_expiration = {
        noncurrent_days = 60
      }
    },
    {
      id     = "clean-codebuild"
      status = "Enabled"
      filter = {
        prefix = "codebuild/"
      }
      noncurrent_version_expiration = {
        noncurrent_days = 60
      }
    },
    {
      id     = "clean-terraform"
      status = "Enabled"
      filter = {
        prefix = "tfstates/"
      }
      noncurrent_version_expiration = {
        noncurrent_days = 30
      }
    }
  ]
  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        #kms_master_key_id = module.kms_s3.key_arn
        sse_algorithm     = "AES256"
      }
    }
  }

  versioning = {
    enabled = true
  }


}
