From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Sat, 31 Oct 2026 20:19:37 +0000
Message-ID: <576986.c6548641781@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6548641781
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576986`
Commit: [`3e90d120a9cf6816f724f66c298575daa92d2d0b`](https://github.com/NixOS/nixpkgs/commit/3e90d120a9cf6816f724f66c298575daa92d2d0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e90d120a9cf6816f724f66c298575daa92d2d0b..pull/576986/head))
Merge: [`da28881e2597b4509ab0074e3118dce4f3a41c6a`](https://github.com/NixOS/nixpkgs/commit/da28881e2597b4509ab0074e3118dce4f3a41c6a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41237797837/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hb0jn2lyhaj60khz1p4da6pgwyavrkfx-xray-26.10.31 \
  /nix/store/323jrnaaw74bj72ky306glsqlzdjn3al-xray-rules-dat-20261028222509 \
  /nix/store/6n5jljgwhmnpl2cinxflbziaskrffklg-z-library-desktop-3.2.1 \
  /nix/store/4b4jx4v87gf01xk0yh32xik6kxh8qw0i-amnezia-vpn-5.0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1c984sybka3lwlrkq7r2q0lmpgfcw0vn-z-library-desktop-3.2.1 \
  /nix/store/m4k5dcwcjc8c94bkkgx0z4wnp7scrf0z-amnezia-vpn-5.0.3.0 \
  /nix/store/10f46lc0dgvny6da0csgzdwfj7qbqmgs-xray-rules-dat-20261028222509 \
  /nix/store/k5agmqiswf015vk3yfl9ys14psn12v3y-xray-26.10.31
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/12643jn5g5pn7w71fpkic8xsik8dha5n-xray-rules-dat-20261028222509 \
  /nix/store/13dg3h90rj6z885ak8399r2m5m0xbyyx-xray-26.10.31
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- xray-rules-dat
- xray
- amnezia-vpn
- z-library-desktop

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- xray-rules-dat
- xray
- amnezia-vpn
- z-library-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- xray
- xray-rules-dat
