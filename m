From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbdev: 3.3.28 -> 3.3.31
Date: Thu, 26 Nov 2026 02:25:50 +0000
Message-ID: <593106.c7180796574@nixpkgs.nixlore.dev>
In-Reply-To: <593106@nixpkgs.nixlore.dev>
References: <593106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593106#issuecomment-7180796574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593106`
Commit: [`dd1a667afbd9fc8cd8082cfce8189d87cf33899c`](https://github.com/NixOS/nixpkgs/commit/dd1a667afbd9fc8cd8082cfce8189d87cf33899c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd1a667afbd9fc8cd8082cfce8189d87cf33899c..pull/593106/head))
Merge: [`cff09fd55b078da3b41eb9147682d401afdb1b4e`](https://github.com/NixOS/nixpkgs/commit/cff09fd55b078da3b41eb9147682d401afdb1b4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45741558915/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmq2nvk69lwlp08s4j7jsxar86h82m0p-python3.13-nbdev-3.3.31 \
  /nix/store/7r3py1mbsiqiigvhx1rbnp9yls36k9s5-python3.14-nbdev-3.3.31 \
  /nix/store/ynbyrw1wgvzn38qswvjyks8w89gla3w2-python3.14-nbdev-3.3.31-dist \
  /nix/store/zs9xwg1dhg57ykv00x6sp7ysiwnykd8z-python3.13-nbdev-3.3.31-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pi77na32wd94wm79kc2p3m8jw407qra5-python3.13-nbdev-3.3.31-dist \
  /nix/store/a1i2pnwimxnxi8dbbyvv1h3k9w5c3f8p-python3.13-nbdev-3.3.31 \
  /nix/store/fvnvyynlmx5959z5206pmjwdrgi65ib6-python3.14-nbdev-3.3.31 \
  /nix/store/qf2ki8933sp9rdwiziw7b8rl362zvvsb-python3.14-nbdev-3.3.31-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifb567mdsg830gvmm9zs9gy96r21gg2p-python3.14-nbdev-3.3.31-dist \
  /nix/store/nkfx4y0mx800a6l6mj179gmrvb39p84w-python3.14-nbdev-3.3.31 \
  /nix/store/ia290myd15gd8fwb06lj23cgw31d79gx-python3.13-nbdev-3.3.31-dist \
  /nix/store/pcq0zh44fqbjcgbszcv1yky0mw7s7aj4-python3.13-nbdev-3.3.31
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nbdev
- python314Packages.nbdev

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nbdev
- python314Packages.nbdev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.nbdev
- python314Packages.nbdev
