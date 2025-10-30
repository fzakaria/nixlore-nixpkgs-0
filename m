From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: 0-unstable-2025-10-09 -> 0-unstable-2025-10-28
Date: Thu, 30 Oct 2025 05:39:04 +0000
Message-ID: <456913.c3466205036@nixpkgs.nixlore.dev>
In-Reply-To: <456913@nixpkgs.nixlore.dev>
References: <456913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456913#issuecomment-3466205036
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456913`
Commit: [`9a78f804ffb836643b7fb1789e2ef184962ee716`](https://github.com/NixOS/nixpkgs/commit/9a78f804ffb836643b7fb1789e2ef184962ee716) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a78f804ffb836643b7fb1789e2ef184962ee716..pull/456913/head))
Merge: [`2a2e19810fad7e0f6fc027bd9450a9b66965f4e3`](https://github.com/NixOS/nixpkgs/commit/2a2e19810fad7e0f6fc027bd9450a9b66965f4e3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18930883509

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456913-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kmy6jv9mzvgs6fi5hf2q244kfl4rvcan-bruijn-0-unstable-2025-10-28 \
  /nix/store/w82fvgzin2xrjc6q0axgqw3wjm9mlz57-bruijn-0-unstable-2025-10-28-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456913-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p24w6452fhi9fny9rvm8xvlmmvhhlaxr-bruijn-0-unstable-2025-10-28 \
  /nix/store/l8fn329qq2vf59nvgpagnv76plhs3x58-bruijn-0-unstable-2025-10-28-data
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456913-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z994c50z1q5yzd2vcavgjanh6316fmym-bruijn-0-unstable-2025-10-28 \
  /nix/store/ggvjp6banxc4mk1pigrqh4j76r9x4mix-bruijn-0-unstable-2025-10-28-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456913-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4rs2bxwxlaiy1d07f980hkb0hfjxqd27-bruijn-0-unstable-2025-10-28 \
  /nix/store/nlmw4zww2bhj506jrhvmm8lczl561dgm-bruijn-0-unstable-2025-10-28-data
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
