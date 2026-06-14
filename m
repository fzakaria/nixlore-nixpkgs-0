From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: switch to use v2ray-rules-dat
Date: Sun, 14 Jun 2026 11:44:52 +0000
Message-ID: <531601.c4701641356@nixpkgs.nixlore.dev>
In-Reply-To: <531601@nixpkgs.nixlore.dev>
References: <531601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531601#issuecomment-4701641356
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531601`
Commit: [`4103eff8c9d261574d1b80e74b8ce31db25293be`](https://github.com/NixOS/nixpkgs/commit/4103eff8c9d261574d1b80e74b8ce31db25293be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4103eff8c9d261574d1b80e74b8ce31db25293be..pull/531601/head))
Merge: [`c3de78d3a46022efe4c51dcb8c946718b2bcb348`](https://github.com/NixOS/nixpkgs/commit/c3de78d3a46022efe4c51dcb8c946718b2bcb348)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27497609261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5rjma5q0h74im6y0f3b59s7z1iwh6gkr-xray-26.3.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fln8bpvad3qmagbzk5i1awv6qkqnys4j-xray-26.3.27
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8qp7wfz35ww9nqg5rbhsbpl9fincdww5-xray-26.3.27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bmfp5ih5i3h1a4cdc9wn21s5hxzg4wzf-xray-26.3.27
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- xray

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- xray

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- xray

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- xray
