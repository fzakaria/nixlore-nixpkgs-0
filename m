From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.iamdata: 0.1.202602231 -> 0.1.202602241
Date: Tue, 24 Feb 2026 23:25:08 +0000
Message-ID: <493593.c3955297467@nixpkgs.nixlore.dev>
In-Reply-To: <493593@nixpkgs.nixlore.dev>
References: <493593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493593#issuecomment-3955297467
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493593`
Commit: [`007faaa22fae761c8a80d55de3c6bbc7ba4f4530`](https://github.com/NixOS/nixpkgs/commit/007faaa22fae761c8a80d55de3c6bbc7ba4f4530) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/007faaa22fae761c8a80d55de3c6bbc7ba4f4530..pull/493593/head))
Merge: [`591287d6942572d5815b887d2981a7f35e4d6cdc`](https://github.com/NixOS/nixpkgs/commit/591287d6942572d5815b887d2981a7f35e4d6cdc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22374375719

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493593-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p9f611lpraisl2f786w7rmg2c3jv2kjs-python3.13-iamdata-0.1.202602241 \
  /nix/store/nxirc992kl5c9ip4ld05mi7wk1b09fp6-python3.13-iamdata-0.1.202602241-dist \
  /nix/store/zmiqbxq91khw4xbs87v0ys6iarksm993-python3.13-py-iam-expand-0.2.0 \
  /nix/store/y36yb7xdm0jsa80qx94m3yihiwzfgcc6-python3.13-py-iam-expand-0.2.0-dist \
  /nix/store/c0593i3hyyc4ys19livs6yk26ngkjy70-python3.14-iamdata-0.1.202602241 \
  /nix/store/py4jfb4cyn6cn28hlmww0z8jl8q2bgfy-python3.14-iamdata-0.1.202602241-dist \
  /nix/store/5imd70h6i7v3lrp8qqfgv7bqgasi2ib0-python3.14-py-iam-expand-0.2.0 \
  /nix/store/y0c8yqkp0bg888hsp444wkhdcv02z4rr-python3.14-py-iam-expand-0.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493593-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/419s5sqr9qh7sgy3wkad8mn919y1yxcw-python3.13-iamdata-0.1.202602241 \
  /nix/store/9bd0g08am7h9a6wbf18f3lz4r5pln371-python3.13-iamdata-0.1.202602241-dist \
  /nix/store/swr5hh5pk04i290wbxhvs8vacm0rw5xc-python3.13-py-iam-expand-0.2.0 \
  /nix/store/2hqb71fc1gw73bzici8jhbn8z7yxmdqw-python3.13-py-iam-expand-0.2.0-dist \
  /nix/store/9gpswr1hsarb61y6sd87max3iqw8nbqz-python3.14-iamdata-0.1.202602241 \
  /nix/store/3m73cczrrn9bh2rqrvd7cfdxiq5wiv17-python3.14-iamdata-0.1.202602241-dist \
  /nix/store/23crw4pypygwwbpfx970xj3gavjp5lr1-python3.14-py-iam-expand-0.2.0 \
  /nix/store/nni904d6zkfvvy18yyy4fd8457ncy3aj-python3.14-py-iam-expand-0.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493593-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x39s1w967bs4jjcf8avggswfjw56gi2s-python3.13-iamdata-0.1.202602241 \
  /nix/store/ca0nqjxgdc0yxnvchk0z9ljbwd3ay5yf-python3.13-iamdata-0.1.202602241-dist \
  /nix/store/6m4njd9k5kah26h5ynzca100lpk08bg2-python3.13-py-iam-expand-0.2.0 \
  /nix/store/w6zj5vnmzqd9kvfpvc3vkr4m8aw5xaij-python3.13-py-iam-expand-0.2.0-dist \
  /nix/store/ylcsppf191f0wi2bicza87118hxx7yg3-python3.14-iamdata-0.1.202602241 \
  /nix/store/v3vydnxkvnf7f0rlq2hqdbnzj73q332l-python3.14-iamdata-0.1.202602241-dist \
  /nix/store/ji90mghc385mr9j4cwz4sf4ygc85b9q4-python3.14-py-iam-expand-0.2.0 \
  /nix/store/j9dnfxg8538xx8411k5iajzw3iaw1j21-python3.14-py-iam-expand-0.2.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- prowler
- prowler.dist

  :white_check_mark: 8 packages built:

- python313Packages.iamdata
- python313Packages.iamdata.dist
- python313Packages.py-iam-expand
- python313Packages.py-iam-expand.dist
- python314Packages.iamdata
- python314Packages.iamdata.dist
- python314Packages.py-iam-expand
- python314Packages.py-iam-expand.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- prowler
- prowler.dist

  :white_check_mark: 8 packages built:

- python313Packages.iamdata
- python313Packages.iamdata.dist
- python313Packages.py-iam-expand
- python313Packages.py-iam-expand.dist
- python314Packages.iamdata
- python314Packages.iamdata.dist
- python314Packages.py-iam-expand
- python314Packages.py-iam-expand.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- prowler
- prowler.dist

  :white_check_mark: 8 packages built:

- python313Packages.iamdata
- python313Packages.iamdata.dist
- python313Packages.py-iam-expand
- python313Packages.py-iam-expand.dist
- python314Packages.iamdata
- python314Packages.iamdata.dist
- python314Packages.py-iam-expand
- python314Packages.py-iam-expand.dist
