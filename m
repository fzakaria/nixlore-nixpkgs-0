From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 4.4.1 -> 4.4.104
Date: Fri, 06 Nov 2026 04:11:06 +0000
Message-ID: <582698.c6676652001@nixpkgs.nixlore.dev>
In-Reply-To: <582698@nixpkgs.nixlore.dev>
References: <582698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582698#issuecomment-6676652001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582698`
Commit: [`fdc287a4caa06d1e94027d15ce01d0388fd0a718`](https://github.com/NixOS/nixpkgs/commit/fdc287a4caa06d1e94027d15ce01d0388fd0a718) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdc287a4caa06d1e94027d15ce01d0388fd0a718..pull/582698/head))
Merge: [`3ec25bf823a7408a84733842d41ad43345d98f69`](https://github.com/NixOS/nixpkgs/commit/3ec25bf823a7408a84733842d41ad43345d98f69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42159399395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1fjgv48w0kmm67gn85n16vnbzw4i783-opendht-4.4.104-man \
  /nix/store/0l0i7gkvk73p83qxb6yy89is7awkgaqh-jami-20260917.0 \
  /nix/store/2xq480l56nxah7wnz84fwcp53hwi25ly-opendht-4.4.104 \
  /nix/store/mzdmhlg2lm4i4ny37wbfx2861cp3xcry-opendht-4.4.104-dev \
  /nix/store/d8d7ag28hmka2il4w5nzj9g4b824r4qz-opendht-4.4.104-lib \
  /nix/store/a11kqi7iv08nccnwvwvzias16pfggail-mvoice-0-unstable-2025-09-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sih5yy62xm8vr30rk77mbdgrj4xj0qrf-opendht-4.4.104-man \
  /nix/store/gklkg4493sss8z6km8k3vkh0vwh164kk-opendht-4.4.104-dev \
  /nix/store/d1vk302vjyxzck83g4050dmx85nxi1qy-mvoice-0-unstable-2025-09-19 \
  /nix/store/gh1md50k42p2wy2pxs77l3dwv5c412yh-opendht-4.4.104 \
  /nix/store/rgbfw4ac7cf7kj8blavsj2phkp8r72c1-jami-20260917.0 \
  /nix/store/kcf2wdn02k1qd9d7niwvz1fk9zjlzi6j-opendht-4.4.104-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcw233gcwlprzyrbp6yb54jz1c4vcaxj-opendht-4.4.104-man \
  /nix/store/blpjn45ibdjsf8cc3cv3kg9g9da9gy7h-opendht-4.4.104-lib \
  /nix/store/crw11grsxvg4d46qakp54kbnsgzwxq5a-opendht-4.4.104-dev \
  /nix/store/mh07y99p0530lh00m5p2qflbz1yl6044-opendht-4.4.104
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- opendht
- mvoice
- jami

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- opendht
- mvoice
- jami

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opendht
