From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: 27.0.4.0 -> 29.0.1.1
Date: Tue, 20 Oct 2026 03:44:35 +0000
Message-ID: <575046.c6282836326@nixpkgs.nixlore.dev>
In-Reply-To: <575046@nixpkgs.nixlore.dev>
References: <575046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575046#issuecomment-6282836326
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575046`
Commit: [`f112dad0843e73614d5031069e01c60d05e7e9b0`](https://github.com/NixOS/nixpkgs/commit/f112dad0843e73614d5031069e01c60d05e7e9b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f112dad0843e73614d5031069e01c60d05e7e9b0..pull/575046/head))
Merge: [`955c04603e0c02a74315d8eba3a781a0b6c94682`](https://github.com/NixOS/nixpkgs/commit/955c04603e0c02a74315d8eba3a781a0b6c94682)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39364721275/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xn0ki0k5kvz2dwflfjpngskynia5p0x2-python3.13-rendercanvas-2.7.2 \
  /nix/store/2p0iazxc8bbmrixcnsbd00zy90filnqx-python3.14-wgpu-0.32.0-dist \
  /nix/store/1d03a4n8ym0pmb57hs93wdvnj83jpws1-python3.14-rendercanvas-2.7.2 \
  /nix/store/b3l1d38d3mhdyil9cwc7bz9am7h21ic2-python3.13-wgpu-0.32.0 \
  /nix/store/scbfycv7lnqplmg3ivs949r255zsgb1w-wgpu-native-29.0.1.1-dev \
  /nix/store/1y47vbxvc6sv9r15gz03w3pzxjwk3q5w-python3.13-wgpu-0.32.0-dist \
  /nix/store/cqkv9p5qhbpr5gk0hiwnwipm2m1f4n7f-wgpu-native-29.0.1.1 \
  /nix/store/5zrncv1ssssimgyhyw60ldzgzr3af00s-python3.14-wgpu-0.32.0 \
  /nix/store/4284s5ys54di1yl05b8j7dnfy9gya5y7-python3.13-rendercanvas-2.7.2-dist \
  /nix/store/1p6s3mvydzig8qms5hvsx7q1l8g312i0-python3.14-rendercanvas-2.7.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zmjm4j8cq0776gx99i511pgplcb3f4n2-python3.14-wgpu-0.32.0-dist \
  /nix/store/37yqrrhbcmbyh04ab3mlnpwa95vsccg1-wgpu-native-29.0.1.1-dev \
  /nix/store/jwkj6cdm79h6089ik5yxwy1gdz0lwlg3-python3.14-rendercanvas-2.7.2-dist \
  /nix/store/3ypp3ih5g0g1qz6nh9g6fpwcnhmvpaf5-wgpu-native-29.0.1.1 \
  /nix/store/ylzjqav1bkkrx9kwbadswss83p0plwib-python3.13-wgpu-0.32.0-dist \
  /nix/store/vnqml08rfz46vrmbbm3z3vrvmhg7xji5-python3.14-rendercanvas-2.7.2 \
  /nix/store/cj4vgn2gnx68lhpdwwfka7sdpw5q0wm1-python3.13-rendercanvas-2.7.2 \
  /nix/store/xndyfj94w9v365jqm4mykfx5p79p8qyf-python3.14-wgpu-0.32.0 \
  /nix/store/85wdhg7kz3mrv08bkrg2m9bk4mkhkz9w-python3.13-rendercanvas-2.7.2-dist \
  /nix/store/zyfknrzmx66kcj3j8ray6y70n51z658s-python3.13-wgpu-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rc79bx77lc1rd412hfi093mdi9bgvxyb-python3.14-rendercanvas-2.7.2-dist \
  /nix/store/y5pi5jq6yw4hcs3pvml4sbbiagasdcfh-wgpu-native-29.0.1.1-dev \
  /nix/store/kic4wz81i0rkcsjb9sfia0qj5fmwim41-python3.14-rendercanvas-2.7.2 \
  /nix/store/z0x2wvq02isqpi9x2pc1yqzp8rvjrj5a-python3.13-rendercanvas-2.7.2-dist \
  /nix/store/598vc311x44im1vraxdnmzs1hvrn08sr-python3.13-rendercanvas-2.7.2 \
  /nix/store/ds6wa11mibm693ldhc3d3fx1gqv2008z-wgpu-native-29.0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.wgpu
- python314Packages.wgpu
- wgpu-native
- python314Packages.rendercanvas
- python313Packages.rendercanvas

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.wgpu
- python314Packages.wgpu
- wgpu-native
- python314Packages.rendercanvas
- python313Packages.rendercanvas

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.wgpu
- python314Packages.wgpu

  :white_check_mark: 3 packages built:

- python313Packages.rendercanvas
- python314Packages.rendercanvas
- wgpu-native
