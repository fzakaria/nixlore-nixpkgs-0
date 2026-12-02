From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.22.0 -> 0.22.1
Date: Wed, 02 Dec 2026 08:25:49 +0000
Message-ID: <596477.c7339436895@nixpkgs.nixlore.dev>
In-Reply-To: <596477@nixpkgs.nixlore.dev>
References: <596477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596477#issuecomment-7339436895
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 596477 --tests`
Commit: [`614b1a1ea1b35ba66aad94414e6c67bb9a6f636c`](https://github.com/NixOS/nixpkgs/commit/614b1a1ea1b35ba66aad94414e6c67bb9a6f636c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/614b1a1ea1b35ba66aad94414e6c67bb9a6f636c..pull/596477/head))
Merge: [`8f699ec8c9d0ec93f63d756bebae2dc7be44f15e`](https://github.com/NixOS/nixpkgs/commit/8f699ec8c9d0ec93f63d756bebae2dc7be44f15e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46839811456/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4aza5kms93pgbzw2zx54jj1v8jsdl2r1-aerc-0.22.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/riqivj6pmsjqxfhn4mgbfm419iir0zga-aerc-0.22.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- aerc
