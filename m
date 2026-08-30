From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-xcb: build with guile 3
Date: Sun, 30 Aug 2026 10:58:10 +0000
Message-ID: <557863.c5468266339@nixpkgs.nixlore.dev>
In-Reply-To: <557863@nixpkgs.nixlore.dev>
References: <557863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557863#issuecomment-5468266339
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557863`
Commit: [`8e1a83260f127f116ede92a2ce226988c8d8d1cc`](https://github.com/NixOS/nixpkgs/commit/8e1a83260f127f116ede92a2ce226988c8d8d1cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e1a83260f127f116ede92a2ce226988c8d8d1cc..pull/557863/head))
Merge: [`23caec68bbde67202340c0a0cb39e6830723cfdf`](https://github.com/NixOS/nixpkgs/commit/23caec68bbde67202340c0a0cb39e6830723cfdf)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33307517858/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/r79sm9s88hn3b5b5yqf2vrjmjqmp0jc4-guile-xcb-1.3-unstable-2017-05-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/c490imda4iz424w233z9ma3mc368dckc-guile-xcb-1.3-unstable-2017-05-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/jzg5qjl6fdpvllcffai432cs8dq3d2j3-guile-xcb-1.3-unstable-2017-05-28
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- guile-xcb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- guile-xcb

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- guile-xcb
