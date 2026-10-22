From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother: 6.1.2 -> 6.2.0
Date: Thu, 22 Oct 2026 01:58:31 +0000
Message-ID: <566672.c6330842908@nixpkgs.nixlore.dev>
In-Reply-To: <566672@nixpkgs.nixlore.dev>
References: <566672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566672#issuecomment-6330842908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566672`
Commit: [`f140b4fe39d42ebe79cbac0f771f79c3fe943f7a`](https://github.com/NixOS/nixpkgs/commit/f140b4fe39d42ebe79cbac0f771f79c3fe943f7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f140b4fe39d42ebe79cbac0f771f79c3fe943f7a..pull/566672/head))
Merge: [`5b6a562008c64f7ec874489b1a7c000e5ac34ea4`](https://github.com/NixOS/nixpkgs/commit/5b6a562008c64f7ec874489b1a7c000e5ac34ea4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39708373776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pwhpf9c9j1484w0lmp7pq0l5nwdvwbz-python3.13-brother-6.2.0 \
  /nix/store/xals94w78cz81wmh1w945wpdk1k480dx-python3.14-brother-6.2.0-dist \
  /nix/store/bs3zjq9f2pvb51sak102xhcf5iv7y12v-python3.14-brother-6.2.0 \
  /nix/store/2gvzwx9jdy1zn5pdygav27isga5wamqy-python3.13-brother-6.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8snx4n02r3lnsdq2g5zlz3xr84h4dzi-python3.13-brother-6.2.0 \
  /nix/store/ji3l5d1d8hjswpbjcsw8ih84x5diyk46-python3.14-brother-6.2.0 \
  /nix/store/32axx252mrxk0mbg6qycsvgf7wci7q1k-python3.14-brother-6.2.0-dist \
  /nix/store/7mg0m7c218b43ydqdw1njlb3x22yi9cm-python3.13-brother-6.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svvhimfvp4p2n29zysalcczh4yhry3y0-python3.14-brother-6.2.0-dist \
  /nix/store/fhssnqckw1hxnmw11xwaamcrzzjd4pl2-python3.13-brother-6.2.0 \
  /nix/store/xxm06iwmf2mp47bws3lkqczi7q18n7n4-python3.14-brother-6.2.0 \
  /nix/store/7kgfgc8mgz18d0l5x914wywwd4ilsz4l-python3.13-brother-6.2.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.brother

  :white_check_mark: 2 packages built:

- python314Packages.brother
- python313Packages.brother

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.brother

  :white_check_mark: 2 packages built:

- python314Packages.brother
- python313Packages.brother

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.brother
- python314Packages.brother
