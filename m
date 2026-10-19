From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.teslajsonpy: 3.13.2 -> 3.14.1
Date: Mon, 19 Oct 2026 09:35:39 +0000
Message-ID: <575845.c6264177551@nixpkgs.nixlore.dev>
In-Reply-To: <575845@nixpkgs.nixlore.dev>
References: <575845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575845#issuecomment-6264177551
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575845`
Commit: [`098397ea7131de3eab1fe1645dd5691d4a8286c5`](https://github.com/NixOS/nixpkgs/commit/098397ea7131de3eab1fe1645dd5691d4a8286c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/098397ea7131de3eab1fe1645dd5691d4a8286c5..pull/575845/head))
Merge: [`3dbc3fb70161bae6077387b3e571206234a89aca`](https://github.com/NixOS/nixpkgs/commit/3dbc3fb70161bae6077387b3e571206234a89aca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39230863822/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4f2hr278vrbqsppdm12b0id273203lf-python3.14-teslajsonpy-3.14.1 \
  /nix/store/li0fp758c2gaby0fffayjdjkh6nd5x58-python3.14-teslajsonpy-3.14.1-dist \
  /nix/store/26j00i96lrmsr7jm9rzpyrrz7p8s3jaq-python3.13-teslajsonpy-3.14.1 \
  /nix/store/f7pi0div29ncjg76zz7cid76g41d424s-python3.13-teslajsonpy-3.14.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bd71xs46vzgbn19n6xbly641pa3l6554-python3.13-teslajsonpy-3.14.1 \
  /nix/store/63d0v4lc3841jb3d5lmvjv2nmn3mpww7-python3.14-teslajsonpy-3.14.1-dist \
  /nix/store/mprjmlkf1aw5jqsx89f1bb33kihx50j0-python3.14-teslajsonpy-3.14.1 \
  /nix/store/d73qpsx6449sh8xsn9jd51mgaf4mv3l7-python3.13-teslajsonpy-3.14.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k40xn355xm3ywgyhd2318f0qfsf1mjpk-python3.14-teslajsonpy-3.14.1-dist \
  /nix/store/wklps33yyh1vprmvxv86k5zm0b9d61wv-python3.14-teslajsonpy-3.14.1 \
  /nix/store/099yp84hn9njvh4s0w1kmvkpswmaj4a2-python3.13-teslajsonpy-3.14.1-dist \
  /nix/store/qpgbv5kmm3s97hr84yamsj9ysc3gx9sj-python3.13-teslajsonpy-3.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.teslajsonpy
- python314Packages.teslajsonpy

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.teslajsonpy
- python314Packages.teslajsonpy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.teslajsonpy
- python314Packages.teslajsonpy
