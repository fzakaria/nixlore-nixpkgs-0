From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript_5: rename from typescript, add alias
Date: Sat, 05 Sep 2026 20:29:46 +0000
Message-ID: <560311.c5554580406@nixpkgs.nixlore.dev>
In-Reply-To: <560311@nixpkgs.nixlore.dev>
References: <560311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560311#issuecomment-5554580406
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560311 -p typescript`
Commit: [`22c20f9747c4b2534015f4d216ff86348adbd005`](https://github.com/NixOS/nixpkgs/commit/22c20f9747c4b2534015f4d216ff86348adbd005) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22c20f9747c4b2534015f4d216ff86348adbd005..pull/560311/head))
Merge: [`ed834336a5c013d47c3f90581524deac5a406b22`](https://github.com/NixOS/nixpkgs/commit/ed834336a5c013d47c3f90581524deac5a406b22)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33989980470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/07gl05y8gz97wgviccx991dxxkxy6bv7-typescript-5.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/1afiiscffhk1lrb96wsq9njkxy1ak1x3-typescript-5.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/077gmvrs7pbdyia77isb0r7i0ycalv6c-typescript-5.9.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- typescript

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- typescript

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- typescript
