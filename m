From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanopb: 0.4.9.1 -> 0.4.9.3
Date: Fri, 23 Oct 2026 07:45:51 +0000
Message-ID: <556414.c6360092854@nixpkgs.nixlore.dev>
In-Reply-To: <556414@nixpkgs.nixlore.dev>
References: <556414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556414#issuecomment-6360092854
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556414`
Commit: [`d54c3fed7c23b6bdc50bf102f6d823493ce69e08`](https://github.com/NixOS/nixpkgs/commit/d54c3fed7c23b6bdc50bf102f6d823493ce69e08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d54c3fed7c23b6bdc50bf102f6d823493ce69e08..pull/556414/head))
Merge: [`c4baeceecfcf96503e8129d2887202e0262f28f7`](https://github.com/NixOS/nixpkgs/commit/c4baeceecfcf96503e8129d2887202e0262f28f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39910710071/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0xl7l5ksfx254wy5rcdzw0cisg18pcb-nanopb-0.4.9.2 \
  /nix/store/qf3n5f171r3zq11k3ahpf74pib8q6kr6-scipopt-scip-10.0.3 \
  /nix/store/0q1yrv0nv8rm0c30hd44s10zq1h4wkz6-criterion-2.4.3-dev \
  /nix/store/xndiv48qwcnd5qvz6kr80gawqhh8cpwf-python3.13-slothy-0.2.2 \
  /nix/store/mx8v8yj6rcyfra42lg661xprmy2r4cyq-scipopt-ug-1.0.1 \
  /nix/store/v9vyi10v1nk1kxx0hvzqica197ghx0yn-nanopb-0.4.9.2 \
  /nix/store/3xs24f6wr3g4da9pp6k4aqm8vdyml1mc-hyperhdr-22.0.0.0 \
  /nix/store/4hkvwxiqyp8mx5jkw5vy9y2d6cg7hx3d-scipopt-gcg-4.0.1 \
  /nix/store/bmcwf8px3whrgfm3cnckyjblc65z12pd-chiaki-ng-1.10.0 \
  /nix/store/g7sf6h1kmf0m9xmz7c01byiivi0r1arj-python3.13-slothy-0.2.2-dist \
  /nix/store/izbvcvhzz25qqpm0s3gx9l45cmb919ss-siril-1.4.4 \
  /nix/store/qh48x446ps017gap384809imki9pix1p-criterion-2.4.3 \
  /nix/store/nz9w37xjnvdv0biawlpnnwas8nxaiy7z-python3.13-ortools-9.15 \
  /nix/store/xb0r5gn3w9kpnnpxcfzrsw6r2s8lz52i-chiaki-2.2.0-unstable-2026-01-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jk83kx92zpk0mp186dl0h29ck3w8d17z-nanopb-0.4.9.2 \
  /nix/store/gvmmwsmsivpjplaj1lms52qmkdlsqd17-scipopt-gcg-4.0.1 \
  /nix/store/d1czcicsg6ia31ix7d1d9dv1v00ky6sl-criterion-2.4.3-dev \
  /nix/store/jl6qa2dglhfnvb5wg69i4hr6c1gpy858-python3.13-ortools-9.15 \
  /nix/store/h2raypvb7xp9bvylmbz4saizxl4kgmfk-chiaki-2.2.0-unstable-2026-01-04 \
  /nix/store/8yjdrphbzj6l9k8g64mw5s75sxn2jg06-python3.13-slothy-0.2.2 \
  /nix/store/8wv8hzbbxs5xxbja8lxpzn5xp8rh7vaj-criterion-2.4.3 \
  /nix/store/z7fhdwqdzixkhqy0ykpamz56ja3765s7-siril-1.4.4 \
  /nix/store/xhki3dvy1f1lg2qxryn5p0xxk8qqh27l-python3.13-slothy-0.2.2-dist \
  /nix/store/k0byh24g358v3sazqwwrz305wq2f62pd-scipopt-scip-10.0.3 \
  /nix/store/wb33davxyszsyqsbjicfdakk1abzs09c-chiaki-ng-1.10.0 \
  /nix/store/m9812vj7i28x01gvb13a4jf4v1bv8dhc-hyperhdr-22.0.0.0 \
  /nix/store/1mpwq7vp5n7rwgmnv6x0higknhgd3lyp-nanopb-0.4.9.2 \
  /nix/store/i1w76inqizri3cpzdj8wgvr2g6shhc59-scipopt-ug-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szwvw1nx2vx9k3ldw7xvv10cxqs9s72l-nanopb-0.4.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- criterion
- hyperhdr
- nanopb
- nanopbMalloc
- chiaki
- python313Packages.ortools
- scipopt-gcg
- scipopt-scip
- python313Packages.slothy
- scipopt-ug
- siril
- chiaki-ng

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- criterion
- hyperhdr
- nanopb
- nanopbMalloc
- python313Packages.ortools
- python313Packages.slothy
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- chiaki
- siril
- chiaki-ng

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- chiaki
- criterion
- nanopbMalloc
- python313Packages.ortools
- python313Packages.slothy
- scipopt-gcg
- scipopt-scip
- scipopt-ug

  :white_check_mark: 1 package built:

- nanopb
