From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitex: enable structuredAttrs
Date: Tue, 03 Nov 2026 15:34:54 +0000
Message-ID: <582590.c6608021699@nixpkgs.nixlore.dev>
In-Reply-To: <582590@nixpkgs.nixlore.dev>
References: <582590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582590#issuecomment-6608021699
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 582590`
Commit: [`c72fc518dfc3a36e0bd6492a0529eabc82213744`](https://github.com/NixOS/nixpkgs/commit/c72fc518dfc3a36e0bd6492a0529eabc82213744) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c72fc518dfc3a36e0bd6492a0529eabc82213744..pull/582590/head))
Merge: [`e797c7d44f143ec1cc2913ff6946657dfccff8a5`](https://github.com/NixOS/nixpkgs/commit/e797c7d44f143ec1cc2913ff6946657dfccff8a5)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/41663314844/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/fkanb7q7x0g32bzwlgb5y6phisr9v3lf-mitex-0.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8ddbbqmzi8cysfp8664520n5bmyjx5cd-mitex-0.2.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/n47j5fhs18h4gkaj6s33k4w1kdvg0vvh-mitex-0.2.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mitex

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mitex

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mitex
