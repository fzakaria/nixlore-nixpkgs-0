From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frida-python: 17.26.2 -> 17.27.5
Date: Tue, 24 Nov 2026 22:11:10 +0000
Message-ID: <592425.c7145913584@nixpkgs.nixlore.dev>
In-Reply-To: <592425@nixpkgs.nixlore.dev>
References: <592425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592425#issuecomment-7145913584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592425`
Commit: [`1400c2b6fd92b822fe8d0120e481ba2cb2788d34`](https://github.com/NixOS/nixpkgs/commit/1400c2b6fd92b822fe8d0120e481ba2cb2788d34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1400c2b6fd92b822fe8d0120e481ba2cb2788d34..pull/592425/head))
Merge: [`04240fcc64a722cf05410ef4adcaf74eef0807c5`](https://github.com/NixOS/nixpkgs/commit/04240fcc64a722cf05410ef4adcaf74eef0807c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45496087661/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lch6431mq68zf39d6h9aszfidi1a29l5-jnitrace-3.3.1 \
  /nix/store/jaj6b3i2hnz0qhgzlrlv4g9gmm2ls7wj-jnitrace-3.3.1-dist \
  /nix/store/62hm16jzn3gbs3yxkqkf4vm1msaaiqh9-python3.13-frida-python-17.27.5 \
  /nix/store/g968565jy8slcar8sk1xxfjg95xp12s3-python3.13-frida-python-17.27.5-dist \
  /nix/store/8w7y3asr0abn37x03bl82kbc6j5kp00k-python3.14-frida-python-17.27.5-dist \
  /nix/store/7dli7ysiwkjan0iq8k0fwnfgzwgsjir7-frida-tools-14.11.0 \
  /nix/store/0xxhapk2jl8mswc9w4iqqgyg00zmfvha-python3.14-frida-python-17.27.5 \
  /nix/store/3d0qcnd9zvvn1q4db9inpljkiy42afl8-frida-tools-14.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1m9xzf7mf031czg400vhlnj87pd5775-python3.14-frida-python-17.27.5 \
  /nix/store/j7svr674b4q8h8ylp1lzhpi7j4mibazr-jnitrace-3.3.1 \
  /nix/store/dgwz4arwr5kmvbrlian6myjarrsn8m29-frida-tools-14.11.0-dist \
  /nix/store/wbsas2fhvchimzr18x3h3h2zwzvk7ak6-python3.14-frida-python-17.27.5-dist \
  /nix/store/hq3axphy50282s6nqf7y79s3l4adj93f-jnitrace-3.3.1-dist \
  /nix/store/lhq4y3cn6x1n3rndq4x7wn9gbbvpkxzn-frida-tools-14.11.0 \
  /nix/store/wx00xvz3d6hi15prjy18rnqy1rc93ffk-python3.13-frida-python-17.27.5-dist \
  /nix/store/rfacxc98bzs3r7jc718d34ljdmb7dr21-python3.13-frida-python-17.27.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wrbyxrhmz1n375796nx75hlm3vvijycg-python3.13-frida-python-17.27.5 \
  /nix/store/84va8jrk63rjl2746wym650678xbsx4z-frida-tools-14.11.0-dist \
  /nix/store/gh7818ak1lfxx7gmns1kgf877fdfgkr0-python3.13-frida-python-17.27.5-dist \
  /nix/store/zq1ih53l7jw9vq5xq49v55wqsv9xy47i-jnitrace-3.3.1-dist \
  /nix/store/b0x154fz7n3p0sgw87y4xd45yfv6phiw-frida-tools-14.11.0 \
  /nix/store/ga2ymkkairqir4q568aasg3zkm513rrn-jnitrace-3.3.1 \
  /nix/store/winp0qasinrn49icqb0rhc6940arn0l2-python3.14-frida-python-17.27.5-dist \
  /nix/store/sh1a19k98z2n4myhp1h4pxwhmb880j3d-python3.14-frida-python-17.27.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.frida-python
- python314Packages.frida-python
- jnitrace
- frida-tools

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.frida-python
- python314Packages.frida-python
- jnitrace
- frida-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- frida-tools
- jnitrace
- python313Packages.frida-python
- python314Packages.frida-python
