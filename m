From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: 0-unstable-2025-09-24 -> 0-unstable-2025-09-28
Date: Tue, 30 Sep 2025 06:27:28 +0000
Message-ID: <447387.c3350157417@nixpkgs.nixlore.dev>
In-Reply-To: <447387@nixpkgs.nixlore.dev>
References: <447387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447387#issuecomment-3350157417
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447387`
Commit: [`2afcc9abe846c1bdbd56ada1f36fe8024c7cdc97`](https://github.com/NixOS/nixpkgs/commit/2afcc9abe846c1bdbd56ada1f36fe8024c7cdc97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2afcc9abe846c1bdbd56ada1f36fe8024c7cdc97..pull/447387/head))
Merge: [`7c6de5eebb0d9a7c4c0de8cb3681b8519b06ad9c`](https://github.com/NixOS/nixpkgs/commit/7c6de5eebb0d9a7c4c0de8cb3681b8519b06ad9c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18120501223

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447387-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2c9hv8z7xrhdpyccs4vc47v6796g466q-bruijn-0-unstable-2025-09-28 \
  /nix/store/mzl5id7rxgzd7dxgss6ww5s41w7hbyw6-bruijn-0-unstable-2025-09-28-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447387-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jwiphm84s6z9793gqdvw5jlacn77142p-bruijn-0-unstable-2025-09-28 \
  /nix/store/r0s40n4hcna1g95z11xdndh7kp7xv0rd-bruijn-0-unstable-2025-09-28-data
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447387-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bpq39iwcy2661jk43v95bjh1pyb0741s-bruijn-0-unstable-2025-09-28 \
  /nix/store/f1ijjca7mnsigsn3ars2h5yazl12f30q-bruijn-0-unstable-2025-09-28-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447387-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c429b3wy8s2q57rhbr0nf3zpyfinrdfi-bruijn-0-unstable-2025-09-28 \
  /nix/store/4kqxcw3xl66bfp9i9na92q96blzsn0c0-bruijn-0-unstable-2025-09-28-data
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data
