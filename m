From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lstk: 0.18.0 -> 0.20.1
Date: Mon, 03 Aug 2026 14:04:43 +0000
Message-ID: <548823.c5167398585@nixpkgs.nixlore.dev>
In-Reply-To: <548823@nixpkgs.nixlore.dev>
References: <548823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548823#issuecomment-5167398585
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548823`
Commit: [`a6f8a2f7f01f33e630442863dc31b1d3f4cd0b6d`](https://github.com/NixOS/nixpkgs/commit/a6f8a2f7f01f33e630442863dc31b1d3f4cd0b6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6f8a2f7f01f33e630442863dc31b1d3f4cd0b6d..pull/548823/head))
Merge: [`0fe0fc038d06c74d1123f1733793a821e21838f0`](https://github.com/NixOS/nixpkgs/commit/0fe0fc038d06c74d1123f1733793a821e21838f0)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30820543068/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g6zqjcp1iwsrqj9ppqlil8zldkwgp6p0-lstk-0.20.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2d9rh5j10br397lj2g4wca3r1nzz1ba1-lstk-0.20.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1md723cgfx9kdjmhyamzsivm9larc7d5-lstk-0.20.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- lstk

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- lstk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- lstk
