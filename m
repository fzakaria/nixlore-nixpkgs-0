From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.163.2 -> 1.164.2
Date: Tue, 03 Nov 2026 06:49:13 +0000
Message-ID: <580226.c6597338826@nixpkgs.nixlore.dev>
In-Reply-To: <580226@nixpkgs.nixlore.dev>
References: <580226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580226#issuecomment-6597338826
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580226`
Commit: [`b568c256de9819f373457c0cf7c4194a90fbf268`](https://github.com/NixOS/nixpkgs/commit/b568c256de9819f373457c0cf7c4194a90fbf268) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b568c256de9819f373457c0cf7c4194a90fbf268..pull/580226/head))
Merge: [`a828b548ca583e8542dff0b1d1045777b626f0a0`](https://github.com/NixOS/nixpkgs/commit/a828b548ca583e8542dff0b1d1045777b626f0a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41591245766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2i2x24z6q33xibckin9d79x29djnkig-matrix-synapse-1.164.1-dist \
  /nix/store/gy8slk0gmf30rm5j0a8bya5lkffmc75j-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/lb43h75vd7ry5zsygivz42s9398ccjih-matrix-synapse-1.164.1 \
  /nix/store/p7f1ar9s1c71hhj9v7300ijzzbzg1zq8-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/gdi8iwv3hzadifaffwgx45w7dhfdwc2y-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/zxcgw7hgam3i3k2vxa5f60nc11dpjr1b-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/j42chkzmli806n4ys8jpyndx6saj8i3l-python3.14-matrix-synapse-mjolnir-antispam-2.0.2 \
  /nix/store/nx9ppcxy8fp7l3rdhlcji55l7vchcbcl-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/bd6lvsmy05byw3apchvxcfykiv6hpc8r-python3.14-matrix-synapse-mjolnir-antispam-2.0.2-dist \
  /nix/store/8wzpv5j83nqwkvi5bnvazb8n21a7lvx0-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/b3i7rwnv151bf2bnsr2sjrgpxl45mbb0-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/5d89nzwcj1xq5nl6fljdp407y3pd2b6f-matrix-synapse-1.164.1 \
  /nix/store/9xpb99kzfg3rscckwis63pkw9gsl4q04-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9a39hf666p7m5546vvw2pixk149a4rl-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/h7p54cwxqqwfl6p6zmiwgvf3kzqaw0wn-python3.14-matrix-synapse-mjolnir-antispam-2.0.2 \
  /nix/store/n18vmpkrf2iwm1zn390bqnyx6fs9r71k-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/3zd4whkwkvkrp20h5k2w8csq31ngrgi1-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/vczkskf84arjdsg6kf5jvgycgbcbdsd4-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/yr5ns4xgax5qbjv55fjl8afrfs906gnf-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/a41wbvi07hnlicd4h39w3g9hkisx3l2k-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/ay797xlcgzjjqfgs4rkx5j11x4hplzxh-matrix-synapse-1.164.1 \
  /nix/store/pz2nadylrqbms79hyk66dx76g8njdig1-python3.14-matrix-synapse-mjolnir-antispam-2.0.2-dist \
  /nix/store/k3gw6dbfh2a82l4bml03iv0nnjl2g1pa-matrix-synapse-1.164.1-dist \
  /nix/store/vkz9glnf3hrm8xwccziim7ypgwjd47cf-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/jiqc91pi12nwmqm2445hbb7b32fka66w-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/7jpyi0zvg5l8xmqr5q0jsf45a1bgj12n-matrix-synapse-1.164.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-ldap3

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
