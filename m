From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.11.1 -> 2.11.2
Date: Fri, 06 Mar 2026 10:10:08 +0000
Message-ID: <497116.c4010813826@nixpkgs.nixlore.dev>
In-Reply-To: <497116@nixpkgs.nixlore.dev>
References: <497116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497116#issuecomment-4010813826
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497116`
Commit: [`744dc29ff0333fecedccc0a9c6b7b9e083351539`](https://github.com/NixOS/nixpkgs/commit/744dc29ff0333fecedccc0a9c6b7b9e083351539) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/744dc29ff0333fecedccc0a9c6b7b9e083351539..pull/497116/head))
Merge: [`5a05838668d8dfe337111f93dcb532680f77a604`](https://github.com/NixOS/nixpkgs/commit/5a05838668d8dfe337111f93dcb532680f77a604)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22758235552

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497116-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/y0mn0k5qp19f6fsd3z8mynqnbpvp7szy-caddy-2.11.2 \
  /nix/store/0zjagr6aq6nsz0g1ah0aij92yc7ny434-styx-0.7.5 \
  /nix/store/8c38xxsyiysy3k2anm15y47d438r0im0-styx-0.7.5-lib \
  /nix/store/64bhbgnn3jbx0fl9rx32dnb45a5hkb2y-styx-0.7.5-themes
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497116-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1fyw5al5zjsaza0gqxbayv9fc1ic7bhq-caddy-2.11.2 \
  /nix/store/y90x2hsjvrcmk789m71n3pi3jw8nw514-styx-0.7.5 \
  /nix/store/qn4275b0gjwis545aib0z48l7dc3knkf-styx-0.7.5-lib \
  /nix/store/ljgsfwgxr35nn64vwdjm1q7bmlk51zbp-styx-0.7.5-themes
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497116-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3amhh1iqlcvgd29xifx4d66p2xljj2r4-caddy-2.11.2 \
  /nix/store/p97jd5py3gk76c25f8qhj161cshml6n4-styx-0.7.5 \
  /nix/store/x53v6l3qdcs7ahbk2skk12izzjdwdl14-styx-0.7.5-lib \
  /nix/store/msxc4cg1k54chjcs7qyzrzrqnkap8j4v-styx-0.7.5-themes
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497116-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b19fvxzlzpza0z24c20fv1vbhihw63gg-caddy-2.11.2 \
  /nix/store/jg46zsbmf8sv6vjsbal9jskrswclf203-styx-0.7.5 \
  /nix/store/y6dhcvplimsf9lbz5j37c5lzdk6m2qy0-styx-0.7.5-lib \
  /nix/store/zv058xii4vdh1r3hfasap6764xxbygkz-styx-0.7.5-themes
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes
