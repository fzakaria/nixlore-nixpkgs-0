From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kneed: 0.8.6 -> 0.9.0
Date: Sun, 25 Oct 2026 09:21:13 +0000
Message-ID: <578150.c6395881641@nixpkgs.nixlore.dev>
In-Reply-To: <578150@nixpkgs.nixlore.dev>
References: <578150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578150#issuecomment-6395881641
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578150`
Commit: [`e5c86847fb9191d98e0ec8fb076f10eb5d753253`](https://github.com/NixOS/nixpkgs/commit/e5c86847fb9191d98e0ec8fb076f10eb5d753253) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5c86847fb9191d98e0ec8fb076f10eb5d753253..pull/578150/head))
Merge: [`acfd928b5fcb8610bb75f9d0df59ba12d0196e33`](https://github.com/NixOS/nixpkgs/commit/acfd928b5fcb8610bb75f9d0df59ba12d0196e33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40179533252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8s0zh72fff7s0s5xmavwz2jn3akwy19g-python3.14-kneed-0.9.0 \
  /nix/store/naqvf7fpm7f4lx5h8524pbj2z94lynr5-python3.13-kneed-0.9.0-dist \
  /nix/store/2mgvc89f3mihkf4dv3wfpjymhvcif6r9-python3.13-kneed-0.9.0 \
  /nix/store/x9rs6wal250bz57f3k56dcibvaixw88a-python3.14-kneed-0.9.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xba4xjla23finiaxc2mmh7fc2bfy3qc-python3.13-kneed-0.9.0 \
  /nix/store/g1d02bmm4q8dnnqk5ja9hi3wjqlbfhh4-python3.14-kneed-0.9.0-dist \
  /nix/store/a8vxhdzg69gfrrahck0pc3f6h50ab27y-python3.13-kneed-0.9.0-dist \
  /nix/store/y8lx20k4pgxw9dw68gb93xz4v7mbxj98-python3.14-kneed-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.kneed
- python314Packages.kneed

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.kneed
- python313Packages.kneed

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.kneed
- python314Packages.kneed
