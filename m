From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.46.0 -> 3.0.3
Date: Tue, 24 Nov 2026 20:31:05 +0000
Message-ID: <588810.c7143667341@nixpkgs.nixlore.dev>
In-Reply-To: <588810@nixpkgs.nixlore.dev>
References: <588810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588810#issuecomment-7143667341
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 588810 --tests`
Commit: [`6533d176cca0c451c592d362cdf31959e45b773c`](https://github.com/NixOS/nixpkgs/commit/6533d176cca0c451c592d362cdf31959e45b773c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6533d176cca0c451c592d362cdf31959e45b773c..pull/588810/head))
Merge: [`9978fec79239f3bd14628db31009515aec0251d8`](https://github.com/NixOS/nixpkgs/commit/9978fec79239f3bd14628db31009515aec0251d8)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/45479281023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pn5xn4rhsqa0dg3l6pm6mrsijj0zhzyd-dua-3.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zyj3aa7y1ja9mr31a11brs6kk9n22nhj-dua-3.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i1z2rfcdf7h8s3fq28wc6d9a6cnl9zgh-dua-3.0.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dua
