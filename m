From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rad-key: 0.2.1 -> 0.2.2
Date: Tue, 06 Oct 2026 20:34:55 +0000
Message-ID: <571032.c6024951199@nixpkgs.nixlore.dev>
In-Reply-To: <571032@nixpkgs.nixlore.dev>
References: <571032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571032#issuecomment-6024951199
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0ffc309`](https://github.com/Defelo/nixpkgs-review-gha/commit/0ffc3092b71130e1077f5b58f59770e0326ad2cf))

Command: `nixpkgs-review pr 571032 --tests`
Commit: [`85003f05420dc07843c44f11d2c9a297fff44b12`](https://github.com/NixOS/nixpkgs/commit/85003f05420dc07843c44f11d2c9a297fff44b12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85003f05420dc07843c44f11d2c9a297fff44b12..pull/571032/head))
Merge: [`5a7b1faa539ebfb618c972907be5a8c3582fbd54`](https://github.com/NixOS/nixpkgs/commit/5a7b1faa539ebfb618c972907be5a8c3582fbd54)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37526440244/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/syqcwnf0cj4q0mkj1l13bvz5s0p6w8ny-rad-key-0.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jgn5mrzkfgnprdj2a28ahl8y2r4kvmb6-rad-key-0.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z5075q5sigxsgjm4zjssjk96xjk5zh5r-rad-key-0.2.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rad-key
