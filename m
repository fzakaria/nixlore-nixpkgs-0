From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-desktop: 0.11.0 -> 0.12.0
Date: Tue, 09 Jun 2026 16:28:26 +0000
Message-ID: <529986.c4661821318@nixpkgs.nixlore.dev>
In-Reply-To: <529986@nixpkgs.nixlore.dev>
References: <529986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529986#issuecomment-4661821318
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c0eee72`](https://github.com/Defelo/nixpkgs-review-gha/commit/c0eee721f8fe0d42d8c4b6b2c358ade168f0c250))

Command: `nixpkgs-review pr 529986`
Commit: [`1183c0145b87945dc9350af37b2c8ccd1d785e23`](https://github.com/NixOS/nixpkgs/commit/1183c0145b87945dc9350af37b2c8ccd1d785e23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1183c0145b87945dc9350af37b2c8ccd1d785e23..pull/529986/head))
Merge: [`9947dd9bec88fcde567b4a6409baef563bc65125`](https://github.com/NixOS/nixpkgs/commit/9947dd9bec88fcde567b4a6409baef563bc65125)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27219068703

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wla0zgn2p508fzdk29pl24pqi612mlbg-radicle-desktop-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hgx69gyds5pp2fmvm8n0393v1smxjx9s-radicle-desktop-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9406039907r6dsi0bz22c6sk5s34gs0s-radicle-desktop-0.12.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-desktop
