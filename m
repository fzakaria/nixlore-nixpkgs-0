From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflection-cpp: 0.4.0 -> 0.5.0
Date: Thu, 22 Oct 2026 06:47:41 +0000
Message-ID: <569141.c6334610443@nixpkgs.nixlore.dev>
In-Reply-To: <569141@nixpkgs.nixlore.dev>
References: <569141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569141#issuecomment-6334610443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569141`
Commit: [`1ba4053e893fcf7a287e8a5d3dfbee503f0e9fea`](https://github.com/NixOS/nixpkgs/commit/1ba4053e893fcf7a287e8a5d3dfbee503f0e9fea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ba4053e893fcf7a287e8a5d3dfbee503f0e9fea..pull/569141/head))
Merge: [`6c448089183b7f046056e0e00ff48e6bc72706f1`](https://github.com/NixOS/nixpkgs/commit/6c448089183b7f046056e0e00ff48e6bc72706f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39623806608/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/30q4xagm93ymjn74d1lpa99q4zglp0m7-contour-0.7.0.8982-terminfo \
  /nix/store/sx33xdsvahhfmgb9zpc9n7vsgzpfnrpj-contour-0.7.0.8982 \
  /nix/store/a0wwjd5k4j1x56ygiy324ql2f1dz9rlq-reflection-cpp-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gc7lymyw197zsg4kwf9jf6a2y1ymf6r7-reflection-cpp-0.5.0 \
  /nix/store/02a5xdz8bivsa67x1p0a5gj5rd9mzs63-contour-0.7.0.8982-terminfo \
  /nix/store/j0j15jczqabjy8r4x8ql9n09sx0m7v1v-contour-0.7.0.8982
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43hrbf8rhd1lxs35y5ji44grvjyjxipn-contour-0.7.0.8982 \
  /nix/store/v0n7l32fw63751xz52c2lxypm3nd1128-contour-0.7.0.8982-terminfo \
  /nix/store/1ihfsv1z1xg7vkg3y408hn9gx6w7in29-reflection-cpp-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- reflection-cpp
- contour

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- reflection-cpp
- contour

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- contour
- reflection-cpp
