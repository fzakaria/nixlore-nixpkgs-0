From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: Fix build issues with GCC 15
Date: Mon, 05 Jan 2026 19:43:59 +0000
Message-ID: <477239.c3711849861@nixpkgs.nixlore.dev>
In-Reply-To: <477239@nixpkgs.nixlore.dev>
References: <477239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477239#issuecomment-3711849861
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477239`
Commit: [`40a89158ab89186e29790ec868278a45f7b475c8`](https://github.com/NixOS/nixpkgs/commit/40a89158ab89186e29790ec868278a45f7b475c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40a89158ab89186e29790ec868278a45f7b475c8..pull/477239/head))
Merge: [`8aa93d7ea98812ae3f4ea45385da1258746e7226`](https://github.com/NixOS/nixpkgs/commit/8aa93d7ea98812ae3f4ea45385da1258746e7226)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20725787172

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477239-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7hz5r3d21xv0pizrag4biiv20hndcdfx-atuin-desktop-0.2.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477239-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/rf4d13bj48s6mndm993rx2knn7b9ymcm-atuin-desktop-0.2.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477239-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6mgsxjz5fj4a5wn33q151dyvasvckf2l-atuin-desktop-0.2.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477239-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4zr3cy5ay3fa2b4ss3lvl5dyvsc6ii4s-atuin-desktop-0.2.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop
