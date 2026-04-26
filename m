From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-netgear-plus: 0.6.1 -> 0.6.3
Date: Sun, 26 Apr 2026 20:09:58 +0000
Message-ID: <513518.c4322898454@nixpkgs.nixlore.dev>
In-Reply-To: <513518@nixpkgs.nixlore.dev>
References: <513518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513518#issuecomment-4322898454
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513518`
Commit: [`1a1c25501f3f1882dcdbd0e95550cad64d4b621c`](https://github.com/NixOS/nixpkgs/commit/1a1c25501f3f1882dcdbd0e95550cad64d4b621c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a1c25501f3f1882dcdbd0e95550cad64d4b621c..pull/513518/head))
Merge: [`2553d7e5bcfccdbbd5d39ad607fff91f8410e106`](https://github.com/NixOS/nixpkgs/commit/2553d7e5bcfccdbbd5d39ad607fff91f8410e106)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965674822

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513518-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4p9wjr2z71s5bsf6h996f3pyy9xr97w3-python3.13-py-netgear-plus-0.6.3 \
  /nix/store/irdnkr4pifmqqiqaxccsn36jmpfq8r63-python3.13-py-netgear-plus-0.6.3-dist \
  /nix/store/kaws5wc3rvcmbngy3qkwkq607fns8dnz-python3.14-py-netgear-plus-0.6.3 \
  /nix/store/l0abacg4r20m7pljardm0ys5ml5ycn5n-python3.14-py-netgear-plus-0.6.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513518-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ibrk601kc56a2jhd4w5k4p3nb54nzy8z-python3.13-py-netgear-plus-0.6.3 \
  /nix/store/7ki1ai5bb5dg26gi7lf7cqf8dxfakm36-python3.13-py-netgear-plus-0.6.3-dist \
  /nix/store/d4h4vclhjx6c3dbdr3zsmlsk6szdwgd2-python3.14-py-netgear-plus-0.6.3 \
  /nix/store/4pdq1p4ii3i5ip4x2lvnayk9jgri0nd1-python3.14-py-netgear-plus-0.6.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513518-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mgvm5rcw44s7z346fpsrph3zh8g36y5x-python3.13-py-netgear-plus-0.6.3 \
  /nix/store/3ig6gmf0rqq1m4nby8hg196186hidydi-python3.13-py-netgear-plus-0.6.3-dist \
  /nix/store/i2k4pzm2f0pwr5rdv4d847s0km6c6h88-python3.14-py-netgear-plus-0.6.3 \
  /nix/store/ikrvxzlhiazddrmczbxvlcibciqcxpqx-python3.14-py-netgear-plus-0.6.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513518-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cskhbkdgab3f5n0zfmhxskd59gqp80b2-python3.13-py-netgear-plus-0.6.3 \
  /nix/store/0c493646gxlrczg10zy6qj1x0kvhvxnv-python3.13-py-netgear-plus-0.6.3-dist \
  /nix/store/hrqknw2905jqxmdfy4c9dkn45v6qf8rk-python3.14-py-netgear-plus-0.6.3 \
  /nix/store/pyk46kndpmnawhwcw0ajzxch796spcwf-python3.14-py-netgear-plus-0.6.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.py-netgear-plus
- python313Packages.py-netgear-plus.dist
- python314Packages.py-netgear-plus
- python314Packages.py-netgear-plus.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.py-netgear-plus
- python313Packages.py-netgear-plus.dist
- python314Packages.py-netgear-plus
- python314Packages.py-netgear-plus.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.py-netgear-plus
- python313Packages.py-netgear-plus.dist
- python314Packages.py-netgear-plus
- python314Packages.py-netgear-plus.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.py-netgear-plus
- python313Packages.py-netgear-plus.dist
- python314Packages.py-netgear-plus
- python314Packages.py-netgear-plus.dist
