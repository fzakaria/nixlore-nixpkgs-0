From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 11:03:29 +0000
Message-ID: <559623.c5569650767@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5569650767
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 559623`
Commit: [`dde6cb5b818fa9f6f1f228db3e1ecf24b8ee4369`](https://github.com/NixOS/nixpkgs/commit/dde6cb5b818fa9f6f1f228db3e1ecf24b8ee4369) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dde6cb5b818fa9f6f1f228db3e1ecf24b8ee4369..pull/559623/head))
Merge: [`9d855b95788632493238f7aed154fd7ec696f2fd`](https://github.com/NixOS/nixpkgs/commit/9d855b95788632493238f7aed154fd7ec696f2fd)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34110308900/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/1iirb4411bmbbxcdilmkh92izcraax17-audacity-3.7.9 \
  /nix/store/ga5jjwdma40mgy6nqq1i58krn3ws1z01-audacity-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/mx2p54r2plr9imrv38i12h95vf7kfmci-audacity-4.0.0 \
  /nix/store/hfqgylf5i84whqab4jwm42gd06p68prf-audacity-3.7.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/825868rraggv93fs4s644yw3qg1x4ini-audacity-3.7.9
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- audacity
- audacity_3

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- audacity
- audacity_3

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- audacity
:white_check_mark: 1 package built:

- audacity_3
