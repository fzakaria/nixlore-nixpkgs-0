From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.envisage: 7.0.4-unstable-2026-07-07 -> 7.0.4
Date: Fri, 30 Oct 2026 21:32:06 +0000
Message-ID: <548267.c6533896932@nixpkgs.nixlore.dev>
In-Reply-To: <548267@nixpkgs.nixlore.dev>
References: <548267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548267#issuecomment-6533896932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 548267`
Commit: [`c89e8075dde6c8c4b694a4924e0685e36fcc39a4`](https://github.com/NixOS/nixpkgs/commit/c89e8075dde6c8c4b694a4924e0685e36fcc39a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c89e8075dde6c8c4b694a4924e0685e36fcc39a4..pull/548267/head))
Merge: [`fb64b6c61339e2080fb0f22a25abfb7bc3d4833c`](https://github.com/NixOS/nixpkgs/commit/fb64b6c61339e2080fb0f22a25abfb7bc3d4833c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41131089970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/24r4kkvjam1q5jwn09yjvkhdjjd58zsq-python3.13-envisage-7.0.4-dist \
  /nix/store/lxslvvgn7r4wmh2c6zs8x2jl9ahh456r-python3.13-envisage-7.0.4 \
  /nix/store/bgi4dlnmf6p9gzsigvy74s4gzlm2l5r2-python3.14-mayavi-4.9.0 \
  /nix/store/2rb56fl65fhsvw09gn9mc7w793xpha4k-python3.13-mayavi-4.9.0-dist \
  /nix/store/5ma1ckz9y3a1a6riyag8qfb497ghj5la-python3.14-mayavi-4.9.0-dist \
  /nix/store/bwxlmkxf8wmmnpijks8bfyf4vgk5081p-python3.14-envisage-7.0.4-dist \
  /nix/store/r3sajrzpdjsa90mffk5yiw5b6fprz2pk-python3.13-mayavi-4.9.0 \
  /nix/store/7an9g0670g9sark1ylw52a81xpdr8a5r-python3.14-envisage-7.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwzz1gg3kh4c3964arr15i3yy3bfcj2c-python3.14-mayavi-4.9.0-dist \
  /nix/store/6qlwhlfwwdn5ijxp6g5kqi8q3gsy8jkq-python3.13-mayavi-4.9.0-dist \
  /nix/store/qvjwnh3pz08l2m4sc6zmbm1i2fxcxzn6-python3.13-envisage-7.0.4 \
  /nix/store/vk0yxwimwpqkfzx5bfai3p2w5c5f29zb-python3.13-envisage-7.0.4-dist \
  /nix/store/rs661g6r993ixkq1mx61a6azx7c2b9s1-python3.13-mayavi-4.9.0 \
  /nix/store/pp061b4iiw9nz8m5bdcb1ybx5l5ymizg-python3.14-mayavi-4.9.0 \
  /nix/store/7zjjig3rjd7w0b72k0s0725lq7dsfx1x-python3.14-envisage-7.0.4 \
  /nix/store/zz9qxzh0yq3549pmj9mfxn8pbkws1zfw-python3.14-envisage-7.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/17z0ks4pyijirkc11a0mxg99adv788qb-python3.14-envisage-7.0.4-dist \
  /nix/store/zm0x0zbv7vlfm1im63cxjhai3l7kxylc-python3.14-envisage-7.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.envisage
- python314Packages.envisage
- python313Packages.mayavi
- python314Packages.mayavi

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.envisage
- python314Packages.envisage
- python313Packages.mayavi
- python314Packages.mayavi

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.envisage
- python313Packages.mayavi
- python314Packages.mayavi

  :white_check_mark: 1 package built:

- python314Packages.envisage
