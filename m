From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broot: 1.49.1 -> 1.53.0, add updateScript, refactor
Date: Wed, 12 Nov 2025 15:42:40 +0000
Message-ID: <457552.c3522602235@nixpkgs.nixlore.dev>
In-Reply-To: <457552@nixpkgs.nixlore.dev>
References: <457552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457552#issuecomment-3522602235
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457552`
Commit: [`5b7d135173f0002749a9ad178d42fe7e6eed5615`](https://github.com/NixOS/nixpkgs/commit/5b7d135173f0002749a9ad178d42fe7e6eed5615) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b7d135173f0002749a9ad178d42fe7e6eed5615..pull/457552/head))
Merge: [`97ed93519aafd8c82a7b3b06a9b11853e801e850`](https://github.com/NixOS/nixpkgs/commit/97ed93519aafd8c82a7b3b06a9b11853e801e850)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19302189029

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457552-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r0y8kwk1r0k2byrs3hj291axn4i0gj4n-broot-1.53.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457552-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jgv78rdi2dz3r366bny312dpgdclb6j3-broot-1.53.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457552-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j7x74wv8pwsfb2vvibs2ri14viq7yx9w-broot-1.53.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457552-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f82b6xwr0y811f7qii0m1hahlcs0i36w-broot-1.53.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- broot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- broot

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- broot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- broot
