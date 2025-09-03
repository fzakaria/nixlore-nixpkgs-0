From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] smtp4dev: 3.8.6 -> 3.9.0, add version check
Date: Wed, 03 Sep 2025 17:44:17 +0000
Message-ID: <439921.c3250185210@nixpkgs.nixlore.dev>
In-Reply-To: <439921@nixpkgs.nixlore.dev>
References: <439921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439921#issuecomment-3250185210
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439921`
Commit: [`82822c9232046ab7add756aac4fd4e1a53735b0f`](https://github.com/NixOS/nixpkgs/commit/82822c9232046ab7add756aac4fd4e1a53735b0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82822c9232046ab7add756aac4fd4e1a53735b0f..pull/439921/head))
Merge: [`97146f342fc6a9a93e3b5d34d6e80e1c04318705`](https://github.com/NixOS/nixpkgs/commit/97146f342fc6a9a93e3b5d34d6e80e1c04318705)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17441172994

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439921-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gbd5q0dn9id5fdxy6ciir3vbn0jdc3wq-smtp4dev-3.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439921-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z5cm6444jwlsxhl5i58c4n6rcndaa8wn-smtp4dev-3.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439921-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g5f44h5mi0hx12p4svpd47g0a1dha6aw-smtp4dev-3.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439921-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j231z65s2wh3iilbhz4bhqk6w9d9pxgw-smtp4dev-3.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
