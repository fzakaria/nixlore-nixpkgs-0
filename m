From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.34.0 -> 2.35.0
Date: Tue, 16 Jun 2026 15:55:35 +0000
Message-ID: <532355.c4720716583@nixpkgs.nixlore.dev>
In-Reply-To: <532355@nixpkgs.nixlore.dev>
References: <532355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532355#issuecomment-4720716583
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b54ed01`](https://github.com/Defelo/nixpkgs-review-gha/commit/b54ed0152b7f6457630cfaa4e6a1e7502e16622f))

Command: `nixpkgs-review pr 532355`
Commit: [`97823cb3dbef2c3915adb321b2c19321f0fae074`](https://github.com/NixOS/nixpkgs/commit/97823cb3dbef2c3915adb321b2c19321f0fae074) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97823cb3dbef2c3915adb321b2c19321f0fae074..pull/532355/head))
Merge: [`8ce51f6077512f352bce095d9d5ecbdc5c855860`](https://github.com/NixOS/nixpkgs/commit/8ce51f6077512f352bce095d9d5ecbdc5c855860)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27629823274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d4bs2q7vzxkaap8dq609hjhlkmpxf48l-dua-2.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7sysbf2363nbxfk63ih4xqdv7fkcplvw-dua-2.35.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5fsmw79krnxfb33wn7qmiixygaa91ar7-dua-2.35.0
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
