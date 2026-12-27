#
# A VMs group for testing. Deployed manually. Share the same terragrun-hook and tf-state.
#
unit "cluster" {
  source = "${get_repo_root()}/terraform/catalog/units/vms"
  path   = "vms"

  values = {
    proxmox_node_name = "pve1"
    disk_name         = "tank"
    cloud_image_info  = ["synology", "debian-13-generic-amd64-20260831-2587.qcow2.img"]
    description       = "Managed by Terragrunt."
    # env = "prod" to be used when a generic Ansible playbook is available
    tags = ["vm", "terrageunt"]
    cluster = [
      {
        name  = "relay"
        size  = "small"
        count = 1
        macs  = ["6e:c4:c8:60:2c:7b"]
        vmids = [100]
      },
    ]
  }
}
