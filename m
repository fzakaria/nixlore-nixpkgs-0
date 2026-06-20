From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvc: 1.21.0 -> 1.21.1
Date: Sat, 20 Jun 2026 12:18:28 +0000
Message-ID: <533584.c4757743042@nixpkgs.nixlore.dev>
In-Reply-To: <533584@nixpkgs.nixlore.dev>
References: <533584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533584#issuecomment-4757743042
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533584`
Commit: [`6b2a0f960968bc02443898df1d66e9cb9373732d`](https://github.com/NixOS/nixpkgs/commit/6b2a0f960968bc02443898df1d66e9cb9373732d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b2a0f960968bc02443898df1d66e9cb9373732d..pull/533584/head))
Merge: [`a746bab414ebe4e8fbe6a0ea402b0ed7c8213660`](https://github.com/NixOS/nixpkgs/commit/a746bab414ebe4e8fbe6a0ea402b0ed7c8213660)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27870778981/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8kimlc2gkb32qqjw7mjgbhv8l70l0i7d-nvc-1.21.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ylrvmyfnk88ikw5lks95425xny80p0kc-nvc-1.21.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/2yzkl1yl3kgi8aby63nphkxmigw5p530-nvc-1.21.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nvc

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nvc

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nvc
