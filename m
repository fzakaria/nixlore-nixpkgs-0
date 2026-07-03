From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-desktop: 0.12.0 -> 0.13.0
Date: Fri, 03 Jul 2026 19:45:55 +0000
Message-ID: <538191.c4878994087@nixpkgs.nixlore.dev>
In-Reply-To: <538191@nixpkgs.nixlore.dev>
References: <538191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538191#issuecomment-4878994087
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d3cbca6`](https://github.com/Defelo/nixpkgs-review-gha/commit/d3cbca6ac2e5269af8e5b733bc7e918936962d84))

Command: `nixpkgs-review pr 538191`
Commit: [`84928dbd5e89b7c8f081bb82a9eb310c37789669`](https://github.com/NixOS/nixpkgs/commit/84928dbd5e89b7c8f081bb82a9eb310c37789669) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84928dbd5e89b7c8f081bb82a9eb310c37789669..pull/538191/head))
Merge: [`10bf5047d386a19ef62f265ff7c02a982a01884d`](https://github.com/NixOS/nixpkgs/commit/10bf5047d386a19ef62f265ff7c02a982a01884d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28679466315/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f0pkyz6cxq6bmy5slbj2j837h26k8j6s-radicle-desktop-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8dnizwycpb92ip79l2ywv9y8h9x4gmhs-radicle-desktop-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bd2c5j0clqn89fcxj80p8d8g51x4qb08-radicle-desktop-0.13.0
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
