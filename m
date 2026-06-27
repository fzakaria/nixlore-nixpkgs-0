From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runn: 1.9.2 -> 1.9.3
Date: Sat, 27 Jun 2026 14:54:04 +0000
Message-ID: <536035.c4818536735@nixpkgs.nixlore.dev>
In-Reply-To: <536035@nixpkgs.nixlore.dev>
References: <536035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536035#issuecomment-4818536735
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536035`
Commit: [`df24f956481672d432b89b7effc79b68d3eec7cd`](https://github.com/NixOS/nixpkgs/commit/df24f956481672d432b89b7effc79b68d3eec7cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df24f956481672d432b89b7effc79b68d3eec7cd..pull/536035/head))
Merge: [`55345d4f463218f56da99ddd34e5b4d481962a74`](https://github.com/NixOS/nixpkgs/commit/55345d4f463218f56da99ddd34e5b4d481962a74)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28292390046/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l2iqid153415qlrbi1fard60p7lbn4i2-runn-1.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jxzc3gpvxc20illhd72r04vbd9sscif5-runn-1.9.3
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ylggk6n9mi61l32ddgalwlcvpx58lz0d-runn-1.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cj10p4789kj25vvlqgkp9bil6gh3b5r4-runn-1.9.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- runn

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- runn

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- runn

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- runn
