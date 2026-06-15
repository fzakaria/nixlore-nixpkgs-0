From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: 2026.05.30.1 -> 2026.05.30.2
Date: Mon, 15 Jun 2026 00:10:49 +0000
Message-ID: <531817.c4703524318@nixpkgs.nixlore.dev>
In-Reply-To: <531817@nixpkgs.nixlore.dev>
References: <531817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531817#issuecomment-4703524318
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531817`
Commit: [`09a67eecf05f1c9ee357874d1fb1cc54b4577d2c`](https://github.com/NixOS/nixpkgs/commit/09a67eecf05f1c9ee357874d1fb1cc54b4577d2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09a67eecf05f1c9ee357874d1fb1cc54b4577d2c..pull/531817/head))
Merge: [`26c293c57b1548c12a654dbb6c85e011847ec490`](https://github.com/NixOS/nixpkgs/commit/26c293c57b1548c12a654dbb6c85e011847ec490)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27516262182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rs8ss3hkh7y3mr8i3zmcp4s9m6v2ywx0-phpactor-2026.05.30.2 \
  /nix/store/vicx4ljl1cchsl284rpglghqkqvdqw90-vimplugin-phpactor-2026.05.30.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fvf7f7kg7bd3xsa8wld67d3pd151gx84-phpactor-2026.05.30.2 \
  /nix/store/pr4y05wh44rmib2kr2n51hzsnkm4rq0k-vimplugin-phpactor-2026.05.30.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xh1y481d0f97bq5qaxgz2ar5ha670kdk-phpactor-2026.05.30.2 \
  /nix/store/k962achk9as3z67pixk0giaz263z7hs5-vimplugin-phpactor-2026.05.30.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bzhgynh17xd6az9ggiya8pkwzbg5i6ib-vimplugin-phpactor-2026.05.30.2 \
  /nix/store/y03npf4x67ivnxxai0jg5bybqsy743ig-phpactor-2026.05.30.2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- phpactor
- vimPlugins.phpactor

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- phpactor
- vimPlugins.phpactor

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- phpactor
- vimPlugins.phpactor

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- phpactor
- vimPlugins.phpactor
