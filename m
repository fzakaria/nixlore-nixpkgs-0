From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rembg: 2.0.67 -> 2.0.68
Date: Fri, 21 Nov 2025 09:04:13 +0000
Message-ID: <463644.c3562063523@nixpkgs.nixlore.dev>
In-Reply-To: <463644@nixpkgs.nixlore.dev>
References: <463644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463644#issuecomment-3562063523
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463644`
Commit: [`b9cf80e3a0a9ad6e7fadf6da44c06f9c32ef2e19`](https://github.com/NixOS/nixpkgs/commit/b9cf80e3a0a9ad6e7fadf6da44c06f9c32ef2e19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9cf80e3a0a9ad6e7fadf6da44c06f9c32ef2e19..pull/463644/head))
Merge: [`1b059e043145450a28e9fb39a8136382653608cf`](https://github.com/NixOS/nixpkgs/commit/1b059e043145450a28e9fb39a8136382653608cf)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19564732488

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463644-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y9cd0bkx2d8b70vr7xwsmcfvkv3w6mh9-alpaca-8.3.1 \
  /nix/store/f5pdhcldrrxbgxjfj4gfnhz974pjdcyv-python3.12-rembg-2.0.68 \
  /nix/store/6dyn8f8ydx1ba6yvww4shsvfhhf9gf49-python3.12-rembg-2.0.68-dist \
  /nix/store/bp6bpx5d31rkibg0snsfxmpygc3icvq7-python3.13-rembg-2.0.68 \
  /nix/store/gwi9qblfx6bbwnamfbmfm0wz2glh6ixz-python3.13-rembg-2.0.68-dist
```
---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on master):

- rembg
- rembg.dist

  :white_check_mark: 5 packages built:

- alpaca
- python312Packages.rembg
- python312Packages.rembg.dist
- python313Packages.rembg
- python313Packages.rembg.dist

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
