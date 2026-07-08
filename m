From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sneakerweb: init at 1.0.1
Date: Wed, 08 Jul 2026 00:02:15 +0000
Message-ID: <539297.c4910136678@nixpkgs.nixlore.dev>
In-Reply-To: <539297@nixpkgs.nixlore.dev>
References: <539297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539297#issuecomment-4910136678
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539297`
Commit: [`4ff8bf38c2d2855a457068b3d98afdc52fdde9eb`](https://github.com/NixOS/nixpkgs/commit/4ff8bf38c2d2855a457068b3d98afdc52fdde9eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ff8bf38c2d2855a457068b3d98afdc52fdde9eb..pull/539297/head))
Merge: [`7173314bbfe23c5e8d418f12cc4f87578dec3384`](https://github.com/NixOS/nixpkgs/commit/7173314bbfe23c5e8d418f12cc4f87578dec3384)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28907131633/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1aavgrxl336m5y5bkf96cga1pf49x8l7-sneakerweb-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w22xb4wg9gy7f35q80nb0j9vnd47v9wd-sneakerweb-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/al8xky18ksmfxqw4zrs1py50ibnxvjxw-sneakerweb-1.0.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sneakerweb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sneakerweb

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sneakerweb
