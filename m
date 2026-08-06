From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncdu: 2.10.0 -> 2.11.0, enable system integration options
Date: Thu, 06 Aug 2026 10:22:52 +0000
Message-ID: <549828.c5203376572@nixpkgs.nixlore.dev>
In-Reply-To: <549828@nixpkgs.nixlore.dev>
References: <549828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549828#issuecomment-5203376572
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dbaa56f`](https://github.com/Defelo/nixpkgs-review-gha/commit/dbaa56fa0dbcda75a707627de7585c08e329f9c9))

Command: `nixpkgs-review pr 549828`
Commit: [`040998365b2e8136c9a2fffe4087676f5de09107`](https://github.com/NixOS/nixpkgs/commit/040998365b2e8136c9a2fffe4087676f5de09107) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/040998365b2e8136c9a2fffe4087676f5de09107..pull/549828/head))
Merge: [`b4f783854f8a68af2c28810f519ab3a895817ab4`](https://github.com/NixOS/nixpkgs/commit/b4f783854f8a68af2c28810f519ab3a895817ab4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31091704310/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z65hsdgazn9p3m1wz1nvyqk5ggajplz2-ncdu-2.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h9a4p2032i8zdn8l3750dwgllnsvcpb7-ncdu-2.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/55lyhd9s97w1k0bd0j2src8523qbiqmn-ncdu-2.11.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ncdu
