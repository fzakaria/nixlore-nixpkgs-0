From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake: 2.15.3 -> 2.15.4
Date: Fri, 27 Nov 2026 05:16:36 +0000
Message-ID: <593607.c7210498715@nixpkgs.nixlore.dev>
In-Reply-To: <593607@nixpkgs.nixlore.dev>
References: <593607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593607#issuecomment-7210498715
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593607`
Commit: [`c2f0fba321f0fc1d32a21e8d6790b038fa9f7194`](https://github.com/NixOS/nixpkgs/commit/c2f0fba321f0fc1d32a21e8d6790b038fa9f7194) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2f0fba321f0fc1d32a21e8d6790b038fa9f7194..pull/593607/head))
Merge: [`543a124f2ff7756e7eb4a68d126f936bfe42d7b3`](https://github.com/NixOS/nixpkgs/commit/543a124f2ff7756e7eb4a68d126f936bfe42d7b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45943936725/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qlpbasj599x1k7c0hv35ckz1l2jffwif-onionshare-cli-2.7.3 \
  /nix/store/i4b68m3g8lp22c2yyww53xwnihcjrhz1-onionshare-2.7.3 \
  /nix/store/3iyvbqr9hxqy48jzp9c0hksdbgfcmcbr-onionshare-2.7.3-dist \
  /nix/store/w24hl69phfqj3av8dpzvjlznyw2bvsh5-tractor-5.2.0-dist \
  /nix/store/b5v6ci1jfq1zw6wrhplmgzppmahx34zq-snowflake-2.15.4 \
  /nix/store/phn2ibkzwqaafn9i7kmy9jzrb2b7632b-carburetor-5.1.1 \
  /nix/store/s71yw6cq41j3wjlimdczpaqqayq9r43w-onionshare-cli-2.7.3-dist \
  /nix/store/h3p4cn5x58sc4f1xlbqfajsj3y1ys3r8-tractor-5.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83hfhhz9x0ixq220aq9crxw71h08k82b-onionshare-cli-2.7.3 \
  /nix/store/35qbvib8nwl599ssa1098v74rqg7b520-onionshare-2.7.3 \
  /nix/store/yrfdb9xbh8plc9bkq7395jz485kq8agb-onionshare-cli-2.7.3-dist \
  /nix/store/6blq0m5ldrv95bvbv2zsp4c4dpg1cf3a-snowflake-2.15.4 \
  /nix/store/p9nhdj7wm8w7kvjdf9gy1qa4ffqx20d9-tractor-5.2.0 \
  /nix/store/510w0k998ymbpknp4fbnvsgdg2a9vhkm-onionshare-2.7.3-dist \
  /nix/store/nhvvrxkq7da2cdjxvlfx4yzi88zymv3q-tractor-5.2.0-dist \
  /nix/store/qmsg2q3hqkgnkx3nyaz31in7bh1h5gfy-carburetor-5.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- onionshare
- snowflake
- onionshare-gui
- tractor
- carburetor

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- onionshare
- snowflake
- tractor
- carburetor
- onionshare-gui

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- onionshare
- snowflake
