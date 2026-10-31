From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-rose-pine: add `ulic-youthlic` as maintainer, add update script and update
Date: Sat, 31 Oct 2026 11:40:01 +0000
Message-ID: <577368.c6542887843@nixpkgs.nixlore.dev>
In-Reply-To: <577368@nixpkgs.nixlore.dev>
References: <577368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577368#issuecomment-6542887843
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 577368`
Commit: [`5b8839fc761036e53c893a62f216d80a499be66b`](https://github.com/NixOS/nixpkgs/commit/5b8839fc761036e53c893a62f216d80a499be66b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b8839fc761036e53c893a62f216d80a499be66b..pull/577368/head))
Merge: [`9eacaa3dd5dff3dcc328a34e18a0bb45091f7964`](https://github.com/NixOS/nixpkgs/commit/9eacaa3dd5dff3dcc328a34e18a0bb45091f7964)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/41197590582/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/y6bal1fi91mign9ya465qsvcy8233vc2-fcitx5-rose-pine-0-unstable-2025-11-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/qcvbp5d8y09xba5l1v45sdkp2wp3zgxg-fcitx5-rose-pine-0-unstable-2025-11-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/x9i0r0h4vsda1aj7m7i0q2bgmlg2k9wf-fcitx5-rose-pine-0-unstable-2025-11-05
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fcitx5-rose-pine

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fcitx5-rose-pine

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fcitx5-rose-pine
