From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: 0-unstable-2025-10-28 -> 0-unstable-2025-11-01
Date: Thu, 06 Nov 2025 17:04:04 +0000
Message-ID: <459202.c3498388327@nixpkgs.nixlore.dev>
In-Reply-To: <459202@nixpkgs.nixlore.dev>
References: <459202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459202#issuecomment-3498388327
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459202`
Commit: [`f7b7373a0db1361825251488ea0e57167e963062`](https://github.com/NixOS/nixpkgs/commit/f7b7373a0db1361825251488ea0e57167e963062) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7b7373a0db1361825251488ea0e57167e963062..pull/459202/head))
Merge: [`c67475fb2748a7a2a60c0c020dfa7612935d6d27`](https://github.com/NixOS/nixpkgs/commit/c67475fb2748a7a2a60c0c020dfa7612935d6d27)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19142963529

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459202-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bznrsd3v4cc2fx7rnbp9kx3162awib27-bruijn-0-unstable-2025-11-01 \
  /nix/store/yixasng5l2cwla1ll4bjm7cxbq5dp838-bruijn-0-unstable-2025-11-01-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459202-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qzws0fvfsjm2v9faacrsbybzc2p63swp-bruijn-0-unstable-2025-11-01 \
  /nix/store/57y31pmmlgfkq7dkk9iy2yikv4knxplp-bruijn-0-unstable-2025-11-01-data
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459202-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/77r9wj8vvz8n0gjjkr9rspkzy2dwwdm6-bruijn-0-unstable-2025-11-01 \
  /nix/store/h81mv6jl98dakqgp5f86w2p8w5n6qg0b-bruijn-0-unstable-2025-11-01-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459202-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xjqgi6rwlzr2k4barivhdpc467x9rx03-bruijn-0-unstable-2025-11-01 \
  /nix/store/cbq0hf6rk0qnd2f2ilxwx7qx60lzy7af-bruijn-0-unstable-2025-11-01-data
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
