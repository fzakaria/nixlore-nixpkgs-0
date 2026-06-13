From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostfolio: 3.3.0 -> 3.8.0
Date: Sat, 13 Jun 2026 17:32:13 +0000
Message-ID: <531221.c4699265965@nixpkgs.nixlore.dev>
In-Reply-To: <531221@nixpkgs.nixlore.dev>
References: <531221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531221#issuecomment-4699265965
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531221`
Commit: [`08d9a6e288e3c345f2afb692cb257be340641a7e`](https://github.com/NixOS/nixpkgs/commit/08d9a6e288e3c345f2afb692cb257be340641a7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08d9a6e288e3c345f2afb692cb257be340641a7e..pull/531221/head))
Merge: [`decb8e12203ce0f85e9512455d81a3eb5f404d4e`](https://github.com/NixOS/nixpkgs/commit/decb8e12203ce0f85e9512455d81a3eb5f404d4e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27473343081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/216g9bl8vkzkjqrs1jafbv44glna51s6-ghostfolio-3.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/01x3py028xfyvp7znzwzmif8nghkvlcx-ghostfolio-3.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ghostfolio

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ghostfolio

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- ghostfolio

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- ghostfolio
