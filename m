From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosql: 15.0 -> 16.0
Date: Fri, 13 Nov 2026 07:48:13 +0000
Message-ID: <587392.c6847259446@nixpkgs.nixlore.dev>
In-Reply-To: <587392@nixpkgs.nixlore.dev>
References: <587392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587392#issuecomment-6847259446
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587392`
Commit: [`e47ddeb3da8f43e688141ffa42c0204dd47a3e04`](https://github.com/NixOS/nixpkgs/commit/e47ddeb3da8f43e688141ffa42c0204dd47a3e04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e47ddeb3da8f43e688141ffa42c0204dd47a3e04..pull/587392/head))
Merge: [`048463754503cd1e3b387e77d3c2e31aa7727be9`](https://github.com/NixOS/nixpkgs/commit/048463754503cd1e3b387e77d3c2e31aa7727be9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43387869513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xmx1daql7hvc7p2in5z954jyjmr8rv8z-python3.14-aiosql-16.0-doc \
  /nix/store/zf3ns0m4hpjm31an5mdzg4s51s2wnbj5-python3.13-aiosql-16.0-dist \
  /nix/store/i17z78k6pgyfgf97q8q5a2whrgwrb1b4-python3.13-aiosql-16.0 \
  /nix/store/43f3avan5pmhfbxmm3cy4qcvd5q8zw13-oterm-0.26.0 \
  /nix/store/qc0fbw6c314j15sj8x3llg99bvlsvry3-python3.13-aiosql-16.0-doc \
  /nix/store/mx4kq9v6b9fp89qim0x6xas3gdcgmzh8-python3.14-aiosql-16.0 \
  /nix/store/v8km9qhj80l66p9gd1xqz7a6d797xwjf-oterm-0.26.0-dist \
  /nix/store/vn58ip1dp8dgcyvcbm70xgn1nkymsiyr-python3.14-aiosql-16.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgqail33m62axya6a8d89vb42v78x951-python3.14-aiosql-16.0 \
  /nix/store/cl39b629cm60s1jfzrz8skyaha4h2p70-python3.13-aiosql-16.0-doc \
  /nix/store/kz05ygx9kakbj4mlmd7p1hnq0x76blad-oterm-0.26.0-dist \
  /nix/store/g9y4s12m4jwr2r1n33hbvsvjd9056pli-python3.14-aiosql-16.0-dist \
  /nix/store/7x0jhr1s69c3png8k9dm62aqrv41akvs-python3.13-aiosql-16.0 \
  /nix/store/9rc5bh9shh65r2ym51i6qqhd4w0rgxrz-oterm-0.26.0 \
  /nix/store/yjf4xq70kcp7q5y6ahlcxp0hdfzpyrji-python3.14-aiosql-16.0-doc \
  /nix/store/mgrbjfcbchsdnfcpml0l2qcsv6a1wvf9-python3.13-aiosql-16.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0q3ab03ayhc6vxy61rsh2nn3yzihkgaq-oterm-0.26.0-dist \
  /nix/store/x0p93g2nwn4jlqrp31m24wxqc7h1vm2h-python3.14-aiosql-16.0-doc \
  /nix/store/8a7a5fnlffngr6xh1r6v2jhfr9cd601s-oterm-0.26.0 \
  /nix/store/vc3llgz6mzhp2nwb1lazddj7a2425hbk-python3.13-aiosql-16.0-doc \
  /nix/store/4n12ng3bdi5hc5aimlh9z266d0w1zwva-python3.13-aiosql-16.0-dist \
  /nix/store/nz86s5wgx1wypqcva1x2p8wfh0grk7rx-python3.13-aiosql-16.0 \
  /nix/store/hhxwpzmwap48b4kyfsy3kpknf8b2hay0-python3.14-aiosql-16.0-dist \
  /nix/store/qswd9fh9xl2yg51fha6wfsib9qmdl07y-python3.14-aiosql-16.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aiosql
- python313Packages.aiosql
- oterm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.aiosql
- python314Packages.aiosql
- oterm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- oterm
- python313Packages.aiosql
- python314Packages.aiosql
