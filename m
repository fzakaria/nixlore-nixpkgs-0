From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurobi: 13.0.3 -> 14.0.0
Date: Tue, 01 Dec 2026 23:08:06 +0000
Message-ID: <595200.c7328872309@nixpkgs.nixlore.dev>
In-Reply-To: <595200@nixpkgs.nixlore.dev>
References: <595200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595200#issuecomment-7328872309
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595200`
Commit: [`114a559b9dd8e8cedbcac4e368a20fa937465dc8`](https://github.com/NixOS/nixpkgs/commit/114a559b9dd8e8cedbcac4e368a20fa937465dc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/114a559b9dd8e8cedbcac4e368a20fa937465dc8..pull/595200/head))
Merge: [`6bbae0bcfa2fa533ca44dbd4c047e057fb4f500e`](https://github.com/NixOS/nixpkgs/commit/6bbae0bcfa2fa533ca44dbd4c047e057fb4f500e)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/46765058167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/1dbf1d8906s5g8b4g3nmaq5qm84llbma-python3.14-gurobipy-14.0.0 \
  /nix/store/qd30rggrrc3dbn7lhi9d937p1b818vbl-python3.13-gurobipy-14.0.0 \
  /nix/store/f6f58nrjyvak1s2dnrh2x3n41z6zw7r3-python3.13-gurobipy-14.0.0-dist \
  /nix/store/hxd03njy5b4g79289m31rls3j55qzqg8-gurobi-14.0.0 \
  /nix/store/janf1jvfm6m9f2ayf221v9x0x64pzqk7-python3.14-gurobipy-14.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/1gswpaj2asljimc0ha6k4bcqb256547k-python3.14-gurobipy-14.0.0-dist \
  /nix/store/w2jd2k8g924h8vla426hv5x8fb1lg6ks-python3.13-gurobipy-14.0.0-dist \
  /nix/store/z6s6h6bmskkp3i79gir5j102h0v21sma-python3.14-gurobipy-14.0.0 \
  /nix/store/hl9r34fwi981y0mhl27ff7kdn0bvz4wn-python3.13-gurobipy-14.0.0 \
  /nix/store/wbc8fi17nxwf9431dwvjqc8zngkkqzjr-gurobi-14.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/brhppaxjqlvhm9a9163mkflwhxgszv6w-python3.13-gurobipy-14.0.0 \
  /nix/store/d5cgk3jsdcmdplgd00bbx85nda444wgf-python3.13-gurobipy-14.0.0-dist \
  /nix/store/0vj2fla9jkbka72zg7dsp5zpzqaa0nf7-python3.14-gurobipy-14.0.0-dist \
  /nix/store/36k6a17lcq8w6lp3vviy20v60zkrphxy-python3.14-gurobipy-14.0.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.gurobipy
- python314Packages.gurobipy
- gurobi

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python314Packages.gurobipy
- gurobi
- python313Packages.gurobipy

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.gurobipy
- python314Packages.gurobipy
