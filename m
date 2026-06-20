From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.9.0 -> 4.13.1
Date: Sat, 20 Jun 2026 05:43:53 +0000
Message-ID: <533502.c4756628473@nixpkgs.nixlore.dev>
In-Reply-To: <533502@nixpkgs.nixlore.dev>
References: <533502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533502#issuecomment-4756628473
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533502`
Commit: [`e4c209e20d2852971de6537ebcecb075d79bd185`](https://github.com/NixOS/nixpkgs/commit/e4c209e20d2852971de6537ebcecb075d79bd185) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4c209e20d2852971de6537ebcecb075d79bd185..pull/533502/head))
Merge: [`73709c7c0206ded6a4a2c6f62116976f8967579d`](https://github.com/NixOS/nixpkgs/commit/73709c7c0206ded6a4a2c6f62116976f8967579d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27861645673/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/b1rkqxj840q1wsyssigc3rc4lnw6223m-coturn-4.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/19c9yip9cs6rvmslpsqivzpbza7sra29-coturn-4.13.1
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- turn-rs
:white_check_mark: 1 package built:

- coturn

---
### `aarch64-linux`
:x: 1 package failed to build:

- turn-rs
:white_check_mark: 1 package built:

- coturn

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
