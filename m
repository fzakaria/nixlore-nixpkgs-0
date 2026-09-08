From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral-language-server: migrate to typescript 7
Date: Tue, 08 Sep 2026 15:56:33 +0000
Message-ID: <560594.c5588034309@nixpkgs.nixlore.dev>
In-Reply-To: <560594@nixpkgs.nixlore.dev>
References: <560594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560594#issuecomment-5588034309
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560594`
Commit: [`68633853ecec5421f57be179f92b8ce57260e4a2`](https://github.com/NixOS/nixpkgs/commit/68633853ecec5421f57be179f92b8ce57260e4a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68633853ecec5421f57be179f92b8ce57260e4a2..pull/560594/head))
Merge: [`0ccc262a535e0aed21d642ace47bd82db07a7bd4`](https://github.com/NixOS/nixpkgs/commit/0ccc262a535e0aed21d642ace47bd82db07a7bd4)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34247575114/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/pz5frpv61ps0lv8wyc7ksf5756kg4x42-spectral-language-server-1.0.8-unstable-2023-06-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/q7834gf77w4jl7gjz47lknrz4g7fg0wg-spectral-language-server-1.0.8-unstable-2023-06-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/0vxyw5ksacy4ps2fa0073az4dkz179a3-spectral-language-server-1.0.8-unstable-2023-06-06
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- spectral-language-server

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- spectral-language-server

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- spectral-language-server
