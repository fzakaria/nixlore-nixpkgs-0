From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-desktop: 0.14.0 -> 0.15.0
Date: Fri, 14 Aug 2026 18:31:10 +0000
Message-ID: <552722.c5296827164@nixpkgs.nixlore.dev>
In-Reply-To: <552722@nixpkgs.nixlore.dev>
References: <552722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552722#issuecomment-5296827164
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`137d82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/137d82d448d414471076136a1b023117b7330f17))

Command: `nixpkgs-review pr 552722`
Commit: [`8f75bfd6975e310b9e2e5f75a2bcedd772e919fc`](https://github.com/NixOS/nixpkgs/commit/8f75bfd6975e310b9e2e5f75a2bcedd772e919fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f75bfd6975e310b9e2e5f75a2bcedd772e919fc..pull/552722/head))
Merge: [`6381ac89e27c10fc3c2998307684564664b0b866`](https://github.com/NixOS/nixpkgs/commit/6381ac89e27c10fc3c2998307684564664b0b866)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31827119301/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/002a6359rgcjs7dv5v69skqvqi578v4d-radicle-desktop-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cb76rq9sbadk0zmijxhwd5fr7a8prcsv-radicle-desktop-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fw48nnn0ld01fnrfr724fh0vr3c3dpjj-radicle-desktop-0.15.0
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
