From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu_features: 0.10.1 -> 0.11.0
Date: Sat, 31 Oct 2026 02:20:33 +0000
Message-ID: <526761.c6537717940@nixpkgs.nixlore.dev>
In-Reply-To: <526761@nixpkgs.nixlore.dev>
References: <526761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526761#issuecomment-6537717940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 526761 --eval local`
Commit: [`e40f906161d30ac8c43e713357c3743580ac5634`](https://github.com/NixOS/nixpkgs/commit/e40f906161d30ac8c43e713357c3743580ac5634) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e40f906161d30ac8c43e713357c3743580ac5634..pull/526761/head))
Merge: [`efff07563171c902b1bac0c2181049661b9d0bdf`](https://github.com/NixOS/nixpkgs/commit/efff07563171c902b1bac0c2181049661b9d0bdf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41155574607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8hrk0y8hvc6dy9k8s4ws8j1x1r4fnpbn-python3.14-piqp-0.6.2 \
  /nix/store/m8la2zkmyxrbg4jam5hk6a6mkpls652i-cpu_features-0.11.0 \
  /nix/store/hlybviml6671rpwyadjcnrlaklbfw32h-python3.13-qpsolvers-4.13.0 \
  /nix/store/7swmg3qi6ablyalh9y8ri9nyvbdcwp6c-python3.14-qpsolvers-4.13.0 \
  /nix/store/jmgbk5ac0brc4wdz0hmghkvvdp7m7f50-python3.13-piqp-0.6.2-dist \
  /nix/store/g3853mi0086np7vhzcy7k3lnyvwbmq47-cpu_features-0.11.0-dev \
  /nix/store/79lxca8j0yprl3d60l1gags25mgrgf0f-python3.13-piqp-0.6.2 \
  /nix/store/l5j5nydi5ki3cp5z5fv6hmf3vwccjbkn-python3.14-qpsolvers-4.13.0-dist \
  /nix/store/dsi5q9gisb6ab352rjkgjidd4jd6gs4j-python3.14-piqp-0.6.2-dist \
  /nix/store/v4dqvgzkf1hbhybkqhwbx16ciplfp187-python3.13-qpsolvers-4.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2201kfngda2inji83859hz1j5jdygqjx-cpu_features-0.11.0-dev \
  /nix/store/mly4nfv345rhsmaca76kpi3cb0i4nkph-python3.13-piqp-0.6.2 \
  /nix/store/b7imayy7fwziw28xgwss0gfv00y6s8cc-python3.13-piqp-0.6.2-dist \
  /nix/store/37n38plk3nmgwff7l23ps1ra1p47fwf3-python3.14-qpsolvers-4.13.0-dist \
  /nix/store/k0lafpk47whpyzikhb6nn7jz5v9nn27p-python3.14-piqp-0.6.2-dist \
  /nix/store/l74qa66msrpk0b9g78x8jif4af0kjk1q-python3.13-qpsolvers-4.13.0 \
  /nix/store/zhkcjmgfhkqiq0ygc0cd4wv93s0lq87y-python3.14-qpsolvers-4.13.0 \
  /nix/store/n02i6py422g2n4y97ld4ylgfdcwcll0p-python3.13-qpsolvers-4.13.0-dist \
  /nix/store/k6kgpc46n06i2ykiacf8m9zvbxbfkrd3-cpu_features-0.11.0 \
  /nix/store/ckp8x9yk2cdrbgbmikwi3yr759xvyqvb-python3.14-piqp-0.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z6nl3x8yd0j8iii23gv3kbp54gxp5czj-python3.13-piqp-0.6.2 \
  /nix/store/r6m1lapxl86i1alvrq9aav65kxrvf9jq-python3.13-piqp-0.6.2-dist \
  /nix/store/gjypx6sv54s1p4a48fwhyr1hb4gn4mp4-python3.13-qpsolvers-4.13.0 \
  /nix/store/l2grhzhbwp2zkx8whv3by1v3fzi5bi5j-python3.14-qpsolvers-4.13.0 \
  /nix/store/bpd7q7rcjs573p94nzv92dwabvv6w3q8-python3.14-piqp-0.6.2-dist \
  /nix/store/h7svlz2h1vpvqnb3g9ksscc11v0gd36g-python3.14-piqp-0.6.2 \
  /nix/store/p9ai2vwsa3k4w7d76kzz4i2fhd7h6dh0-python3.14-qpsolvers-4.13.0-dist \
  /nix/store/z7rqkh7yljish1qpgbwabkjnz17sfzkj-cpu_features-0.11.0-dev \
  /nix/store/7dvzg02vmh6qrbmvpg4225qscddmn4mc-python3.13-qpsolvers-4.13.0-dist \
  /nix/store/zzvb6svgkr3hac2243i9ycyc2g15qygl-cpu_features-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cpu_features
- python314Packages.piqp
- python313Packages.piqp
- python313Packages.qpsolvers
- python314Packages.qpsolvers

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- cpu_features
- python314Packages.piqp
- python313Packages.piqp
- python313Packages.qpsolvers
- python314Packages.qpsolvers

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- cpu_features
- python313Packages.piqp
- python313Packages.qpsolvers
- python314Packages.piqp
- python314Packages.qpsolvers
