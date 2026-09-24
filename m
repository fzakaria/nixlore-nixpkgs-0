From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-artifact: 0.19.0 -> 0.20.0
Date: Thu, 24 Sep 2026 16:55:27 +0000
Message-ID: <566572.c5818459140@nixpkgs.nixlore.dev>
In-Reply-To: <566572@nixpkgs.nixlore.dev>
References: <566572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566572#issuecomment-5818459140
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5c597c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/5c597c3fb2ff08c213fcc843bf8f3cc9a0e9b5fc))

Command: `nixpkgs-review pr 566572 --tests`
Commit: [`12f2ec522924dce6f20c55186e2f15889ff20810`](https://github.com/NixOS/nixpkgs/commit/12f2ec522924dce6f20c55186e2f15889ff20810) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12f2ec522924dce6f20c55186e2f15889ff20810..pull/566572/head))
Merge: [`e0d1c43e0fd121a24a93115856ddd81c44101e28`](https://github.com/NixOS/nixpkgs/commit/e0d1c43e0fd121a24a93115856ddd81c44101e28)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/36028938554/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p3yvvkrhz0d4q585dvw1jxw5myax7yhv-radicle-artifact-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bzh8z95hrzzav18lwhd9y0c5rrn0l7g0-radicle-artifact-0.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1sk747snkpgmgzh54mc2whpk38mly97r-radicle-artifact-0.20.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
