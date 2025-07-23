From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koto{,-ls}: 0.15.3 -> 0.16.0
Date: Wed, 23 Jul 2025 23:08:49 +0000
Message-ID: <427820.c3111038328@nixpkgs.nixlore.dev>
In-Reply-To: <427820@nixpkgs.nixlore.dev>
References: <427820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427820#issuecomment-3111038328
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427820`
Commit: [`efba5cc1c2a5bacbeea56ff40008a0508af0e0a8`](https://github.com/NixOS/nixpkgs/commit/efba5cc1c2a5bacbeea56ff40008a0508af0e0a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efba5cc1c2a5bacbeea56ff40008a0508af0e0a8..pull/427820/head))
Merge: [`b4f7bdf671c786b7307b33caef368816272b1e0d`](https://github.com/NixOS/nixpkgs/commit/b4f7bdf671c786b7307b33caef368816272b1e0d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16483421122

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427820-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/53byfd92javdq4klim6bw3nyrwgjb8g3-koto-ls-0.16.0 \
  /nix/store/zxkf5ygrc2ys86ggfpys0b7zzj879q9k-koto-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427820-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2nnn4fh3r3cl8v4220g1fcbbr5ylv4ad-koto-0.16.0 \
  /nix/store/3azvl62bp1qk9dcf6r59hn2a2mafh9w9-koto-ls-0.16.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427820-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sh14ichf4qdmxl8zz4w761zx807z1xil-koto-0.16.0 \
  /nix/store/52wq3h49lla2c9z4lw0pnp4vj5zbhwkm-koto-ls-0.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- koto
- koto-ls

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- koto
- koto-ls

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- koto
- koto-ls

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- koto
- koto-ls
