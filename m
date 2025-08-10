From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: update gen outputHash
Date: Sun, 10 Aug 2025 14:35:03 +0000
Message-ID: <432536.c3172676776@nixpkgs.nixlore.dev>
In-Reply-To: <432536@nixpkgs.nixlore.dev>
References: <432536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432536#issuecomment-3172676776
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432536 -a olivetin.tests`
Commit: [`4c85090d136750a21066a88424d9c73635e07726`](https://github.com/NixOS/nixpkgs/commit/4c85090d136750a21066a88424d9c73635e07726) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c85090d136750a21066a88424d9c73635e07726..pull/432536/head))
Merge: [`a7aecc0cfe7f020ad27975f88f3e24cd6dbf33f7`](https://github.com/NixOS/nixpkgs/commit/a7aecc0cfe7f020ad27975f88f3e24cd6dbf33f7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16862585410

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432536-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r2wnd3zyix1av5n5zsp655gb2xs0gq0m-olivetin-2025.7.29 \
  /nix/store/f0a6flb37pb7my70srxr6lapymb12rda-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432536-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vc91j18sfxr0x96s2kdi7nz2ah4v629f-olivetin-2025.7.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-432536-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jcfydbgzw885px1sgk21dc2dj9w9nd94-olivetin-2025.7.29
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin
- olivetin.tests.olivetin

---
### `aarch64-linux`

  :x: 1 package failed to build:

- olivetin.tests.olivetin

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- olivetin.tests.olivetin

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- olivetin.tests.olivetin

  :white_check_mark: 1 package built:

- olivetin
