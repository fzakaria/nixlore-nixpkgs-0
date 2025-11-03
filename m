From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] sigsum: 0.11.2 -> 0.12.0
Date: Mon, 03 Nov 2025 19:36:25 +0000
Message-ID: <458210.c3482183527@nixpkgs.nixlore.dev>
In-Reply-To: <458210@nixpkgs.nixlore.dev>
References: <458210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458210#issuecomment-3482183527
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458210`
Commit: [`c57fbf61667463308a256d816c5e5ca57c3951bd`](https://github.com/NixOS/nixpkgs/commit/c57fbf61667463308a256d816c5e5ca57c3951bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c57fbf61667463308a256d816c5e5ca57c3951bd..pull/458210/head))
Merge: [`f21e5cb8046c109064df2b1176c49074ab16205e`](https://github.com/NixOS/nixpkgs/commit/f21e5cb8046c109064df2b1176c49074ab16205e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19046682012

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458210-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gy7rvw06c5sif9r2rdiigbvj28i0rk7b-sigsum-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458210-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3cw8k9gf8achaqwmflzd8102yw4x65c2-sigsum-0.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458210-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xky8mhqqa467ybyfi4n4rlz94h7mi2qf-sigsum-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458210-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n1fmffx2dsr2wz2ahbm15imrr2vfgira-sigsum-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sigsum
