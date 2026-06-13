From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] go-httpbin: 2.23.0 -> 2.23.1
Date: Sat, 13 Jun 2026 16:38:56 +0000
Message-ID: <531360.c4699131953@nixpkgs.nixlore.dev>
In-Reply-To: <531360@nixpkgs.nixlore.dev>
References: <531360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531360#issuecomment-4699131953
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531360`
Commit: [`e565b3c855a6d000c3e3eeafd61688cc1eba17d3`](https://github.com/NixOS/nixpkgs/commit/e565b3c855a6d000c3e3eeafd61688cc1eba17d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e565b3c855a6d000c3e3eeafd61688cc1eba17d3..pull/531360/head))
Merge: [`b33abe8fcb45f363e8f804bcbbd2c168ae127eb3`](https://github.com/NixOS/nixpkgs/commit/b33abe8fcb45f363e8f804bcbbd2c168ae127eb3)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27472609972/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x3ibwsjx1vsb071zzq2sy5ai0sanl6f4-go-httpbin-2.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rdrannwwzzx1v2dx186fmyn0yfv221vi-go-httpbin-2.23.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- go-httpbin
