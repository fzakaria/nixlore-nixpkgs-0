From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.13.5 -> 2.14.0
Date: Sun, 19 Jul 2026 14:13:54 +0000
Message-ID: <543509.c5016041584@nixpkgs.nixlore.dev>
In-Reply-To: <543509@nixpkgs.nixlore.dev>
References: <543509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543509#issuecomment-5016041584
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543509`
Commit: [`6bd35e253519c52e14b2761a47cb9c5e6698b1eb`](https://github.com/NixOS/nixpkgs/commit/6bd35e253519c52e14b2761a47cb9c5e6698b1eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bd35e253519c52e14b2761a47cb9c5e6698b1eb..pull/543509/head))
Merge: [`d7b5082187009e415f22bd7993aefdf066b62717`](https://github.com/NixOS/nixpkgs/commit/d7b5082187009e415f22bd7993aefdf066b62717)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29690239473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9lrwhmhj1y7lzs9slm2zmxgv85gyrkqy-zennotes-desktop-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cczxb8798jallii9lpzsxl145m8jchz7-zennotes-desktop-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nqwlp64yrkk9k4g91r27pw1icbbdf176-zennotes-desktop-2.14.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zennotes-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zennotes-desktop
