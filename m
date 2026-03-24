From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: Fix build by removing old patches
Date: Tue, 24 Mar 2026 13:59:19 +0000
Message-ID: <503045.c4118540552@nixpkgs.nixlore.dev>
In-Reply-To: <503045@nixpkgs.nixlore.dev>
References: <503045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503045#issuecomment-4118540552
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503045`
Commit: [`13a5ded55f21a17a54a70f8b8cba740cae5af3db`](https://github.com/NixOS/nixpkgs/commit/13a5ded55f21a17a54a70f8b8cba740cae5af3db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13a5ded55f21a17a54a70f8b8cba740cae5af3db..pull/503045/head))
Merge: [`48e1465ca3712b2582399e24bda40bfcb0f57c53`](https://github.com/NixOS/nixpkgs/commit/48e1465ca3712b2582399e24bda40bfcb0f57c53)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/23491327440

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503045-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/f9f6gg9rxapgmgdcvmv79a4r4b9q3ga6-atuin-desktop-0.2.20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503045-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/391jxi7bfw57p68fwh1alxvi5kx2f6p3-atuin-desktop-0.2.20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503045-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qhbpmggr3mn2nras3sd02md30kgk1jy9-atuin-desktop-0.2.20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503045-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/mkw28f20mna8ldin208q13b3zr1n1q3r-atuin-desktop-0.2.20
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
