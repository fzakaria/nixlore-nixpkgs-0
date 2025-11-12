From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] python3Packages.pyroaring: 1.0.0 -> 1.0.3
Date: Wed, 12 Nov 2025 23:19:05 +0000
Message-ID: <461070.c3524298636@nixpkgs.nixlore.dev>
In-Reply-To: <461070@nixpkgs.nixlore.dev>
References: <461070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461070#issuecomment-3524298636
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461070`
Commit: [`1d322f3da100a5969062ea55b13dd415304aef20`](https://github.com/NixOS/nixpkgs/commit/1d322f3da100a5969062ea55b13dd415304aef20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d322f3da100a5969062ea55b13dd415304aef20..pull/461070/head))
Merge: [`566292d85445eff7134063e4fab75229efb2c5d7`](https://github.com/NixOS/nixpkgs/commit/566292d85445eff7134063e4fab75229efb2c5d7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19314693847

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461070-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fhx8wpg0cfrz76rak5fl4f56vj8azkqv-buildstream-2.5.0 \
  /nix/store/zngp3lf8qbgkd0a9y00bmznvaasva4jr-buildstream-2.5.0-dist \
  /nix/store/q9d13rwfvx3wjwnmf5p0bqcd89pwdf1r-python3.12-pyroaring-1.0.3 \
  /nix/store/lm70s63p0y2cjbfjw7vl33ilyl01la4h-python3.12-pyroaring-1.0.3-dist \
  /nix/store/n29pwqryiswxqqy09l4y2i0jw0g3mjg7-python3.13-pyroaring-1.0.3 \
  /nix/store/mh8xdcfy64ll1hhxplrrms9gqq34q8b5-python3.13-pyroaring-1.0.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461070-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vk37b4zzd4i6084hxycwban57lfr2kib-buildstream-2.5.0 \
  /nix/store/ghwyplk0gjv2ysis06580mbrqgq2g5vj-buildstream-2.5.0-dist \
  /nix/store/nhqc7wvpdhxplkpmk6shk5kxbql7lsa0-python3.12-pyroaring-1.0.3 \
  /nix/store/9kiz4rqj1hjbc42j8q8l9iap73kbrjhd-python3.12-pyroaring-1.0.3-dist \
  /nix/store/y1ibza5np46n5l6kc0ja1xvkn4xmpf7g-python3.13-pyroaring-1.0.3 \
  /nix/store/3nb1ygx2c8nw8by77p2w43vrnqg0q3p6-python3.13-pyroaring-1.0.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461070-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zjnxzhxm96454b62d29sjvgki5xa48zl-python3.12-pyroaring-1.0.3 \
  /nix/store/3in5dzr0bz0yqibnhjw61hhw116mxn4v-python3.12-pyroaring-1.0.3-dist \
  /nix/store/61m040x5ih14fdr3zf8xwjljzg2rl6c1-python3.13-pyroaring-1.0.3 \
  /nix/store/f7bqdswxsif3bva1pq2l9l1a6zdc4dpl-python3.13-pyroaring-1.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461070-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l0z747lg65ydmh5crixaw1vaja2ri659-python3.12-pyroaring-1.0.3 \
  /nix/store/ja3lfmdxqfd6k2f1maadzssw2sw750r1-python3.12-pyroaring-1.0.3-dist \
  /nix/store/p54pg36svgfi2297805b970sskj3kn45-python3.13-pyroaring-1.0.3 \
  /nix/store/01whb509mvz5za0jmyd5hzw22g3gls1z-python3.13-pyroaring-1.0.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- buildstream
- buildstream.dist
- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- buildstream
- buildstream.dist
- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyroaring
- python312Packages.pyroaring.dist
- python313Packages.pyroaring
- python313Packages.pyroaring.dist
