From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvc: 1.23.0 -> 1.23.1
Date: Thu, 29 Oct 2026 09:19:50 +0000
Message-ID: <580362.c6492833583@nixpkgs.nixlore.dev>
In-Reply-To: <580362@nixpkgs.nixlore.dev>
References: <580362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580362#issuecomment-6492833583
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 580362`
Commit: [`9f27bd3565cd5651de3dcaa19408fe3d81375476`](https://github.com/NixOS/nixpkgs/commit/9f27bd3565cd5651de3dcaa19408fe3d81375476) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f27bd3565cd5651de3dcaa19408fe3d81375476..pull/580362/head))
Merge: [`976ef0bb0b580e64fae1ff9c4c0cf7a2fe414429`](https://github.com/NixOS/nixpkgs/commit/976ef0bb0b580e64fae1ff9c4c0cf7a2fe414429)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/40847848506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4zf3vlqlyy0kis2wbn2061ishhsr6v57-nvc-1.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/abql8p6qk7fyzpna9jf8ric5yxcp9cl1-nvc-1.23.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/mvpiwhjqw2xb9hjn3dc8lixj7fblqbi1-nvc-1.23.1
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
