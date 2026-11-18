From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kagglesdk: 0.1.37 -> 0.1.38
Date: Wed, 18 Nov 2026 18:29:30 +0000
Message-ID: <589980.c6987780432@nixpkgs.nixlore.dev>
In-Reply-To: <589980@nixpkgs.nixlore.dev>
References: <589980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589980#issuecomment-6987780432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589980`
Commit: [`1b13a5f72835b5f9d6dff91547708d289095751a`](https://github.com/NixOS/nixpkgs/commit/1b13a5f72835b5f9d6dff91547708d289095751a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b13a5f72835b5f9d6dff91547708d289095751a..pull/589980/head))
Merge: [`59959a258fde1c0fb61735bf989e263d30977203`](https://github.com/NixOS/nixpkgs/commit/59959a258fde1c0fb61735bf989e263d30977203)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44367329863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zw2b23z68s0bbpr90xwskh49q12bjkwd-python3.13-kagglesdk-0.1.38 \
  /nix/store/y9qn5vvh2bcf71yhxdk9zkmlg4q5n8iz-python3.14-kaggle-2.2.4-dist \
  /nix/store/5slvzl8rd5w1anhpr1j0b6xcx9n9fj42-python3.14-kaggle-2.2.4 \
  /nix/store/gs8ifqp7kngbsgzhg6a4gl9cya60sh1r-python3.13-kagglesdk-0.1.38-dist \
  /nix/store/y9vpc6pg36hqz0izz4jqkg7vbz6hc1m0-python3.13-kagglehub-1.0.2-dist \
  /nix/store/bma3rwilnwa1qhgjfyg0l9innrn47a05-python3.13-kagglehub-1.0.2 \
  /nix/store/bjzklrghdxwfzf2jbdjfdg87qifh0rb5-python3.14-kagglesdk-0.1.38 \
  /nix/store/hhs28qidhqwx1jmdih5qypk1xq6h97zw-python3.14-kagglehub-1.0.2 \
  /nix/store/26n2n16zsvcxgiq1i4k1ld9bhq1bjczj-python3.14-kagglehub-1.0.2-dist \
  /nix/store/wn9lsnjv6bb59cd2gcw3m3pqha6j0y4z-python3.14-kaggle-2.2.4 \
  /nix/store/l6yg51clcr69rkp6w5hym55kniswig8n-python3.14-kaggle-2.2.4-dist \
  /nix/store/i2pwm914avj98ffydyl5vl3lzmrxr1ja-python3.14-kagglesdk-0.1.38-dist \
  /nix/store/bljbngvkjpy4r9mwmk19rfb6jwch86mh-python3.13-kaggle-2.2.4-dist \
  /nix/store/zp9iawdj1hrpavxd31cagpwlhp7qw577-python3.13-kaggle-2.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31xncszqci1g9jm2b9z3n9pk5dk9rcf9-python3.13-kagglehub-1.0.2 \
  /nix/store/y43j4vpgzr5vaff7x215iw97ixy7nccw-python3.14-kagglehub-1.0.2-dist \
  /nix/store/nmna5d9vhalfrfx6aj9cajv4j8giyyqd-python3.13-kagglehub-1.0.2-dist \
  /nix/store/g1p3jz3zaji962hia6w7qjhzigwzb46a-python3.13-kagglesdk-0.1.38 \
  /nix/store/x0krhfazb61j5ic1691b99m8bl2ii0kf-python3.13-kagglesdk-0.1.38-dist \
  /nix/store/mq9qvbvidca3ixszj0a9rlw5l7j3i9dg-python3.14-kagglesdk-0.1.38-dist \
  /nix/store/c4v87ripq65f8lj8vrjjw80vp3rksfxd-python3.14-kaggle-2.2.4-dist \
  /nix/store/3c1cld3xk207ny39151i98s793jssgi8-python3.13-kaggle-2.2.4 \
  /nix/store/i6258rln1aqdb1n20csg4h533dllgzvh-python3.14-kaggle-2.2.4 \
  /nix/store/g6az622iawlna8xg0dsgycdyc6ixknk0-python3.13-kaggle-2.2.4-dist \
  /nix/store/spizmdgx5ijjyym8gqixcdsfyxjpij7g-python3.14-kagglehub-1.0.2 \
  /nix/store/7fzs8a96v2agvx6n4bhvqmsa6k2zy4n3-python3.14-kaggle-2.2.4 \
  /nix/store/qvrp9ldkcxh68mqg9wq676g2fsff81i0-python3.14-kagglesdk-0.1.38 \
  /nix/store/3zlz0ngwi6m4jzv876hp98njvp7vy15g-python3.14-kaggle-2.2.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32an9i6jyscv449fq0y834kbra55xx87-python3.13-kagglehub-1.0.2 \
  /nix/store/yxrg6iwmk68z6bg4014acnkapm9q91ia-python3.13-kaggle-2.2.4-dist \
  /nix/store/rpbjijnmfyh05sdlvh4rb4yvq8r10gc3-python3.13-kaggle-2.2.4 \
  /nix/store/bhm2klxyn245bi92p3hi6vyw84k8s3d3-python3.14-kaggle-2.2.4-dist \
  /nix/store/sagp4d7lw7clyfmf6r5mc2jnvvx4kpxr-python3.14-kaggle-2.2.4 \
  /nix/store/15ikplhn93pqsyvp6dj7vmwymj0ch3m7-python3.14-kaggle-2.2.4 \
  /nix/store/308949fbbgcs9nbpazs0xihxjs3l1y49-python3.14-kaggle-2.2.4-dist \
  /nix/store/hzscmsnrbfw0ldnsdgyw1i4h60qq3waf-python3.13-kagglesdk-0.1.38 \
  /nix/store/nvh969i1iblznzd7bpw5g4yg1ab3kic5-python3.14-kagglesdk-0.1.38-dist \
  /nix/store/68l1xgpziqykyj5hpssbz5ivpg3wjg2i-python3.13-kagglesdk-0.1.38-dist \
  /nix/store/72dcbvf0lwax9cwh3bybd4qj39rf65af-python3.13-kagglehub-1.0.2-dist \
  /nix/store/9ysii0mqyab1bpysywxxaf4z42d2pdx2-python3.14-kagglesdk-0.1.38
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- kaggle
- python313Packages.kagglesdk
- python314Packages.kaggle
- python313Packages.kaggle
- python314Packages.kagglesdk
- python313Packages.kagglehub
- python314Packages.kagglehub

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- kaggle
- python313Packages.kagglesdk
- python314Packages.kaggle
- python313Packages.kaggle
- python314Packages.kagglesdk
- python314Packages.kagglehub
- python313Packages.kagglehub

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python314Packages.kagglehub

  :white_check_mark: 6 packages built:

- kaggle
- python313Packages.kaggle
- python313Packages.kagglehub
- python313Packages.kagglesdk
- python314Packages.kaggle
- python314Packages.kagglesdk
