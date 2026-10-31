From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gsd: 4.2.0 -> 5.0.1
Date: Sat, 31 Oct 2026 07:58:46 +0000
Message-ID: <509152.c6540886680@nixpkgs.nixlore.dev>
In-Reply-To: <509152@nixpkgs.nixlore.dev>
References: <509152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509152#issuecomment-6540886680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 509152 --eval local`
Commit: [`2d564bb6c9601bd3b5874f25757eb8b7ac0f6f0e`](https://github.com/NixOS/nixpkgs/commit/2d564bb6c9601bd3b5874f25757eb8b7ac0f6f0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d564bb6c9601bd3b5874f25757eb8b7ac0f6f0e..pull/509152/head))
Merge: [`b9c5f917580cbbcc0f361ca875bd014f99aeb45e`](https://github.com/NixOS/nixpkgs/commit/b9c5f917580cbbcc0f361ca875bd014f99aeb45e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41180348146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/maa5rsq789ad4n6r9ygfp0qrrbk73h0l-python3.14-gsd-5.0.1 \
  /nix/store/j2vf4znz9j7nz4ifv8c93kb6gzz1n52n-python3.13-gsd-5.0.1-dist \
  /nix/store/8x1343wp6c4i98w1vaabq928iabnhlyw-python3.14-freud-analysis-3.5.0-dist \
  /nix/store/0lxv64n4bdyss820xmrbpd3bqq7lwk32-python3.14-parsnip-cif-1.0.0 \
  /nix/store/cs6y9x1khc6dyjw1c143nfi7iz7sk936-python3.14-gsd-5.0.1-dist \
  /nix/store/aws3kkaci1zgrv4gvqbjmdg49d8mfvh7-python3.13-freud-analysis-3.5.0-dist \
  /nix/store/l9fl2smng05prkcmnjpfnq7sc2misxp4-python3.13-freud-analysis-3.5.0 \
  /nix/store/60f0x8wkl2a3w4y831k596a3pp1y68yw-python3.13-parsnip-cif-1.0.0 \
  /nix/store/wmcyjf8rhdw501vz7vl0hr9z6ix8zdi9-python3.13-parsnip-cif-1.0.0-dist \
  /nix/store/w83sq9jhnac2al4hp3q326jah022wivl-python3.14-freud-analysis-3.5.0 \
  /nix/store/hislvadd8k62d9b4n34xc0kmdlbv1bar-python3.13-gsd-5.0.1 \
  /nix/store/z5cisa0cwqbdwz086ki8k10pgxibzssk-python3.14-parsnip-cif-1.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzmk8qgr36zjdvy62x178cj1n4wrdpai-python3.14-gsd-5.0.1-dist \
  /nix/store/0hvy1zs17ix70dc0qkszll2zj7mszch9-python3.13-freud-analysis-3.5.0 \
  /nix/store/pl1fq8lrhhfmd300vlvqxgv9nh4mkf4s-python3.14-freud-analysis-3.5.0-dist \
  /nix/store/pjbaa4bn1cs3yypxpbxicramsv2xz13f-python3.14-parsnip-cif-1.0.0-dist \
  /nix/store/w5kp8kd9p8gqxjl35lyl88v6kqq3jn5i-python3.13-parsnip-cif-1.0.0 \
  /nix/store/hj055c0gf7a953x4nxr54ndb953a9kg5-python3.13-gsd-5.0.1-dist \
  /nix/store/1yhjghn5sk8d23hzkqywl6kcr7x4xcbl-python3.14-gsd-5.0.1 \
  /nix/store/m4wjng477plm64yj3m28hvblh70fzg4v-python3.14-parsnip-cif-1.0.0 \
  /nix/store/pc696qdkci72qz6pp64ag54d3jahm9l2-python3.14-freud-analysis-3.5.0 \
  /nix/store/w9wim6wdbqi990mlkg3p90dnh9p24mid-python3.13-gsd-5.0.1 \
  /nix/store/93d098xrinmcchhvm8wr8655pmadgsv6-python3.13-parsnip-cif-1.0.0-dist \
  /nix/store/d8vxqf30nlkafffzdi76v4wj8ddq7fs3-python3.13-freud-analysis-3.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kb7k6bqgn6gjpwbl5dmij83ll61am0z5-python3.13-freud-analysis-3.5.0-dist \
  /nix/store/wj5akmxfswqf91kw2xyh3bsjzhnichii-python3.14-gsd-5.0.1-dist \
  /nix/store/90f3lhsnm1w64chqsrr51zxlm7vsi7zx-python3.14-parsnip-cif-1.0.0 \
  /nix/store/zsicqa7r1r109hw84zbjmabkl5s2lff5-python3.14-gsd-5.0.1 \
  /nix/store/ka5p749gbv9pnh3qjv7y8d5cl84q3s1y-python3.13-gsd-5.0.1 \
  /nix/store/pjk9814dxs0nclp3n7yk6vy99l78ljsa-python3.13-parsnip-cif-1.0.0-dist \
  /nix/store/qv7fbnsfpshrnwv5wiq0cpab9nr6nr6k-python3.13-gsd-5.0.1-dist \
  /nix/store/kgsfhjjis4x6cw261lq3i6i37369knb4-python3.13-freud-analysis-3.5.0 \
  /nix/store/y3y5nd9slak2zg5s11h94w3yr12dppg8-python3.14-freud-analysis-3.5.0 \
  /nix/store/y13zilgmdnx29xm7h3apz7wbsg97bbkm-python3.14-parsnip-cif-1.0.0-dist \
  /nix/store/qgfnnj5xnm4llj0wpr1m5vnqrvgqqx5l-python3.14-freud-analysis-3.5.0-dist \
  /nix/store/1wz0n3zr6nhzg1qqazxiinq85zq06rvg-python3.13-parsnip-cif-1.0.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.mdtraj
- python314Packages.mdtraj

  :white_check_mark: 6 packages built:

- python313Packages.gsd
- python313Packages.freud-analysis
- python313Packages.parsnip-cif
- python314Packages.gsd
- python314Packages.freud-analysis
- python314Packages.parsnip-cif

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.mdtraj
- python314Packages.mdtraj

  :white_check_mark: 6 packages built:

- python313Packages.gsd
- python313Packages.freud-analysis
- python313Packages.parsnip-cif
- python314Packages.gsd
- python314Packages.freud-analysis
- python314Packages.parsnip-cif

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.mdtraj
- python314Packages.mdtraj

  :white_check_mark: 6 packages built:

- python313Packages.freud-analysis
- python313Packages.gsd
- python313Packages.parsnip-cif
- python314Packages.freud-analysis
- python314Packages.gsd
- python314Packages.parsnip-cif
