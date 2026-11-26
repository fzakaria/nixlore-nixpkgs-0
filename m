From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: 1.26.06 -> 1.26.11
Date: Thu, 26 Nov 2026 15:11:52 +0000
Message-ID: <593119.c7195921974@nixpkgs.nixlore.dev>
In-Reply-To: <593119@nixpkgs.nixlore.dev>
References: <593119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593119#issuecomment-7195921974
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 593119`
Commit: [`a9fa18b64de10657865aaa45e9b70f0eda68e0fc`](https://github.com/NixOS/nixpkgs/commit/a9fa18b64de10657865aaa45e9b70f0eda68e0fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9fa18b64de10657865aaa45e9b70f0eda68e0fc..pull/593119/head))
Merge: [`62015ed0903fbdaa7a8b65b96414c995d1560e73`](https://github.com/NixOS/nixpkgs/commit/62015ed0903fbdaa7a8b65b96414c995d1560e73)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/45843131955/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/q7z60fmb7hmxqh3m5rg3mlk8h1jwfn00-macaulay2-1.26.11 \
  /nix/store/llacrjyy4xbdq9a7lal0gjg90gls2ns2-vimplugin-macaulay2-1.26.06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/12bbs200dv2naijlll5cljgcgig6yv65-macaulay2-1.26.11 \
  /nix/store/1kmba9s3v3fwvvsm5y6yzibyc9da263r-vimplugin-macaulay2-1.26.06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/722hvpdp5ayyx212laxwk2gcf2f8dvr9-macaulay2-1.26.11 \
  /nix/store/xzp7xpj3l21801arkzmi517v1i1fba2n-vimplugin-macaulay2-1.26.06
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- macaulay2
- vimPlugins.macaulay2

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- macaulay2
- vimPlugins.macaulay2

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- macaulay2
- vimPlugins.macaulay2
