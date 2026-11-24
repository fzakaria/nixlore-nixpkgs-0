From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py2bit: 1.0.1 -> 1.0.2
Date: Tue, 24 Nov 2026 07:45:02 +0000
Message-ID: <591845.c7125330242@nixpkgs.nixlore.dev>
In-Reply-To: <591845@nixpkgs.nixlore.dev>
References: <591845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591845#issuecomment-7125330242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591845`
Commit: [`dbba80eae3cfb788a2230d3b67e26bce74dd6528`](https://github.com/NixOS/nixpkgs/commit/dbba80eae3cfb788a2230d3b67e26bce74dd6528) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbba80eae3cfb788a2230d3b67e26bce74dd6528..pull/591845/head))
Merge: [`417a8a6b6545d6e85350b104948b4717183162b6`](https://github.com/NixOS/nixpkgs/commit/417a8a6b6545d6e85350b104948b4717183162b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45348934574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/px8rwyb1f44wxrpc570zdyn0j6ym33ql-python3.13-py2bit-1.0.2-dist \
  /nix/store/ra4iq8v7vjy5finalrm136n37l95lsy4-python3.13-py2bit-1.0.2 \
  /nix/store/nsd8f33dmyk5gh4ldil2yi6fwism6rkh-python3.14-py2bit-1.0.2-dist \
  /nix/store/2m5hxi45n8mmwwkj15cyijq3z1bwrsnm-deeptools-3.5.6 \
  /nix/store/6mxsykk7sp9dm2dh77wilc436v7kdblh-deeptools-3.5.6-dist \
  /nix/store/x72slixbznbk457jsa6m2ypl651hyyvk-python3.14-py2bit-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cd72mm95w6fly9bl5h8yki0vd5xgsd3b-python3.13-py2bit-1.0.2-dist \
  /nix/store/jhvb19yfs8al2h3svwcf7gn4i928axf4-python3.14-py2bit-1.0.2 \
  /nix/store/8vxzfv1s3w5al9dxjgf53wz38gfnjfgy-python3.13-py2bit-1.0.2 \
  /nix/store/6wwmfw9nd7ayihnjc40n3dhm6rpsa3v7-deeptools-3.5.6 \
  /nix/store/2klg7cnwjv11555s81w11vmsaxfhj8n8-python3.14-py2bit-1.0.2-dist \
  /nix/store/bhv3nsgmy5klnadqqpx9s6frxna8zllv-deeptools-3.5.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz7x7kld413l08x8qcr14g48bs5wzby3-deeptools-3.5.6 \
  /nix/store/ldw8pa4i4wrpzdkyyqx6krkg1i738w4a-python3.13-py2bit-1.0.2 \
  /nix/store/s2c97ay538k6ldd2wyd72iym8b5a50rk-python3.14-py2bit-1.0.2 \
  /nix/store/f842ipf4dqdnbdk6z5bn6i7p9dbg9cpa-deeptools-3.5.6-dist \
  /nix/store/lv7yl45j9sk2xhprlhv851rg5zd8nk3n-python3.13-py2bit-1.0.2-dist \
  /nix/store/bjx1jp0djf03kxyzdd75yy3c842h39wa-python3.14-py2bit-1.0.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.py2bit
- python313Packages.py2bit
- deeptools

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.py2bit
- python313Packages.py2bit
- deeptools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- deeptools
- python313Packages.py2bit
- python314Packages.py2bit
