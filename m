From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykmtronic: 0.3.0 -> 0.4.0
Date: Fri, 27 Nov 2026 05:20:36 +0000
Message-ID: <593592.c7210554835@nixpkgs.nixlore.dev>
In-Reply-To: <593592@nixpkgs.nixlore.dev>
References: <593592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593592#issuecomment-7210554835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593592`
Commit: [`611036baf1ca13f827cefedafa18bbbe5168e461`](https://github.com/NixOS/nixpkgs/commit/611036baf1ca13f827cefedafa18bbbe5168e461) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/611036baf1ca13f827cefedafa18bbbe5168e461..pull/593592/head))
Merge: [`80e2cc4cd32239aad8b318f7ea3572eebc4c41c2`](https://github.com/NixOS/nixpkgs/commit/80e2cc4cd32239aad8b318f7ea3572eebc4c41c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944515047/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h29djz538mzn11jasi5brkrkqqclyaz4-python3.14-pykmtronic-0.4.0-dist \
  /nix/store/wxb4mmcaapclyvv8jzyqmqbnw3c1bll6-python3.14-pykmtronic-0.4.0 \
  /nix/store/sw2v2zp7sndscbq9x6jxfjxlqqimn67m-python3.13-pykmtronic-0.4.0-dist \
  /nix/store/n4hckrv7m9cmrz0x4zv7wllk4ham959c-python3.13-pykmtronic-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pxff3yqkdhbvhzwj4ag1488mcysafdbd-python3.14-pykmtronic-0.4.0-dist \
  /nix/store/w7bcvcgd8lfxr7bf3rydxr25xm35lhx9-python3.13-pykmtronic-0.4.0-dist \
  /nix/store/gw0rlp2ddq6l5rf2gf61xqr2khkpab7l-python3.14-pykmtronic-0.4.0 \
  /nix/store/8dx0isxsbi7h52n2k7g6ldpj672qggk9-python3.13-pykmtronic-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1wn94ba0ijxsz3mqj12wnz5vh2wmrlr-python3.14-pykmtronic-0.4.0 \
  /nix/store/3pvl2713bc07g1b9p80gq0dbhciry2fg-python3.13-pykmtronic-0.4.0-dist \
  /nix/store/b9ypmgmvcir49x4x8zk91zd2aarkdkqj-python3.14-pykmtronic-0.4.0-dist \
  /nix/store/rbsvm2qbg16frqnpiws8aiq7y8blfsxw-python3.13-pykmtronic-0.4.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.kmtronic

  :white_check_mark: 2 packages built:

- python314Packages.pykmtronic
- python313Packages.pykmtronic

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.kmtronic

  :white_check_mark: 2 packages built:

- python313Packages.pykmtronic
- python314Packages.pykmtronic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pykmtronic
- python314Packages.pykmtronic
