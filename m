From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontainer: 1.5.2 -> 1.6.1
Date: Sat, 08 Aug 2026 05:16:20 +0000
Message-ID: <550388.c5224684978@nixpkgs.nixlore.dev>
In-Reply-To: <550388@nixpkgs.nixlore.dev>
References: <550388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550388#issuecomment-5224684978
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550388`
Commit: [`4d1bf085f51f9f601cdef2da4fd4a82abace5e17`](https://github.com/NixOS/nixpkgs/commit/4d1bf085f51f9f601cdef2da4fd4a82abace5e17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d1bf085f51f9f601cdef2da4fd4a82abace5e17..pull/550388/head))
Merge: [`e1fe4ef719e5f6e645ba91afddcf8ef4ec449d7f`](https://github.com/NixOS/nixpkgs/commit/e1fe4ef719e5f6e645ba91afddcf8ef4ec449d7f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31241118197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/09qskzyj0q0nrlz6zkdmjqax017dy8m7-kontainer-1.6.1 \
  /nix/store/h68kza8fd62ni0slb6yg9ngi7a13hbax-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9841md1dk54qqjabildnalmbhawjabnd-config-nix-unit \
  /nix/store/2li7ywppvbjavi9i2hkr093zwjgwknsk-kontainer-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/34g2d86z5aria4d8a4ijmbza6zbhiv61-config-nix-unit
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- kontainer
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- kontainer
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- tests.config-nix-unit
