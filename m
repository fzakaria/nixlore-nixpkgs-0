From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.12.0 -> 0.13.0
Date: Fri, 03 Jul 2026 18:37:55 +0000
Message-ID: <538182.c4878663069@nixpkgs.nixlore.dev>
In-Reply-To: <538182@nixpkgs.nixlore.dev>
References: <538182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538182#issuecomment-4878663069
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d3cbca6`](https://github.com/Defelo/nixpkgs-review-gha/commit/d3cbca6ac2e5269af8e5b733bc7e918936962d84))

Command: `nixpkgs-review pr 538182`
Commit: [`e886b7d92cc68c4db521596bbdb428f372c88c65`](https://github.com/NixOS/nixpkgs/commit/e886b7d92cc68c4db521596bbdb428f372c88c65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e886b7d92cc68c4db521596bbdb428f372c88c65..pull/538182/head))
Merge: [`1dd08326f472e67adeb4bedfb6986bb89b7f88b6`](https://github.com/NixOS/nixpkgs/commit/1dd08326f472e67adeb4bedfb6986bb89b7f88b6)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28676683474/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fam26blgm3mjz3g21d0dn8mqxpbq9ldh-radicle-desktop-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i8mcq963cjsqvgkmpsipqpavl1m4l1f0-radicle-desktop-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/py6wiha0bz8fhrg1a9pywssc0h719h1z-radicle-desktop-0.13.0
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
