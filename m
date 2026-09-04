From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chhoto-url: 7.5.0 -> 7.5.1
Date: Fri, 04 Sep 2026 10:06:40 +0000
Message-ID: <559776.c5538907046@nixpkgs.nixlore.dev>
In-Reply-To: <559776@nixpkgs.nixlore.dev>
References: <559776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559776#issuecomment-5538907046
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a1e5b62`](https://github.com/Defelo/nixpkgs-review-gha/commit/a1e5b62a95c39b1ba833852cb3cc9aa25542e7d3))

Command: `nixpkgs-review pr 559776 -a chhoto-url.tests`
Commit: [`db829a79a839554b69696b25e6175deae28c0933`](https://github.com/NixOS/nixpkgs/commit/db829a79a839554b69696b25e6175deae28c0933) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db829a79a839554b69696b25e6175deae28c0933..pull/559776/head))
Merge: [`bfdd1c064ac10f61ecaaa89cd0b44d62dc29b11d`](https://github.com/NixOS/nixpkgs/commit/bfdd1c064ac10f61ecaaa89cd0b44d62dc29b11d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33860667108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ys4j69saiyybrq5x4gy29phkyh13jsjc-vm-test-run-chhoto-url \
  /nix/store/744vfcd2b37513v0lav8pj4xgalkq03h-chhoto-url-7.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/85r4l4hjs6y68ppfqzzilvzirfwslwwv-chhoto-url-7.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pxqng52b61wpxp3sbik92jsadam5xrm7-chhoto-url-7.5.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
