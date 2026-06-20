From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intake: 2.0.9 -> 2.1.0a2
Date: Sat, 20 Jun 2026 05:41:38 +0000
Message-ID: <533505.c4756623428@nixpkgs.nixlore.dev>
In-Reply-To: <533505@nixpkgs.nixlore.dev>
References: <533505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533505#issuecomment-4756623428
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533505`
Commit: [`8cc0168240d2b05cb40954f079ed3d618340cc23`](https://github.com/NixOS/nixpkgs/commit/8cc0168240d2b05cb40954f079ed3d618340cc23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cc0168240d2b05cb40954f079ed3d618340cc23..pull/533505/head))
Merge: [`c259ec07d21fdae987d0177b7e55440f7f7a04de`](https://github.com/NixOS/nixpkgs/commit/c259ec07d21fdae987d0177b7e55440f7f7a04de)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27861674649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ay4s9hypipxzxyjmyd2m4ca6wc2ni15b-python3.13-intake-2.1.0a2 \
  /nix/store/z640rs9cjzh1safwwbyyk2pajpma60by-python3.14-intake-2.1.0a2 \
  /nix/store/h2vgl02j7bagrvy9ry4bs767yij0gz34-python3.13-intake-2.1.0a2-dist \
  /nix/store/0f47kc3mpi7jyyg48z9s0i6hzww6g7d1-python3.14-intake-2.1.0a2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2hrnram95z3bx4n6n6wc5fhpxqd6gdy4-python3.14-intake-2.1.0a2 \
  /nix/store/b1yb7l5wn473jbcf7xk3rx2zrv3h5j0s-python3.13-intake-2.1.0a2-dist \
  /nix/store/9k0nra96ljb918s3q1zq38f2rzm5rgqy-python3.13-intake-2.1.0a2 \
  /nix/store/c6a5q592xjqpvj5c7z23j6zarkxx6h15-python3.14-intake-2.1.0a2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ggxx2igpcp0093qdx8xnhmb70x4vbrg1-python3.13-intake-2.1.0a2 \
  /nix/store/bfc8ivywsn74k0fjhrl2zb405wsdkc99-python3.14-intake-2.1.0a2 \
  /nix/store/haqcjljmd5wwz9pk8hrsw4lsi0f9cclj-python3.13-intake-2.1.0a2-dist \
  /nix/store/1pfbgqnvz535ylyk16ffn6najj19yqnm-python3.14-intake-2.1.0a2-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.intake
- python314Packages.intake

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.intake
- python314Packages.intake

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.intake
- python314Packages.intake
