From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.tencentcloud-sdk-python: 3.1.46 -> 3.1.47
Date: Wed, 11 Feb 2026 22:20:53 +0000
Message-ID: <489444.c3887547025@nixpkgs.nixlore.dev>
In-Reply-To: <489444@nixpkgs.nixlore.dev>
References: <489444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489444#issuecomment-3887547025
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489444`
Commit: [`2d30917d9e5d90f4564954da9e455aad0d713f3c`](https://github.com/NixOS/nixpkgs/commit/2d30917d9e5d90f4564954da9e455aad0d713f3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d30917d9e5d90f4564954da9e455aad0d713f3c..pull/489444/head))
Merge: [`f5c160cd41c0fe65f83cadb040e29bfd4e61181d`](https://github.com/NixOS/nixpkgs/commit/f5c160cd41c0fe65f83cadb040e29bfd4e61181d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21923980572

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489444-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2qlxjr2lvry11pqs5k8x62yspyhh5111-python3.13-tencentcloud-sdk-python-3.1.47 \
  /nix/store/cfgfi05fjrjj4rp35fjsl89cf6f75z6b-python3.13-tencentcloud-sdk-python-3.1.47-dist \
  /nix/store/7xkx45kgh50x3y6mzfidv2r4sq2n3bm6-python3.14-tencentcloud-sdk-python-3.1.47 \
  /nix/store/rmyg149r45wcgq4ndrbfr48mbj5yzj3r-python3.14-tencentcloud-sdk-python-3.1.47-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489444-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6a4d1vx99dq97nwlcadmp0h6wqhln3r2-python3.13-tencentcloud-sdk-python-3.1.47 \
  /nix/store/rs7ysr1msxjzhfqyg22bpq60vai26d29-python3.13-tencentcloud-sdk-python-3.1.47-dist \
  /nix/store/z2hld6xk807fjdp6kxwjlbjqjmifld15-python3.14-tencentcloud-sdk-python-3.1.47 \
  /nix/store/qwi3hv6ylq9axi75rwlb2pdaj54y96i5-python3.14-tencentcloud-sdk-python-3.1.47-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489444-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/92g6dclq67z25gf86mnz84pg67gj3hpb-python3.13-tencentcloud-sdk-python-3.1.47 \
  /nix/store/l196gb6jmpn6jhlad9cgxmfkgbrqjjbr-python3.13-tencentcloud-sdk-python-3.1.47-dist \
  /nix/store/3ngphgz1sgi1p880mcv9yffkj8gbjdcr-python3.14-tencentcloud-sdk-python-3.1.47 \
  /nix/store/4kxj62qc42rrwdj8a8gy0jiff1d2sf1g-python3.14-tencentcloud-sdk-python-3.1.47-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489444-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0y64vzk8dn39m2cnjmff5abmk45kxh6h-python3.13-tencentcloud-sdk-python-3.1.47 \
  /nix/store/8fspcnvdkbx6xyfc2yqhi6xrci05qhfs-python3.13-tencentcloud-sdk-python-3.1.47-dist \
  /nix/store/xajqixswfsfcwsfqdw6spnkhkxap3lvs-python3.14-tencentcloud-sdk-python-3.1.47 \
  /nix/store/miq6961xfkvfzbqmqd62414rcbwspfgc-python3.14-tencentcloud-sdk-python-3.1.47-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.tencentcloud-sdk-python
- python313Packages.tencentcloud-sdk-python.dist
- python314Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.tencentcloud-sdk-python
- python313Packages.tencentcloud-sdk-python.dist
- python314Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tencentcloud-sdk-python
- python313Packages.tencentcloud-sdk-python.dist
- python314Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tencentcloud-sdk-python
- python313Packages.tencentcloud-sdk-python.dist
- python314Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python.dist
