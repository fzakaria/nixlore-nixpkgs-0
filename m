From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyworxcloud: 6.4.0 -> 6.4.1
Date: Sat, 13 Jun 2026 14:35:54 +0000
Message-ID: <531369.c4698818157@nixpkgs.nixlore.dev>
In-Reply-To: <531369@nixpkgs.nixlore.dev>
References: <531369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531369#issuecomment-4698818157
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531369`
Commit: [`33a471d3977f32f7d5a76d89d9ecb62eaec1a92f`](https://github.com/NixOS/nixpkgs/commit/33a471d3977f32f7d5a76d89d9ecb62eaec1a92f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33a471d3977f32f7d5a76d89d9ecb62eaec1a92f..pull/531369/head))
Merge: [`5b42ce5d46180ce996c8c6783d3933cb9507e512`](https://github.com/NixOS/nixpkgs/commit/5b42ce5d46180ce996c8c6783d3933cb9507e512)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27469552149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9nkj3ab2g3bnfv32g22l94q79pzpb4zx-python3.13-pyworxcloud-6.4.1 \
  /nix/store/skqwd8wa8kqsijyi0vn8bydv8783wsfa-python3.14-pyworxcloud-6.4.1-dist \
  /nix/store/ggyajkd7q6bb8cymi7vkwba6lv7l5w0m-python3.14-pyworxcloud-6.4.1 \
  /nix/store/d6klpy446s85xfyf0dlf4ayr91f8jzrn-python3.13-pyworxcloud-6.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jsb1f4583mm8y2ipb22i9p8xrx7kw584-python3.13-pyworxcloud-6.4.1-dist \
  /nix/store/786wkqkj0pmgx2sc5v17xlfxgrbh8qc0-python3.14-pyworxcloud-6.4.1-dist \
  /nix/store/y2y2ik4vm5djn96bhdzl49drwnck1vnh-python3.13-pyworxcloud-6.4.1 \
  /nix/store/2sd99w3lyzcb62599p4pjb0qhi3fliz1-python3.14-pyworxcloud-6.4.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j8mqqczr625ydqy0sx00qnc8252kplzw-python3.13-pyworxcloud-6.4.1-dist \
  /nix/store/drwvdfv7wxgg2v2nw7nwab8dx1wl11js-python3.13-pyworxcloud-6.4.1 \
  /nix/store/hj945n1c95sz8nbmkbhkw8w07fj6ylg5-python3.14-pyworxcloud-6.4.1 \
  /nix/store/1l205my382xx0a86w20a6i813srkfjkw-python3.14-pyworxcloud-6.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v2qz0b4xln2wssq11x6s4bqp1mz29s55-python3.13-pyworxcloud-6.4.1 \
  /nix/store/3h2nn9l8j39m4kqm60b4m4jxxiavdln2-python3.14-pyworxcloud-6.4.1 \
  /nix/store/yzb9szdhbpcnqzk6py5d7crfpm70zhrq-python3.14-pyworxcloud-6.4.1-dist \
  /nix/store/fqkfi6zznis6vj2z3gda9laxrfjshvxh-python3.13-pyworxcloud-6.4.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.pyworxcloud
- python314Packages.pyworxcloud

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.pyworxcloud
- python314Packages.pyworxcloud

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyworxcloud
- python314Packages.pyworxcloud

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyworxcloud
- python314Packages.pyworxcloud
