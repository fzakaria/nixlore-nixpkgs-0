From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-pairs: 1.5.2 -> 1.5.6
Date: Fri, 30 Oct 2026 21:04:41 +0000
Message-ID: <552089.c6533429712@nixpkgs.nixlore.dev>
In-Reply-To: <552089@nixpkgs.nixlore.dev>
References: <552089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552089#issuecomment-6533429712
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 552089`
Commit: [`23ba4e5174c450fdb438f83efdb4637f78df81d2`](https://github.com/NixOS/nixpkgs/commit/23ba4e5174c450fdb438f83efdb4637f78df81d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23ba4e5174c450fdb438f83efdb4637f78df81d2..pull/552089/head))
Merge: [`f6c26b108c20d8eeec86303335a4e0b22c5d1107`](https://github.com/NixOS/nixpkgs/commit/f6c26b108c20d8eeec86303335a4e0b22c5d1107)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41127341111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3n8xi7sijas8fp58kz54a44hfmd3w7q-vimplugin-coc-pairs-1.5.6 \
  /nix/store/dbp7l2lx1wm415h3d1hc5h564v0w2h03-coc-pairs-1.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4lisw42aaqhrm5lpbxww67mm5sgrg6n-coc-pairs-1.5.6 \
  /nix/store/9r3qh6h6x2g75mqvsj10ld4n823nbjns-vimplugin-coc-pairs-1.5.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ai7zfzcjq4r8mzrsbcc5blfavhxdasr-coc-pairs-1.5.6 \
  /nix/store/8vqi9pjsbh2a02a6wzing9pi6pg0k9s4-vimplugin-coc-pairs-1.5.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-pairs
- vimPlugins.coc-pairs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-pairs
- vimPlugins.coc-pairs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-pairs
- vimPlugins.coc-pairs
