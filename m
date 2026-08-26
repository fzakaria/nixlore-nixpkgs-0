From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurobi: 13.0.2 -> 13.0.3
Date: Wed, 26 Aug 2026 22:35:55 +0000
Message-ID: <556394.c5431910015@nixpkgs.nixlore.dev>
In-Reply-To: <556394@nixpkgs.nixlore.dev>
References: <556394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556394#issuecomment-5431910015
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 556394`
Commit: [`6cca552e0d4c4923cb4bd5e4717685b8a1036aa6`](https://github.com/NixOS/nixpkgs/commit/6cca552e0d4c4923cb4bd5e4717685b8a1036aa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cca552e0d4c4923cb4bd5e4717685b8a1036aa6..pull/556394/head))
Merge: [`c3c215ba1cc55392b115c6b06aed3a627557772d`](https://github.com/NixOS/nixpkgs/commit/c3c215ba1cc55392b115c6b06aed3a627557772d)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33019859499/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/3syi3mgisiakm7lr29j5z721i1kqb135-python3.13-gurobipy-13.0.3 \
  /nix/store/yls0hialb396j0simcrfv5mlpbmwkpgm-python3.14-gurobipy-13.0.3-dist \
  /nix/store/lq45ch7xx2appxklrvbg0d7z80sp57c4-python3.14-gurobipy-13.0.3 \
  /nix/store/qs8x7686k39jqlza40i25f34r86x3i69-gurobi-13.0.3 \
  /nix/store/ln6prij7c87plbsdqbmfhpkmcrimp5lr-python3.13-gurobipy-13.0.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/mpmv92rvzjcbkmbcy2rl6biikmdnybn7-python3.14-gurobipy-13.0.3-dist \
  /nix/store/mlamxih101b9k8v29qkdiwy3v6l14r7q-python3.13-gurobipy-13.0.3-dist \
  /nix/store/wzbglfmsc6082yav4ngj4dm1bpkcmrjz-gurobi-13.0.3 \
  /nix/store/m5fnyj444pfzwpd01ak6rckz9839d7lz-python3.13-gurobipy-13.0.3 \
  /nix/store/x3kmngcgkiy4rcb245iv7zmf9kigflmk-python3.14-gurobipy-13.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/aqads9jfrk3s6cxf6lv74l2v8b6n0l7v-python3.13-gurobipy-13.0.3 \
  /nix/store/9dg8m3q370svxv7h4qinbz5bpzfh58n1-python3.13-gurobipy-13.0.3-dist \
  /nix/store/6fwhiqxxcig8rs4894p3qkpd3naa159r-python3.14-gurobipy-13.0.3-dist \
  /nix/store/hs5ngzvlw7a3f7lqfd608yf6b6b18h68-python3.14-gurobipy-13.0.3
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- gurobi
- python313Packages.gurobipy
- python314Packages.gurobipy

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- gurobi
- python313Packages.gurobipy
- python314Packages.gurobipy

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.gurobipy
- python314Packages.gurobipy
