From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] olivetin-3k: 3000.13.0 -> 3000.14.0
Date: Mon, 08 Jun 2026 13:27:28 +0000
Message-ID: <529522.c4649458606@nixpkgs.nixlore.dev>
In-Reply-To: <529522@nixpkgs.nixlore.dev>
References: <529522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529522#issuecomment-4649458606
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`27b90f3`](https://github.com/Defelo/nixpkgs-review-gha/commit/27b90f3209d1917e6840f7b775de5faf2ee9dd38))

Command: `nixpkgs-review pr 529522 -a olivetin-3k.tests`
Commit: [`46e7d9da43c42df9013b572273f84651fb26f8be`](https://github.com/NixOS/nixpkgs/commit/46e7d9da43c42df9013b572273f84651fb26f8be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46e7d9da43c42df9013b572273f84651fb26f8be..pull/529522/head))
Merge: [`031512299b2ccf420c7902b321fed255e64747aa`](https://github.com/NixOS/nixpkgs/commit/031512299b2ccf420c7902b321fed255e64747aa)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27140517138

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qp2mhmcrhkz9f57jqsq9l3p0x9lmlhbl-vm-test-run-olivetin \
  /nix/store/lvrf0wgxfyj09xfgc9ylc6551kxyg4q2-olivetin-3000.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5g88s68d6vf6ywac9bs1gs672myih9sb-olivetin-3000.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n4fwhbniq0y6daa2nsw2jq9kixf06y0y-olivetin-3000.14.0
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
