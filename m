From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: fix infinite loop on Zig 0.15.2
Date: Thu, 23 Oct 2025 17:28:57 +0000
Message-ID: <454965.c3438245258@nixpkgs.nixlore.dev>
In-Reply-To: <454965@nixpkgs.nixlore.dev>
References: <454965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454965#issuecomment-3438245258
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454965`
Commit: [`13c33dc3659cb6a73bca87232207d2d44ec01e74`](https://github.com/NixOS/nixpkgs/commit/13c33dc3659cb6a73bca87232207d2d44ec01e74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13c33dc3659cb6a73bca87232207d2d44ec01e74..pull/454965/head))
Merge: [`25a80c07c59eb6a509133b96e6b4ddf6252f4c34`](https://github.com/NixOS/nixpkgs/commit/25a80c07c59eb6a509133b96e6b4ddf6252f4c34)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18756501840

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454965-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6c5dqhzl80q8cz2c66qy18md9rw96ixr-ncdu-2.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454965-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l0igclw8magcqyjcrzqlgyqfvm7d7aw8-ncdu-2.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454965-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/npkxnivgpgzjiksxikz7zjyc6d619ymk-ncdu-2.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
