From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedds: 0.10.5 -> 11.0.1
Date: Wed, 17 Jun 2026 21:31:48 +0000
Message-ID: <532790.c4735733395@nixpkgs.nixlore.dev>
In-Reply-To: <532790@nixpkgs.nixlore.dev>
References: <532790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532790#issuecomment-4735733395
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 532790`
Commit: [`9a2629a49ec1537d307f8d3bfbd36978b8598439`](https://github.com/NixOS/nixpkgs/commit/9a2629a49ec1537d307f8d3bfbd36978b8598439) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a2629a49ec1537d307f8d3bfbd36978b8598439..pull/532790/head))
Merge: [`5c546be72f5d286079e72f1a84fc9275ed75ae8f`](https://github.com/NixOS/nixpkgs/commit/5c546be72f5d286079e72f1a84fc9275ed75ae8f)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/27720636016/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/0cl2hv7gbipygliy6p2y2yvbvigmlip5-cyclonedds-11.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/9ddahdpxix7xhv948mx3dwa178kxq9kk-cyclonedds-11.0.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/4dns6kahg6x0qhcrgjh2a4hmdb4mlqb6-cyclonedds-11.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/0fi03ysj290jky64xg2fw7gn5bwwh8m4-cyclonedds-11.0.1
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nanomq

  :x: 2 packages failed to build:

- cyclonedds-cxx
- python313Packages.cyclonedds-python

  :white_check_mark: 1 package built:

- cyclonedds

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nanomq

  :x: 2 packages failed to build:

- cyclonedds-cxx
- python313Packages.cyclonedds-python

  :white_check_mark: 1 package built:

- cyclonedds

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- nanomq

  :x: 2 packages failed to build:

- cyclonedds-cxx
- python313Packages.cyclonedds-python

  :white_check_mark: 1 package built:

- cyclonedds

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- nanomq

  :x: 2 packages failed to build:

- cyclonedds-cxx
- python313Packages.cyclonedds-python

  :white_check_mark: 1 package built:

- cyclonedds
