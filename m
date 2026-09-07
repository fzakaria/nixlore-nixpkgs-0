From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open62541: 1.4.17 -> 1.4.20
Date: Mon, 07 Sep 2026 14:19:16 +0000
Message-ID: <560881.c5571975786@nixpkgs.nixlore.dev>
In-Reply-To: <560881@nixpkgs.nixlore.dev>
References: <560881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560881#issuecomment-5571975786
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560881`
Commit: [`9944ce4ced02dd54f3aec6fb3c5b0e5e64c73952`](https://github.com/NixOS/nixpkgs/commit/9944ce4ced02dd54f3aec6fb3c5b0e5e64c73952) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9944ce4ced02dd54f3aec6fb3c5b0e5e64c73952..pull/560881/head))
Merge: [`69704ed1eb8a3cc7c05584be1cc0e2d20fb213d3`](https://github.com/NixOS/nixpkgs/commit/69704ed1eb8a3cc7c05584be1cc0e2d20fb213d3)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34131705918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/lk4z1ab1kqyfslmyr1ifql9k12w8az1n-open62541pp-0.21.3 \
  /nix/store/c5z6aby6vzlbpa37nrnp0jp2pjgrdzvi-open62541-1.4.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/jmahssnp1zv0apjzn0rvc6aczblb9cbk-open62541pp-0.21.3 \
  /nix/store/2k3kg7445k563z3gidfylb6n2fzkglm6-open62541-1.4.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/y1hlca3mw371klnzi5cav1b0k3hbjm3c-open62541pp-0.21.3 \
  /nix/store/8haklpqdgjfqkn1l20l9jy554w7hrjys-open62541-1.4.20
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- open62541
- open62541pp

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- open62541
- open62541pp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- open62541
- open62541pp
