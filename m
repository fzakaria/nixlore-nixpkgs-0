From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioftp: 0.28.0 -> 0.28.3
Date: Wed, 21 Oct 2026 23:29:55 +0000
Message-ID: <567386.c6328878307@nixpkgs.nixlore.dev>
In-Reply-To: <567386@nixpkgs.nixlore.dev>
References: <567386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567386#issuecomment-6328878307
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567386`
Commit: [`2dea07f539bbb1e7fa70ce6fce3a4030d7c077e3`](https://github.com/NixOS/nixpkgs/commit/2dea07f539bbb1e7fa70ce6fce3a4030d7c077e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dea07f539bbb1e7fa70ce6fce3a4030d7c077e3..pull/567386/head))
Merge: [`2a28456efae22ae73ab93ea4ede0a506cee114f0`](https://github.com/NixOS/nixpkgs/commit/2a28456efae22ae73ab93ea4ede0a506cee114f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39692934620/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90ca30zarl07n3853ybjn82yq193qrfc-python3.13-aioftp-0.28.3 \
  /nix/store/f1r6j3vgg6j3f62p56ymzkc3iwa7kglq-python3.13-aioftp-0.28.3-dist \
  /nix/store/raf83llzc93zmasv3ppr9y1pwpz4ax7b-bambuddy-1.2.5.1 \
  /nix/store/a1nz3rn61qqswrnlg830wgw2wac6zhn9-python3.14-aioftp-0.28.3 \
  /nix/store/3gyypqxy04gxczrfrk2f9raqvd2h3vpn-python3.14-aioftp-0.28.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/afsnfpl9lg4i2v42vsfjq7slzzh8vg5k-python3.14-aioftp-0.28.3-dist \
  /nix/store/z4qv0lwdgi14mv5iqzcjvr7hp2y92bjr-python3.13-aioftp-0.28.3 \
  /nix/store/651xny3fpl2wnxrcp6i7i17x9w17nbfs-python3.14-aioftp-0.28.3 \
  /nix/store/1rixs9sxsbz0sfbk0rxsmzgbiklx6y65-python3.13-aioftp-0.28.3-dist \
  /nix/store/nz1gjyjj21fkv4458mvrhhmlhpx8ssh2-bambuddy-1.2.5.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.sunpy
- python313Packages.sunpy

  :white_check_mark: 3 packages built:

- python313Packages.aioftp
- python314Packages.aioftp
- bambuddy

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.sunpy
- python313Packages.sunpy

  :white_check_mark: 3 packages built:

- python313Packages.aioftp
- python314Packages.aioftp
- bambuddy

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- bambuddy
- python313Packages.aioftp
- python313Packages.sunpy
- python314Packages.aioftp
- python314Packages.sunpy
