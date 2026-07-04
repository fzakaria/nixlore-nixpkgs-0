From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xonsh: 0.23.7 -> 0.24.0
Date: Sat, 04 Jul 2026 16:32:10 +0000
Message-ID: <537904.c4883065332@nixpkgs.nixlore.dev>
In-Reply-To: <537904@nixpkgs.nixlore.dev>
References: <537904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537904#issuecomment-4883065332
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#537904](https://github.com/NixOS/nixpkgs/pull/537904)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 537904`
Commit: [`160afeb5630e9fad0b10f4293cfa57d7b55ea2df`](https://github.com/NixOS/nixpkgs/commit/160afeb5630e9fad0b10f4293cfa57d7b55ea2df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/160afeb5630e9fad0b10f4293cfa57d7b55ea2df..pull/537904/head))
Merge: [`6f9e6891e225b82ba7e581dbdb3d39090ed58a4a`](https://github.com/NixOS/nixpkgs/commit/6f9e6891e225b82ba7e581dbdb3d39090ed58a4a)

Logs: https://github.com/SamLukeYes/nixpkgs-review-gha/actions/runs/28712192433/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/im1l107jy9bkr90802da2rp7fb5f5rbq-python3.13-xonsh-0.24.0 \
  /nix/store/yz1zyl2q7ilf904hpbbvjycdabqvw34m-xonsh-0.24.0 \
  /nix/store/nz6b1vh42v95kvzwsjkjr8s64bmazjh9-python3.13-xonsh-0.24.0-dist \
  /nix/store/6xaybrz0l95hw0nnfav0nr3a7z96iv6g-python3.14-xonsh-0.24.0-dist \
  /nix/store/h1lqbb6w5v3c6svm5jws0zvgr59dpb4l-python3.14-xonsh-0.24.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/89kxlr7gifz61hk5sg8bry3ch597ip3d-python3.14-xonsh-0.24.0-dist \
  /nix/store/v5s5rv1qqk8g86ks81a08gm483jj17q7-python3.13-xonsh-0.24.0-dist \
  /nix/store/1fi705gabc61zaglssigi1ahl2ql2bzr-python3.13-xonsh-0.24.0 \
  /nix/store/4qqcz81kl61pb3hsg8cxx2mg3yd838zg-python3.14-xonsh-0.24.0 \
  /nix/store/lx5zlph3mdk20fr9x2ccpd6b3n67h0g1-xonsh-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://samlukeyes123.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    samlukeyes123.cachix.org-1:AsNJmUZGo73EYpBhz2w/XuysdNXxvf6WcZO7qWVh2TQ=
  ' \
  /nix/store/np3i6rfza7ql1wvx55dik69zr5rxd42c-python3.13-xonsh-0.24.0-dist \
  /nix/store/l3vf0ka7832zmlid4h7qw7clpn6vg3w9-python3.14-xonsh-0.24.0 \
  /nix/store/wn10nzhjkvwz617gbzvj28sk55750lm8-xonsh-0.24.0 \
  /nix/store/0dprfdwj537ys08z0g8b21lmzhkgkvrn-python3.14-xonsh-0.24.0-dist \
  /nix/store/ryvm9ripgsqa0vhazha7vhwhbfhx07xn-python3.13-xonsh-0.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh
