From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mochi: 1.21.14 -> 1.21.16
Date: Mon, 15 Jun 2026 16:13:31 +0000
Message-ID: <532004.c4709935593@nixpkgs.nixlore.dev>
In-Reply-To: <532004@nixpkgs.nixlore.dev>
References: <532004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532004#issuecomment-4709935593
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 532004`
Commit: [`5986fcd20fa8cdc00a6df3eb5fdfae66b4c3fee2`](https://github.com/NixOS/nixpkgs/commit/5986fcd20fa8cdc00a6df3eb5fdfae66b4c3fee2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5986fcd20fa8cdc00a6df3eb5fdfae66b4c3fee2..pull/532004/head))
Merge: [`afe2d84342e9885eff8581ef1c134d498a48cc3a`](https://github.com/NixOS/nixpkgs/commit/afe2d84342e9885eff8581ef1c134d498a48cc3a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27559542363/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qz1vif2s1psxlkr955cbka0fsbijra55-mochi-1.21.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/997wm6a7si0w8rg67slh294v1bid8zv6-mochi-1.21.16
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vj5749srnphfhv42pkc59kdxrpxyyq15-mochi-1.21.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7ym5wylz65b6lxdvhwjr0167i21s8zlb-mochi-1.21.16
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mochi

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mochi

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mochi

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mochi
