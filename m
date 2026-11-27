From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lastversion: 3.6.19 -> 3.6.20
Date: Fri, 27 Nov 2026 05:55:49 +0000
Message-ID: <593382.c7211067201@nixpkgs.nixlore.dev>
In-Reply-To: <593382@nixpkgs.nixlore.dev>
References: <593382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593382#issuecomment-7211067201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593382`
Commit: [`b464c0f80207c67d3469704ef048ed9f6639937e`](https://github.com/NixOS/nixpkgs/commit/b464c0f80207c67d3469704ef048ed9f6639937e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b464c0f80207c67d3469704ef048ed9f6639937e..pull/593382/head))
Merge: [`b962171e735686da7e5fe86a52cbf77e1740fb39`](https://github.com/NixOS/nixpkgs/commit/b962171e735686da7e5fe86a52cbf77e1740fb39)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45948265845/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gh0cjjzskpvx79iv4rkp4xaz53qz993-python3.13-lastversion-3.6.20-dist \
  /nix/store/ya9fa4sz0ly7c94p24n4m4cs6bbmkqvd-python3.14-lastversion-3.6.20 \
  /nix/store/2cd60rdszrgh1z413n4xi13v6malc8l2-python3.13-lastversion-3.6.20 \
  /nix/store/8099dmqsl6bgxsw0b986a8fiaqjiv4ly-python3.14-lastversion-3.6.20 \
  /nix/store/ysqbzs95cp27mamjvz1r5z4qq152101i-python3.14-lastversion-3.6.20-dist \
  /nix/store/ijmmvnh746v2mj7r043ljrlv8l42n0sx-python3.14-lastversion-3.6.20-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbpxxpfxamzzmzknnlgxmh7h3n9f3nb4-python3.14-lastversion-3.6.20 \
  /nix/store/amh2z4warbc4nyy23j1h0858lbviy2pl-python3.13-lastversion-3.6.20 \
  /nix/store/gr24gypfzh0pcvabmn215qrdb291v35k-python3.14-lastversion-3.6.20-dist \
  /nix/store/jrmkcfpm2zah7f7dm89lbi5vxsvizgrz-python3.13-lastversion-3.6.20-dist \
  /nix/store/h95rj4n2f5if30xkg3g87gjw1jz1zgm0-python3.14-lastversion-3.6.20 \
  /nix/store/xcwwkdg97dwrjz6vgp3nqrg9gi7b3km5-python3.14-lastversion-3.6.20-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zprb4p45daddlvx0jnzxv4nc467wwli3-python3.14-lastversion-3.6.20-dist \
  /nix/store/g4pxd6riksbby53k4i7lb154n8lk9jxb-python3.14-lastversion-3.6.20 \
  /nix/store/kskkqclngwflkvjscw5jv90p0k8cbqv8-python3.13-lastversion-3.6.20 \
  /nix/store/bykpy984bmz1yg1961f55bqk6isa15m5-python3.14-lastversion-3.6.20 \
  /nix/store/94wcrc3adm6ky8nx5lh1ppny7aqh26ly-python3.13-lastversion-3.6.20-dist \
  /nix/store/ym487mkn8s4ln2i0yrk958skipdccj25-python3.14-lastversion-3.6.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.lastversion
- lastversion
- python314Packages.lastversion

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.lastversion
- python314Packages.lastversion
- lastversion

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- lastversion
- python313Packages.lastversion
- python314Packages.lastversion
