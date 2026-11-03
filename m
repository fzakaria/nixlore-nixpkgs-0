From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniaudio: 0.11.25 -> 0.11.26
Date: Tue, 03 Nov 2026 06:39:57 +0000
Message-ID: <581302.c6597204176@nixpkgs.nixlore.dev>
In-Reply-To: <581302@nixpkgs.nixlore.dev>
References: <581302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581302#issuecomment-6597204176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581302`
Commit: [`3d91830e29100c93629857c823df0be667dcec54`](https://github.com/NixOS/nixpkgs/commit/3d91830e29100c93629857c823df0be667dcec54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d91830e29100c93629857c823df0be667dcec54..pull/581302/head))
Merge: [`4a71f7ea6fcec65f23cddf82495252661f658502`](https://github.com/NixOS/nixpkgs/commit/4a71f7ea6fcec65f23cddf82495252661f658502)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583375273/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yvs0p9n6lxgf649q89gyqhr9h44z8dlp-sfml-3.0.2 \
  /nix/store/yxaz9lcz8qw366i5g9mkafbwap6v3d26-tauon-13.0.0 \
  /nix/store/sh0i3q7rmbkfp2kcpf8b6q1cbvsj4xs1-dolphin-emu-primehack-1.0.8 \
  /nix/store/hbhzn5g56qfi406l4idc8fl9c3vrzhf3-miniaudio-0.11.26-dev \
  /nix/store/qizslf437vg0lliz6mxmdkhanc5z04zh-CopyQ-16.0.0 \
  /nix/store/cfkq80l5dq9f1x1w36gvshmd81r8k1jj-tauon-13.0.0-dist \
  /nix/store/3p0fi5ab6fzr6ixqlzj443xci6yv62fh-csfml-3.0.0 \
  /nix/store/57zvcd9q9kkhrfv0njp4mbqp0wlvj43m-dolphin-emu-2609a \
  /nix/store/2c9zx20zab8nsf9c1gyyhhriyh9bp2i7-miniaudio-0.11.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/97iphdm7vpj6c7r2r9dsz4f4rb77kyx5-tauon-13.0.0-dist \
  /nix/store/dc09skxfkfjrm96kcgywz4s0n6prcfix-tauon-13.0.0 \
  /nix/store/ya3hc30ifpic0l83f4l9ig8zj93bhnag-CopyQ-16.0.0 \
  /nix/store/b6zk4xkjqd1rki05s6md05j49wrwzf7y-dolphin-emu-primehack-1.0.8 \
  /nix/store/g09nhb8qp4q11sidk08b3hjlc8r6ks69-sfml-3.0.2 \
  /nix/store/0f5qqzfh4qybajmh4j0bg0bcv1mvzbv0-miniaudio-0.11.26-dev \
  /nix/store/gxibiwf290yga8f6q93y5cp45b3l3921-miniaudio-0.11.26 \
  /nix/store/4ff0p460hkyykg25f300vg2kgdvdjizv-csfml-3.0.0 \
  /nix/store/lmmbajs2md0c35qb61glr9463zyiyz4x-dolphin-emu-2609a
```
---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- lutris-free
- lutris

  :x: 1 package failed to build:

- empty-epsilon

  :white_check_mark: 7 packages built:

- csfml
- dolphin-emu-primehack
- copyq
- dolphin-emu
- miniaudio
- sfml
- tauon

---
### `aarch64-linux`

  :x: 1 package failed to build:

- empty-epsilon

  :white_check_mark: 7 packages built:

- csfml
- dolphin-emu
- miniaudio
- sfml
- dolphin-emu-primehack
- copyq
- tauon
