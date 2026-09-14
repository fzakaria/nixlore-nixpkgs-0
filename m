From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbao: 2.6.2 -> 2.7.0, openbaoPlugins: init, nixos/openbao: add plugins option
Date: Mon, 14 Sep 2026 13:46:27 +0000
Message-ID: <562994.c5664984736@nixpkgs.nixlore.dev>
In-Reply-To: <562994@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994#issuecomment-5664984736
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 562994`
Commit: [`b41e57ea3bd72a9d50d07b10524e881e65449bce`](https://github.com/NixOS/nixpkgs/commit/b41e57ea3bd72a9d50d07b10524e881e65449bce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b41e57ea3bd72a9d50d07b10524e881e65449bce..pull/562994/head))
Merge: [`f57b5cf64d3d4adf54946b7f53144487483af779`](https://github.com/NixOS/nixpkgs/commit/f57b5cf64d3d4adf54946b7f53144487483af779)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/34846818942/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xrzfwrxmp788vn25gqif9vmika6x6yhd-openbao-plugin-secrets-gcpkms-0.21.0 \
  /nix/store/bfpyngrjjh1zf7kb7ydlh419i77biaqd-openbao-plugin-kms-aws-0.1.0 \
  /nix/store/na75nz9zs24jbfjxwzy4qax73wfkhph9-openbao-plugin-auth-aws-0.1.1 \
  /nix/store/lnphh03j5lm03vmm16nlyzdlhvcvm42r-vault-plugin-secrets-gitlab-0.12.1 \
  /nix/store/w006nqpcfb2m4r3xql09g22y3dz5bkcr-openbao-2.7.0-beta20260909 \
  /nix/store/1i25cdzsk0kli6q04zknsy964qp39zg8-openbao-plugin-auth-azure-0.23.0 \
  /nix/store/c5dn37cj17z6g3n1j2dc5yxadn4pm7ba-openbao-plugin-secrets-consul-0.1.1 \
  /nix/store/1h7cw0a7qnsy8md6smc6cvnarzhbfb22-openbao-plugin-auth-gcp-0.22.0 \
  /nix/store/8bjwmz4hds38qv8cr3s1klw037wzx24f-openbao-plugin-kms-alicloud-0.1.1 \
  /nix/store/xhx3xrlvx72r1mbj1wrsz5c4vqr1wai9-openbao-plugin-kms-ovhcloud-0.0.1 \
  /nix/store/4hvvw68j9rl19fl7iay94f02aa1fvss3-openbao-plugin-secrets-aws-0.3.1 \
  /nix/store/54di056z2yr38mf36zjv925qm0g1vwvl-openbao-plugin-auth-github-0.0.1 \
  /nix/store/z2k6zxlrblhfvdfi5ras7b0d2x65m483-openbao-plugin-kms-oci-0.1.0 \
  /nix/store/8pz6g08ci8bc0aya2a26ngfzmhymjrp3-openbao-plugin-secrets-gcp-0.23.1 \
  /nix/store/nynz2qyz39w56qddvrcdhc8mq1d4jiwf-openbao-plugin-kms-tcloudpublic-0.0.1 \
  /nix/store/bsg556niqdh8ac838syrvcx7gbkf28c0-openbao-plugin-kms-azure-0.1.0 \
  /nix/store/x4qx4fxh2la85rkdwdxlk866sc9s590x-openbao-plugin-secrets-oauthapp-3.4.0 \
  /nix/store/qvv2i45qkrygx4kaiw4flvmbd8l317l7-openbao-plugin-secrets-azure-0.23.0 \
  /nix/store/qwqp78ycsdwgmjqrgsbs8a90rl5hqak1-openbao-plugin-database-mongodb-0.0.1 \
  /nix/store/n9g6cangkgj5gp09q09sxsgv5a0na10x-openbao-plugin-kms-pkcs11-0.2.0 \
  /nix/store/6npw1sf7m52q1kgykcla5r4bcdbacwn6-openbao-plugin-secrets-nomad-0.1.6 \
  /nix/store/c1xhpgp9xc4j7dfd6cigb1xqw48ci74q-openbao-plugin-kms-gcp-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qn4ks2c7x3p7ybbvd46sch4gkx33myf8-openbao-plugin-secrets-azure-0.23.0 \
  /nix/store/3ij5w8kdvnhim40giwkl3hy5yjf39pfj-openbao-plugin-kms-oci-0.1.0 \
  /nix/store/0c6y6s0zlxva2gl4ccy3l1x98ms1kl33-openbao-plugin-secrets-consul-0.1.1 \
  /nix/store/k64ifhvnmym8zj0fywbhgympp3fy005f-openbao-plugin-auth-github-0.0.1 \
  /nix/store/ijpf9i97r9zj567fnbckc2nnd3iyqgbk-openbao-plugin-kms-ovhcloud-0.0.1 \
  /nix/store/hlbz6ryfjfzzfy9pzx72s3qy277r9dpv-openbao-plugin-secrets-gcp-0.23.1 \
  /nix/store/k69c7qm5wfd2smkzavnlplb0v9p166ck-openbao-plugin-kms-tcloudpublic-0.0.1 \
  /nix/store/w2rknh4yi305k0jb9qvd422yd6xm5q79-openbao-plugin-database-mongodb-0.0.1 \
  /nix/store/v3vi8nrpfbrr7wa390zk5whd1han1pgs-openbao-2.7.0-beta20260909 \
  /nix/store/7f26fbxxi2d5k37g3wld1zrdmfd2wbc2-openbao-plugin-kms-azure-0.1.0 \
  /nix/store/ncb7gdai5a36ca4n9klpm2742inznlz9-openbao-plugin-secrets-aws-0.3.1 \
  /nix/store/81yqwlrc93zirvhsw9d05h1my38hakyp-openbao-plugin-kms-alicloud-0.1.1 \
  /nix/store/j8nx4l53vkgsr8hb2vr8q9lmxiyn7w3m-openbao-plugin-kms-gcp-0.1.0 \
  /nix/store/w0kdk9smgv2hiw16pj5sr5wc19g6jl4n-openbao-plugin-kms-pkcs11-0.2.0 \
  /nix/store/sb5qja130l8s916n8mpp1s5l912dlmxq-openbao-plugin-secrets-gcpkms-0.21.0 \
  /nix/store/2b0m1rkpn42x5s73kjrk737gxx1yxdzh-openbao-plugin-auth-aws-0.1.1 \
  /nix/store/rsckhbn6mkbfrawl7x3cych0n5dg4yhc-openbao-plugin-secrets-oauthapp-3.4.0 \
  /nix/store/bcc0idjk8c6gw7jyqpfrfl5ypx3957az-openbao-plugin-secrets-nomad-0.1.6 \
  /nix/store/3rgfqr6mhp2gggmzavn9s9spr4034r4s-vault-plugin-secrets-gitlab-0.12.1 \
  /nix/store/8nrvmfdjcc7998vfk6hygavlahwcpry4-openbao-plugin-auth-gcp-0.22.0 \
  /nix/store/nmq3q2wj946i382bc70ngzb0ry4mnjd0-openbao-plugin-auth-azure-0.23.0 \
  /nix/store/6224y5cda7jggqxic8f984vzj959kch6-openbao-plugin-kms-aws-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/h0bgfg3gbaj5rfv7bjqyz2qzbs77s6w5-vault-plugin-secrets-gitlab-0.12.1 \
  /nix/store/wl5f7z598ni3f6c72ij80jahpla25ri3-openbao-2.7.0-beta20260909 \
  /nix/store/4qxxz8z630mxgk3mxqf8gxv393pn0530-openbao-plugin-secrets-oauthapp-3.4.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 22 packages built:

- openbao
- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.database-mongodb
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-pkcs11
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-gitlab
- openbaoPlugins.secrets-nomad
- openbaoPlugins.secrets-oauthapp

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 22 packages built:

- openbao
- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.database-mongodb
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-pkcs11
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-gitlab
- openbaoPlugins.secrets-nomad
- openbaoPlugins.secrets-oauthapp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 18 packages failed to build:

- openbaoPlugins.auth-aws
- openbaoPlugins.auth-azure
- openbaoPlugins.auth-gcp
- openbaoPlugins.auth-github
- openbaoPlugins.database-mongodb
- openbaoPlugins.kms-alicloud
- openbaoPlugins.kms-aws
- openbaoPlugins.kms-azure
- openbaoPlugins.kms-gcp
- openbaoPlugins.kms-oci
- openbaoPlugins.kms-ovhcloud
- openbaoPlugins.kms-tcloudpublic
- openbaoPlugins.secrets-aws
- openbaoPlugins.secrets-azure
- openbaoPlugins.secrets-consul
- openbaoPlugins.secrets-gcp
- openbaoPlugins.secrets-gcpkms
- openbaoPlugins.secrets-nomad

  :white_check_mark: 3 packages built:

- openbao
- openbaoPlugins.secrets-gitlab
- openbaoPlugins.secrets-oauthapp
