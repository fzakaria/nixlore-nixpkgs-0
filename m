From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spyder-kernels: 3.1.5 -> 3.2.0a3
Date: Fri, 30 Oct 2026 15:46:46 +0000
Message-ID: <575324.c6526940818@nixpkgs.nixlore.dev>
In-Reply-To: <575324@nixpkgs.nixlore.dev>
References: <575324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575324#issuecomment-6526940818
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575324`
Commit: [`ff815c3caece99cbbc12890c156b432302008aff`](https://github.com/NixOS/nixpkgs/commit/ff815c3caece99cbbc12890c156b432302008aff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff815c3caece99cbbc12890c156b432302008aff..pull/575324/head))
Merge: [`28b2207607353e43c7384eb46758a7cbcdd6f5b1`](https://github.com/NixOS/nixpkgs/commit/28b2207607353e43c7384eb46758a7cbcdd6f5b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41072657335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrhygprrghfxy4d8dns11srmp733yygj-python3.14-spyder-kernels-3.2.0a2-dist \
  /nix/store/28iazsi5lr3wf1yjsr388zm3ypwb3wvr-python3.13-spyder-kernels-3.2.0a2-dist \
  /nix/store/wkj6srswfhs3kd54xwifkfm2a0xbz6ch-python3.14-spyder-kernels-3.2.0a2 \
  /nix/store/ar2pn2mdvr1rv4rzrpc0kqyc3i0r3182-python3.13-spyder-kernels-3.2.0a2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ska5j2vq56vkx6x09x3niyxc8nahjc91-python3.13-spyder-kernels-3.2.0a2 \
  /nix/store/shjp8gg6c2dfbwsk1q3cymzzrbn3wq9l-python3.14-spyder-kernels-3.2.0a2 \
  /nix/store/66qpwgwbnyihxkjyvsvdkppx5s079xrm-python3.14-spyder-kernels-3.2.0a2-dist \
  /nix/store/5gvws7wvrvsv9qjb679vdcl9xjpyj7x9-python3.13-spyder-kernels-3.2.0a2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j2y6206pbkc6x47dd42pk424kgx1cx5-python3.13-spyder-kernels-3.2.0a2-dist \
  /nix/store/2c4845x89hicbji83iy9j7f5ynbxicm3-python3.14-spyder-kernels-3.2.0a2 \
  /nix/store/gwi8jwhs7yzcaghv2lf5hbvws2z2452c-python3.13-spyder-kernels-3.2.0a2 \
  /nix/store/4rc8cyn2sk1y552ar7cilr7n7a7r9pil-python3.14-spyder-kernels-3.2.0a2-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.spyder
- python314Packages.spyder
- spyder

  :white_check_mark: 2 packages built:

- python313Packages.spyder-kernels
- python314Packages.spyder-kernels

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.spyder
- python314Packages.spyder
- spyder

  :white_check_mark: 2 packages built:

- python313Packages.spyder-kernels
- python314Packages.spyder-kernels

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.spyder-kernels
- python314Packages.spyder-kernels
