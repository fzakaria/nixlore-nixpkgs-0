From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylink-square: 1.6.0 -> 2.0.2
Date: Fri, 23 Oct 2026 19:23:21 +0000
Message-ID: <541707.c6372943763@nixpkgs.nixlore.dev>
In-Reply-To: <541707@nixpkgs.nixlore.dev>
References: <541707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541707#issuecomment-6372943763
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541707`
Commit: [`72aa5d93f8e1b1d03a6ce06d156f1bdf088e6c47`](https://github.com/NixOS/nixpkgs/commit/72aa5d93f8e1b1d03a6ce06d156f1bdf088e6c47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72aa5d93f8e1b1d03a6ce06d156f1bdf088e6c47..pull/541707/head))
Merge: [`b3363c703e296fc68ac81a7fb41a27c490ca925b`](https://github.com/NixOS/nixpkgs/commit/b3363c703e296fc68ac81a7fb41a27c490ca925b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40009367258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fapnlmwy8wamcsc4d59n22nf95k1pbpx-python3.14-pylink-square-2.0.2 \
  /nix/store/j8wfkfrgffvj76plw5nk5vp0cph929mg-python3.13-pylink-square-2.0.2-dist \
  /nix/store/y83ibx1q9wl7vjm5hs2wkjdz8jk34138-python3.14-pylink-square-2.0.2-dist \
  /nix/store/9pwa8kc2mza40hd935zz4jzxd42w25qp-python3.13-pylink-square-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6l5mkz665akdbd6gc76j7z2ybsw7x89v-python3.13-pylink-square-2.0.2 \
  /nix/store/z7j88xkv1z7i8gkpr1829zmkw924pxn9-python3.14-pylink-square-2.0.2 \
  /nix/store/4jd1xw005qsspqxn038xd42mfdxiq26a-python3.14-pylink-square-2.0.2-dist \
  /nix/store/r67diydvgshb1ad5b606yqxlq86a6bl5-python3.13-pylink-square-2.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/js73qrcqwvi6nhffy0y6c46x38qjp41n-python3.13-pylink-square-2.0.2 \
  /nix/store/cx7w60l3a2za26s2mnks9p3lbz81lrh5-python3.14-pylink-square-2.0.2 \
  /nix/store/395ilk80r1ba654hn7j1fmp76q2phydc-python3.14-pylink-square-2.0.2-dist \
  /nix/store/brbbic2d8iyww2dzmyb15kwww0xsykkm-python3.13-pylink-square-2.0.2-dist
```
---
### `x86_64-linux`

  :x: 9 packages failed to build:

- pyocd
- python313Packages.pyocd
- python313Packages.pyocd-pemicro
- python313Packages.spsdk-pyocd
- python314Packages.pyocd
- python314Packages.pyocd-pemicro
- python314Packages.spsdk-pyocd
- python314Packages.spsdk
- python313Packages.spsdk

  :white_check_mark: 2 packages built:

- python313Packages.pylink-square
- python314Packages.pylink-square

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- pyocd
- python313Packages.pyocd
- python313Packages.spsdk-pyocd
- python313Packages.pyocd-pemicro
- python314Packages.pyocd
- python314Packages.pyocd-pemicro
- python314Packages.spsdk-pyocd
- python313Packages.spsdk
- python314Packages.spsdk

  :white_check_mark: 2 packages built:

- python313Packages.pylink-square
- python314Packages.pylink-square

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- pyocd
- python313Packages.pyocd
- python313Packages.pyocd-pemicro
- python313Packages.spsdk
- python313Packages.spsdk-pyocd
- python314Packages.pyocd
- python314Packages.pyocd-pemicro
- python314Packages.spsdk
- python314Packages.spsdk-pyocd

  :white_check_mark: 2 packages built:

- python313Packages.pylink-square
- python314Packages.pylink-square
