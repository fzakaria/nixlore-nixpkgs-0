From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: set __structuredAttrs = true;
Date: Wed, 17 Jun 2026 08:14:03 +0000
Message-ID: <532542.c4727579994@nixpkgs.nixlore.dev>
In-Reply-To: <532542@nixpkgs.nixlore.dev>
References: <532542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532542#issuecomment-4727579994
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532542`
Commit: `260f0e04edcccf1a9c133ec4e5ad47c0541d81b5`

---
### `x86_64-linux`

  :x: 90 packages failed to build:

- terraform-providers.a10networks_thunder
- terraform-providers.aegirhealth_netlify
- terraform-providers.aliyun_alicloud
- terraform-providers.aminueza_minio
- terraform-providers.argoproj-labs_argocd
- terraform-providers.baidubce_baiducloud
- terraform-providers.bpg_proxmox
- terraform-providers.brightbox_brightbox
- terraform-providers.camptocamp_pass
- terraform-providers.cloudflare_cloudflare
- terraform-providers.cullenmcdermott_porkbun
- terraform-providers.cyrilgdn_postgresql
- terraform-providers.cyrilgdn_rabbitmq
- terraform-providers.datadog_datadog
- terraform-providers.datadrivers_nexus
- terraform-providers.determinatesystems_hydra
- terraform-providers.dmacvicar_libvirt
- terraform-providers.drfaust92_bitbucket
- terraform-providers.e-breuninger_netbox
- terraform-providers.exoscale_exoscale
- terraform-providers.f5networks_bigip
- terraform-providers.flexibleenginecloud_flexibleengine
- terraform-providers.gavinbunney_kubectl
- terraform-providers.grafana_grafana
- terraform-providers.gridscale_gridscale
- terraform-providers.hashicorp_aws
- terraform-providers.hashicorp_awscc
- terraform-providers.hashicorp_azuread
- terraform-providers.hashicorp_azurerm
- terraform-providers.hashicorp_google
- terraform-providers.hashicorp_google-beta
- terraform-providers.hashicorp_helm
- terraform-providers.hashicorp_kubernetes
- terraform-providers.hashicorp_local
- terraform-providers.hashicorp_nomad
- terraform-providers.hashicorp_null
- terraform-providers.hashicorp_random
- terraform-providers.huaweicloud_huaweicloud
- terraform-providers.ibm-cloud_ibm
- terraform-providers.icinga_icinga2
- terraform-providers.infobloxopen_infoblox
- terraform-providers.integrations_github
- terraform-providers.jfrog_project
- terraform-providers.jianyuan_sentry
- terraform-providers.joneshf_openwrt
- terraform-providers.keycloak_keycloak
- terraform-providers.kislerdm_neon
- terraform-providers.launchdarkly_launchdarkly
- terraform-providers.linode_linode
- terraform-providers.lxc_incus
- terraform-providers.maxlaverse_bitwarden
- terraform-providers.metio_migadu
- terraform-providers.mongey_kafka
- terraform-providers.mongey_kafka-connect
- terraform-providers.mongodb_mongodbatlas
- terraform-providers.namecheap_namecheap
- terraform-providers.nats-io_jetstream
- terraform-providers.newrelic_newrelic
- terraform-providers.ns1-terraform_ns1
- terraform-providers.numtide_linuxbox
- terraform-providers.numtide_secret
- terraform-providers.nutanix_nutanix
- terraform-providers.okta_okta
- terraform-providers.oktadeveloper_oktaasa
- terraform-providers.opennebula_opennebula
- terraform-providers.opentelekomcloud_opentelekomcloud
- terraform-providers.opsgenie_opsgenie
- terraform-providers.oracle_oci
- terraform-providers.ovh_ovh
- terraform-providers.pagerduty_pagerduty
- terraform-providers.pan-net_powerdns
- terraform-providers.poseidon_matchbox
- terraform-providers.rancher_rancher2
- terraform-providers.rootlyhq_rootly
- terraform-providers.rundeck_rundeck
- terraform-providers.sacloud_sakuracloud
- terraform-providers.sap-cloud-infrastructure_sci
- terraform-providers.scaleway_scaleway
- terraform-providers.scottwinkler_shell
- terraform-providers.selectel_selectel
- terraform-providers.splunk-terraform_signalfx
- terraform-providers.telmate_proxmox
- terraform-providers.tenstad_remote
- terraform-providers.terraform-lxd_lxd
- terraform-providers.terraform-provider-openstack_openstack
- terraform-providers.terraform-routeros_routeros
- terraform-providers.topicusonderwijs_octodns
- terraform-providers.trozz_pocketid
- terraform-providers.wgebis_mailgun
- terraform_plugins_test

  :white_check_mark: 78 packages built:

- terraform-providers.aiven_aiven
- terraform-providers.akamai_akamai
- terraform-providers.auth0_auth0
- terraform-providers.aviatrixsystems_aviatrix
- terraform-providers.awakesecurity_dhall
- terraform-providers.buildkite_buildkite
- terraform-providers.carlpett_sops
- terraform-providers.checkly_checkly
- terraform-providers.ciscodevnet_aci
- terraform-providers.ciscodevnet_ciscoasa
- terraform-providers.clementblaise_age
- terraform-providers.clevercloud_clevercloud
- terraform-providers.cloudamqp_cloudamqp
- terraform-providers.cloudfoundry-community_cloudfoundry
- terraform-providers.cloudposse_utils
- terraform-providers.cloudscale-ch_cloudscale
- terraform-providers.constellix_constellix
- terraform-providers.denoland_deno
- terraform-providers.digitalocean_digitalocean
- terraform-providers.dnsimple_dnsimple
- terraform-providers.dnsmadeeasy_dme
- terraform-providers.dopplerhq_doppler
- terraform-providers.equinix_equinix
- terraform-providers.fastly_fastly
- terraform-providers.fortinetdev_fortios
- terraform-providers.gitlabhq_gitlab
- terraform-providers.go-gandi_gandi
- terraform-providers.go-gitea_gitea
- terraform-providers.goharbor_harbor
- terraform-providers.hashicorp_archive
- terraform-providers.hashicorp_cloudinit
- terraform-providers.hashicorp_consul
- terraform-providers.hashicorp_dns
- terraform-providers.hashicorp_external
- terraform-providers.hashicorp_http
- terraform-providers.hashicorp_tfe
- terraform-providers.hashicorp_time
- terraform-providers.hashicorp_tls
- terraform-providers.hashicorp_vault
- terraform-providers.hashicorp_vsphere
- terraform-providers.heroku_heroku
- terraform-providers.hetznercloud_hcloud
- terraform-providers.jfrog_artifactory
- terraform-providers.joyent_triton
- terraform-providers.kreuzwerker_docker
- terraform-providers.loafoe_htpasswd
- terraform-providers.loafoe_ssh
- terraform-providers.marcofranssen_dexidp
- terraform-providers.nbering_ansible
- terraform-providers.pablovarela_slack
- terraform-providers.phillbaker_elasticsearch
- terraform-providers.poseidon_ct
- terraform-providers.sap_btp
- terraform-providers.siderolabs_talos
- terraform-providers.skytap_skytap
- terraform-providers.snowflake-labs_snowflake
- terraform-providers.spacelift-io_spacelift
- terraform-providers.spotinst_spotinst
- terraform-providers.statuscakedev_statuscake
- terraform-providers.sumologic_sumologic
- terraform-providers.sysdiglabs_sysdig
- terraform-providers.tailscale_tailscale
- terraform-providers.temporalio_temporalcloud
- terraform-providers.tencentcloudstack_tencentcloud
- terraform-providers.terra-farm_virtualbox
- terraform-providers.timohirt_hetznerdns
- terraform-providers.turbot_turbot
- terraform-providers.ubiquiti-community_unifi
- terraform-providers.ucloud_ucloud
- terraform-providers.vancluever_acme
- terraform-providers.venafi_venafi
- terraform-providers.vinyldns_vinyldns
- terraform-providers.vmware_avi
- terraform-providers.vmware_vcd
- terraform-providers.vmware_wavefront
- terraform-providers.vpsfreecz_vpsadmin
- terraform-providers.vultr_vultr
- terraform-providers.yandex-cloud_yandex

---
WARNING: Some logs were not included in this report: there were too many.
