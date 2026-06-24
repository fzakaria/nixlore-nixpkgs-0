From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.6.11 -> 2026.6.13
Date: Wed, 24 Jun 2026 17:09:06 +0000
Message-ID: <534965.c4791800775@nixpkgs.nixlore.dev>
In-Reply-To: <534965@nixpkgs.nixlore.dev>
References: <534965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534965#issuecomment-4791800775
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 534965`
Commit: [`968238b44bfb84b517e91ef5e0ec08d36a516c7c`](https://github.com/NixOS/nixpkgs/commit/968238b44bfb84b517e91ef5e0ec08d36a516c7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/968238b44bfb84b517e91ef5e0ec08d36a516c7c..pull/534965/head))
Merge: [`f66768bb07fa51b84191010cff2cc013731b4e01`](https://github.com/NixOS/nixpkgs/commit/f66768bb07fa51b84191010cff2cc013731b4e01)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28111234803/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xqrn7n0ynraw74c0zxd0zybqm2j8mpgs-mise-2026.6.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/q5089qsa4fm1rf2dr6d8ylmcd79m62ag-mise-2026.6.13
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7jdxrgplh8gd9qbr1iccrrc5v442shvy-mise-2026.6.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7m766y3dx4b18lcmp29q6bbvkmkd6599-mise-2026.6.13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mise

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mise

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mise

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mise
