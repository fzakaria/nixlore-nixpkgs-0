From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpptrace: fix Darwin tests
Date: Fri, 27 Feb 2026 10:14:58 +0000
Message-ID: <494663.c3972010686@nixpkgs.nixlore.dev>
In-Reply-To: <494663@nixpkgs.nixlore.dev>
References: <494663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494663#issuecomment-3972010686
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494663`
Commit: [`0002d7ef1868459f43d72e6a6197f529cf0a52fc`](https://github.com/NixOS/nixpkgs/commit/0002d7ef1868459f43d72e6a6197f529cf0a52fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0002d7ef1868459f43d72e6a6197f529cf0a52fc..pull/494663/head))
Merge: [`576a115fe07115bf686b33e19f80eccc5e9fb1cb`](https://github.com/NixOS/nixpkgs/commit/576a115fe07115bf686b33e19f80eccc5e9fb1cb)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22481521886

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494663-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jlbf858506vrij9a0b8ps62rb282y981-cpptrace-1.0.4 \
  /nix/store/984zwxrn668zrh3hpj8lysi9a4mgxgrg-odamex-12.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494663-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/08y3x7m58c1zzvazvfmm15jsgbm53j3j-cpptrace-1.0.4 \
  /nix/store/4v40c3dz26v9nwsga2q3dyr8zz87ysg2-odamex-12.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494663-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/151ayvm4ms091vp6b701a0r9ljhg9hiv-cpptrace-1.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494663-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yprnj08g6aqdn8f97v76y73hvh9lgfp9-cpptrace-1.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cpptrace
- odamex

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- cpptrace
- odamex

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cpptrace

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cpptrace
