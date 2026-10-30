From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysatochip: 0.18.7 -> 0.18.10
Date: Fri, 30 Oct 2026 15:44:07 +0000
Message-ID: <574800.c6526883326@nixpkgs.nixlore.dev>
In-Reply-To: <574800@nixpkgs.nixlore.dev>
References: <574800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574800#issuecomment-6526883326
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574800`
Commit: [`e1a8c65defac0a3e1078c3646e372869abf054e9`](https://github.com/NixOS/nixpkgs/commit/e1a8c65defac0a3e1078c3646e372869abf054e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1a8c65defac0a3e1078c3646e372869abf054e9..pull/574800/head))
Merge: [`3c3be51556552c91a320dd16eb38b615d4806ff2`](https://github.com/NixOS/nixpkgs/commit/3c3be51556552c91a320dd16eb38b615d4806ff2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41080960862/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lq593v79sirg81ppipqci2wf6yvaav7-python3.13-pysatochip-0.18.7-dist \
  /nix/store/pcp42803sp0mf93kb4r6i1w8mxw4asyc-electron-cash-4.4.6 \
  /nix/store/b2dib59l9wrxccaq6npmc1ffsn3bzvvv-python3.14-pysatochip-0.18.7-dist \
  /nix/store/6czk3d5pj0hip8aha8fpww049yyfnbkb-python3.14-pysatochip-0.18.7 \
  /nix/store/nsjh8libfyvwf4l3lcsdmcqhln02aq6g-python3.13-pysatochip-0.18.7 \
  /nix/store/6ksqxzn1mk8794z7f48a14wzyg311ggl-electron-cash-4.4.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5kda7ybamxw93jyvlzzw5z9ly4w7qj1f-python3.13-pysatochip-0.18.7-dist \
  /nix/store/wj56iyqsxk2xv3swkkwkgay9gwm53cvj-electron-cash-4.4.6 \
  /nix/store/34pvsrqbf9rq7v1y9dmfwiy1kpdy2p23-python3.14-pysatochip-0.18.7 \
  /nix/store/cwc67xyh1cfs8q51cb2nhavn4rvp46zh-python3.14-pysatochip-0.18.7-dist \
  /nix/store/xnq3gxq9hmdwnwjmzgwlnr0kzvlflvb9-electron-cash-4.4.6-dist \
  /nix/store/95j45z1p52ph68jvwn7f48m68hc6xxn7-python3.13-pysatochip-0.18.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xfhpwknflh81dpc5sb8w9p7r4ks06h02-python3.13-pysatochip-0.18.7-dist \
  /nix/store/5b5mq468w2js3a8a65yjyi8mrrayq9xl-python3.14-pysatochip-0.18.7 \
  /nix/store/qf5wpn3vvaaxljd71nfyfqkl6pd68db9-python3.13-pysatochip-0.18.7 \
  /nix/store/rqm7f8k7hlg142js9iwvi3gvb93r8z10-python3.14-pysatochip-0.18.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pysatochip
- python313Packages.pysatochip
- electron-cash

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pysatochip
- python313Packages.pysatochip
- electron-cash

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- electron-cash

  :white_check_mark: 2 packages built:

- python313Packages.pysatochip
- python314Packages.pysatochip
