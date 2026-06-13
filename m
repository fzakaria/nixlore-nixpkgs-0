From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konsave: 2.2.0 -> 2.3.0
Date: Sat, 13 Jun 2026 16:04:54 +0000
Message-ID: <531300.c4699043624@nixpkgs.nixlore.dev>
In-Reply-To: <531300@nixpkgs.nixlore.dev>
References: <531300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531300#issuecomment-4699043624
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531300`
Commit: [`e24cd3d2a17b950e4a686d0cbca4ea2c2151bf48`](https://github.com/NixOS/nixpkgs/commit/e24cd3d2a17b950e4a686d0cbca4ea2c2151bf48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e24cd3d2a17b950e4a686d0cbca4ea2c2151bf48..pull/531300/head))
Merge: [`a579762601ccce181efbf3648033e9685600de58`](https://github.com/NixOS/nixpkgs/commit/a579762601ccce181efbf3648033e9685600de58)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27471721095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4khpbckddjc2bbw807j0sfvsbj1sb0yg-konsave-2.3.0-dist \
  /nix/store/18mbq6qb2kpwghgs8cx2fab76i4ggjjk-konsave-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8016d15bx52divnk8kmsfpp50p6c29rb-konsave-2.3.0 \
  /nix/store/ik0fi7y6nvmzpy8s21rd96zfibgwaap9-konsave-2.3.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- konsave

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- konsave

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
