From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httm: 0.50.0 -> 0.50.2
Date: Sun, 14 Jun 2026 11:26:17 +0000
Message-ID: <531595.c4701599408@nixpkgs.nixlore.dev>
In-Reply-To: <531595@nixpkgs.nixlore.dev>
References: <531595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531595#issuecomment-4701599408
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531595`
Commit: [`e84cc546fac5b7724449ece4d64614a003d0eb94`](https://github.com/NixOS/nixpkgs/commit/e84cc546fac5b7724449ece4d64614a003d0eb94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e84cc546fac5b7724449ece4d64614a003d0eb94..pull/531595/head))
Merge: [`ba29eaabe747ca372dde6071fd8a98da459d63cb`](https://github.com/NixOS/nixpkgs/commit/ba29eaabe747ca372dde6071fd8a98da459d63cb)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27497062760/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0jp6a4bpnmaxvzpd4rmxx2hghfjypgxj-httm-0.50.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h79wlaif144148fsb2061rlap023xi5p-httm-0.50.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/74naqhjkfvqkj384cq496213mkza9c7x-httm-0.50.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/drsnrxwr4sxlzdjalarskhchb9hb268m-httm-0.50.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- httm

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- httm

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- httm

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- httm
