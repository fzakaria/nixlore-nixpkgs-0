From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grantlee: migrate to pkgs/by-name
Date: Sat, 30 May 2026 19:33:49 +0000
Message-ID: <526075.c4584159159@nixpkgs.nixlore.dev>
In-Reply-To: <526075@nixpkgs.nixlore.dev>
References: <526075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526075#issuecomment-4584159159
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#526075](https://github.com/NixOS/nixpkgs/pull/526075)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526075`
Commit: [`8ee83677f83fef57cc4b06846ff64c739fd4b533`](https://github.com/NixOS/nixpkgs/commit/8ee83677f83fef57cc4b06846ff64c739fd4b533) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ee83677f83fef57cc4b06846ff64c739fd4b533..pull/526075/head))
Merge: [`3e1e7f2fca3cf21c85d194ceccd142987b469810`](https://github.com/NixOS/nixpkgs/commit/3e1e7f2fca3cf21c85d194ceccd142987b469810)

Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/26692553404

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526075-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/clhzqsnxccykng1kphdb1qmp7a0pgwqd-skrooge-25.10.0 \
  /nix/store/8yz5yw3f5ignpjj9c8a43n226kszjqzf-subsurface-6.0.5504
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526075-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/gkm2pciz6irqpsfq22is87kpny0z0dh1-skrooge-25.10.0 \
  /nix/store/i63vll8w26wx8zrr8ff57pvlz69861z3-subsurface-6.0.5504
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- skrooge
- subsurface

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- skrooge
- subsurface

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
