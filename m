From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reuse: 6.2.0 -> 6.3.0, add update script, update source and homepage links
Date: Fri, 20 Nov 2026 16:22:24 +0000
Message-ID: <590894.c7044664643@nixpkgs.nixlore.dev>
In-Reply-To: <590894@nixpkgs.nixlore.dev>
References: <590894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590894#issuecomment-7044664643
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590894 --tests`
Commit: [`50acbb9fddc019d5a39fb0c07a05d10ed57cae3d`](https://github.com/NixOS/nixpkgs/commit/50acbb9fddc019d5a39fb0c07a05d10ed57cae3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50acbb9fddc019d5a39fb0c07a05d10ed57cae3d..pull/590894/head))
Merge: [`e62407e655d8cde8470b0571d5ae66ae804de943`](https://github.com/NixOS/nixpkgs/commit/e62407e655d8cde8470b0571d5ae66ae804de943)

Triggered by @acid-bong (94849097)
Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/44771229736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/5fqyqjqnric3dpq59jwic7ipf1vsvy5c-python3.14-reuse-6.3.0 \
  /nix/store/nwsn3cksmpc7r52xg004iyryas36ci3w-amberol-2026.1 \
  /nix/store/9n9q1kgci8a75maz7czlsswgzib60bgz-python3.14-reuse-6.3.0-dist \
  /nix/store/wkk8sr23590qa9cx2jxvbwwhlvbs7v13-python3.13-reuse-6.3.0-man \
  /nix/store/pyibl2snww91gy00hn1vj2hqkn2qnwll-python3.14-reuse-6.3.0-man \
  /nix/store/h36psz6vi6c4daih9hp9z4v2nfra03nc-sbomnix-1.10.0 \
  /nix/store/yvrynsnp87d0ilbcgq3kz4in1dxa5bda-python3.14-reuse-6.3.0-dist \
  /nix/store/qxdq33xl481qcxa28rmmx756zwlnhkkx-python3.13-reuse-6.3.0-doc \
  /nix/store/80mvdda681mqk03fy8pxp645q7kwri23-python3.13-reuse-6.3.0-dist \
  /nix/store/afi6mn119ym6xfqry9yxnfccwndwwdvg-python3.14-reuse-6.3.0-doc \
  /nix/store/fx102yc9s9f81fkvcpclkcqvdla7vcr8-python3.13-reuse-6.3.0 \
  /nix/store/nw7x2vn1lm4n0zhm03231nk9sxq5n8c9-python3.14-reuse-6.3.0 \
  /nix/store/di641kw4c163hsak56rx2hhk86zhiph5-python3.14-reuse-6.3.0-man \
  /nix/store/jlwp833wwwmc057rkpynfq2dz2m02q9f-sbomnix-1.10.0-dist \
  /nix/store/n6a0cgkgjz2nmz63yvwf7v0kz2v3ajya-python3.14-reuse-6.3.0-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/ykabsk4b1ag9jrm93rrwk7sqyfnnsw2g-python3.13-reuse-6.3.0-dist \
  /nix/store/993hi86f64sgb8r2578z6wa2g6yisga6-python3.13-reuse-6.3.0 \
  /nix/store/12w8dlqw1ahlzpngqzqfaadmprx47srv-python3.14-reuse-6.3.0-doc \
  /nix/store/4zf3rygz3x2miaq3sd4qv4rsmxi3hxza-python3.14-reuse-6.3.0-doc \
  /nix/store/5lsw8nh3qn569ziyjzwvp994bd3h2lmc-python3.14-reuse-6.3.0-man \
  /nix/store/x0l2h7jsdrhz09cr5324ziqavlkaxzny-sbomnix-1.10.0 \
  /nix/store/kmbmcd336hq62wb64gj5l46jcfn7nliv-python3.13-reuse-6.3.0-man \
  /nix/store/m0n44j5c4gfhnrgvpf9jfabyajv32bqk-sbomnix-1.10.0-dist \
  /nix/store/wssb9mbbn6q5r4rrvcwknvys80p17zpy-python3.14-reuse-6.3.0-dist \
  /nix/store/k7rmfapl4d1is60n3f186xxd7v0fnrnn-python3.13-reuse-6.3.0-doc \
  /nix/store/662h8ffn5nkax8jvlsgv1zvpjcm6p6nr-python3.14-reuse-6.3.0 \
  /nix/store/x9lbviw5dnbgvwhxskhkbcy1r1gri2n3-python3.14-reuse-6.3.0-man \
  /nix/store/wb8mjm5ap9m7yr6y91hzdnniqrwwcnbx-python3.14-reuse-6.3.0 \
  /nix/store/ajw8m9mhm3x03aggigcxqgqbjs5cd2qn-amberol-2026.1 \
  /nix/store/d6mri9hhhpayqgwsmmlynnm32bp8h1md-python3.14-reuse-6.3.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- python314Packages.reuse
- reuse
- python313Packages.reuse
- sbomnix
- amberol

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- python314Packages.reuse
- reuse
- python313Packages.reuse
- amberol
- sbomnix
