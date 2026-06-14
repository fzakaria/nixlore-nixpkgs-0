From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-server: fix darwin
Date: Sun, 14 Jun 2026 03:20:55 +0000
Message-ID: <531541.c4700563160@nixpkgs.nixlore.dev>
In-Reply-To: <531541@nixpkgs.nixlore.dev>
References: <531541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531541#issuecomment-4700563160
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531541`
Commit: [`e95a3a72d36e7cfa32963c638254ba1a747911e9`](https://github.com/NixOS/nixpkgs/commit/e95a3a72d36e7cfa32963c638254ba1a747911e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e95a3a72d36e7cfa32963c638254ba1a747911e9..pull/531541/head))
Merge: [`36f15b8fd747205ac7a997a009f797a028c074d0`](https://github.com/NixOS/nixpkgs/commit/36f15b8fd747205ac7a997a009f797a028c074d0)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27486296051/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kkx6i4biarq4mlkgpl5nas3yj10i8lh0-lemmy-server-0.19.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bld0lzz191nnfi812fzhc4xaj66lzm0v-lemmy-server-0.19.18
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- lemmy-server

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- lemmy-server
