From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin-3k: 3000.13.0 -> 3000.14.0
Date: Mon, 08 Jun 2026 12:57:50 +0000
Message-ID: <529363.c4649205014@nixpkgs.nixlore.dev>
In-Reply-To: <529363@nixpkgs.nixlore.dev>
References: <529363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529363#issuecomment-4649205014
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`27b90f3`](https://github.com/Defelo/nixpkgs-review-gha/commit/27b90f3209d1917e6840f7b775de5faf2ee9dd38))

Command: `nixpkgs-review pr 529363 -a olivetin-3k.tests`
Commit: [`4a14806f7b36eb36f2baa0c7a35ea75bb679c653`](https://github.com/NixOS/nixpkgs/commit/4a14806f7b36eb36f2baa0c7a35ea75bb679c653) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a14806f7b36eb36f2baa0c7a35ea75bb679c653..pull/529363/head))
Merge: [`9af99f44c5952b125e13dc5dbd6937881e7931c7`](https://github.com/NixOS/nixpkgs/commit/9af99f44c5952b125e13dc5dbd6937881e7931c7)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27138677944

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i0xpdn1wkznml7qz4zizi7q063qf52yj-vm-test-run-olivetin \
  /nix/store/pqdw6xvfil85fqcdv5z83lbnarh7nf12-olivetin-3000.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mlyzdcza2b5gbnrax21x6k4ad5f0gfl8-olivetin-3000.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a7sljqrvm00c116wz9yp4k2d34ba3wfd-olivetin-3000.14.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- olivetin-3k
- olivetin-3k.tests.olivetin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin
