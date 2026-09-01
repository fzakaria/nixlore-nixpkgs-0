From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 3.7.8 -> 3.7.9
Date: Tue, 01 Sep 2026 21:11:53 +0000
Message-ID: <558887.c5500497516@nixpkgs.nixlore.dev>
In-Reply-To: <558887@nixpkgs.nixlore.dev>
References: <558887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558887#issuecomment-5500497516
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558887`
Commit: [`8cfdc063f34072064337cb428e755c33c486be98`](https://github.com/NixOS/nixpkgs/commit/8cfdc063f34072064337cb428e755c33c486be98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cfdc063f34072064337cb428e755c33c486be98..pull/558887/head))
Merge: [`f48bf577239514896bb10b9081ffa3d001d1b021`](https://github.com/NixOS/nixpkgs/commit/f48bf577239514896bb10b9081ffa3d001d1b021)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33558341884/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/y1gyh6zw5b18b8zbk41qb1jnpv482m8r-audacity-3.7.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/r71axywp1dhjlcngqc9nc2bpglaj53yz-audacity-3.7.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/z5mdcrl1hgf6p3ljwjirn8405biya8k8-audacity-3.7.9
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- audacity

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- audacity

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- audacity
