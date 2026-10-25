From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ihm: 2.10 -> 2.13
Date: Sun, 25 Oct 2026 13:24:55 +0000
Message-ID: <529766.c6398207525@nixpkgs.nixlore.dev>
In-Reply-To: <529766@nixpkgs.nixlore.dev>
References: <529766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529766#issuecomment-6398207525
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 529766`
Commit: [`c8932daf3735d1a6d0429d4379f38429005729b7`](https://github.com/NixOS/nixpkgs/commit/c8932daf3735d1a6d0429d4379f38429005729b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8932daf3735d1a6d0429d4379f38429005729b7..pull/529766/head))
Merge: [`28508adc936eff284bb918272cc1a78a0d60aba1`](https://github.com/NixOS/nixpkgs/commit/28508adc936eff284bb918272cc1a78a0d60aba1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40197134078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xb7xvrp4k1w3rkp0zqg730p65s88sgkc-python3.13-ihm-2.12 \
  /nix/store/idv5cl406y8dbbvgrl6s51hv7l158n8k-python3.14-ihm-2.12 \
  /nix/store/vih07n94y635rj29qgv0wmf9was7r500-python3.14-ihm-2.12-dist \
  /nix/store/yhy9lyyp8zgf911l9jirndkcjg41p3zq-python3.13-ihm-2.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cizcf6dq0kzwjb5pzgpaa6mai39bdar-python3.14-ihm-2.12 \
  /nix/store/w3i51k6p7l7xa1jmgyl8k5d0ahyl3fcg-python3.14-ihm-2.12-dist \
  /nix/store/iwmwqcx8bapa1b0adld11ihvm1ppzdr1-python3.13-ihm-2.12 \
  /nix/store/fi622gz1i0rhmyqx1x4vssf9mxpr2qhz-python3.13-ihm-2.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7s5zd2x35d95svfgjbp58gmr9ql06za-python3.14-ihm-2.12-dist \
  /nix/store/9y7p2mhsv8dym7lgcvrprcaykp8qk1vq-python3.13-ihm-2.12 \
  /nix/store/pvv6dqkz8rfcydy16l6wg452kdqw48aj-python3.14-ihm-2.12 \
  /nix/store/bw7v9rpd0fv3qxvvra7vb1s6pcx2zyxg-python3.13-ihm-2.12-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.modelcif
- python313Packages.modelcif

  :white_check_mark: 2 packages built:

- python313Packages.ihm
- python314Packages.ihm

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.modelcif
- python314Packages.modelcif

  :white_check_mark: 2 packages built:

- python313Packages.ihm
- python314Packages.ihm

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.modelcif
- python314Packages.modelcif

  :white_check_mark: 2 packages built:

- python313Packages.ihm
- python314Packages.ihm
