From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.price-parser: fix build-system
Date: Wed, 25 Feb 2026 00:50:56 +0000
Message-ID: <493714.c3955671326@nixpkgs.nixlore.dev>
In-Reply-To: <493714@nixpkgs.nixlore.dev>
References: <493714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493714#issuecomment-3955671326
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493714`
Commit: [`29381e4777c7c2d9c043ce311a0ba2d3bdbafa99`](https://github.com/NixOS/nixpkgs/commit/29381e4777c7c2d9c043ce311a0ba2d3bdbafa99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29381e4777c7c2d9c043ce311a0ba2d3bdbafa99..pull/493714/head))
Merge: [`6110c41e095ff4f35c7c663648546d24a6e47d5b`](https://github.com/NixOS/nixpkgs/commit/6110c41e095ff4f35c7c663648546d24a6e47d5b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22376766901

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493714-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q7bbpli1hd4shg1yzvblyv90s4i9nyjz-python3.13-price-parser-0.5.0 \
  /nix/store/1xmvc9b8vly4v49wz18m3pfmfnp5fgdb-python3.13-price-parser-0.5.0-dist \
  /nix/store/r3sw3cxdkq9hjl42393v9zgnz1phrrph-python3.14-price-parser-0.5.0 \
  /nix/store/krgqb0b19q5csm8cphw1n73cg6q36rp4-python3.14-price-parser-0.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493714-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z6v4kv526xl3c54rvhl582cfad671zkz-python3.13-price-parser-0.5.0 \
  /nix/store/rf6q9nrwbg6kjpm3nn593x6ja9zvp06w-python3.13-price-parser-0.5.0-dist \
  /nix/store/2c2q8g33yzk0fa3ssi8q0kacla85z4dk-python3.14-price-parser-0.5.0 \
  /nix/store/k3mcqgfah19rdrw5r9xjmg12xmm2vrgi-python3.14-price-parser-0.5.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493714-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3n066jrz08apyi2fakf6sq49cmvdmz2p-python3.13-price-parser-0.5.0 \
  /nix/store/73h1a07592hlv449l6n3h5ffrxqk5sn9-python3.13-price-parser-0.5.0-dist \
  /nix/store/7xkrr85k6b0mppa0wrxs9mrh93vrrar1-python3.14-price-parser-0.5.0 \
  /nix/store/8dgvg5yfz87amgd62c2795pgmh4rvri1-python3.14-price-parser-0.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493714-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jknfx3xssshi2fa1r0qk33zfdy2kf20c-python3.13-price-parser-0.5.0 \
  /nix/store/z2nsrv35vg7yncbkj31pskkk395n0yc5-python3.13-price-parser-0.5.0-dist \
  /nix/store/igyndvpqsxkfwq6h7101y22jx1ajfpw4-python3.14-price-parser-0.5.0 \
  /nix/store/4s0a9f4lpyv9bf31xayws0l8k8asyf9x-python3.14-price-parser-0.5.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- changedetection-io
- changedetection-io.dist

  :white_check_mark: 4 packages built:

- python313Packages.price-parser
- python313Packages.price-parser.dist
- python314Packages.price-parser
- python314Packages.price-parser.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- changedetection-io
- changedetection-io.dist

  :white_check_mark: 4 packages built:

- python313Packages.price-parser
- python313Packages.price-parser.dist
- python314Packages.price-parser
- python314Packages.price-parser.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- changedetection-io
- changedetection-io.dist

  :white_check_mark: 4 packages built:

- python313Packages.price-parser
- python313Packages.price-parser.dist
- python314Packages.price-parser
- python314Packages.price-parser.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- changedetection-io
- changedetection-io.dist

  :white_check_mark: 4 packages built:

- python313Packages.price-parser
- python313Packages.price-parser.dist
- python314Packages.price-parser
- python314Packages.price-parser.dist
