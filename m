From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin: dev-2026-05 -> dev-2026-07, ols: remove haiku support for dev-2026-05
Date: Sun, 14 Jun 2026 09:06:03 +0000
Message-ID: <531578.c4701276795@nixpkgs.nixlore.dev>
In-Reply-To: <531578@nixpkgs.nixlore.dev>
References: <531578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531578#issuecomment-4701276795
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531578`
Commit: [`87c8ea87da4174caee1f96ab6f9c05355d1d7b7a`](https://github.com/NixOS/nixpkgs/commit/87c8ea87da4174caee1f96ab6f9c05355d1d7b7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87c8ea87da4174caee1f96ab6f9c05355d1d7b7a..pull/531578/head))
Merge: [`37c5cd82065817c039e6d5928d2a68cc25cdc4d7`](https://github.com/NixOS/nixpkgs/commit/37c5cd82065817c039e6d5928d2a68cc25cdc4d7)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27493684768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/63k0r1y50ffdbrn2x8k4q1gm579vbxwm-odin-dev-2026-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gp5dmlfxg1av93x25kh0kar3kvqxnbv1-odin-dev-2026-06
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- ols
:white_check_mark: 1 package built:

- odin

---
### `aarch64-linux`
:x: 1 package failed to build:

- ols
:white_check_mark: 1 package built:

- odin

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 2 packages still failing to build (also failed on master):

- odin
- ols

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages still failing to build (also failed on master):

- odin
- ols
