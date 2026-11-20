From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 7.2.1 -> 7.2.2
Date: Fri, 20 Nov 2026 21:49:38 +0000
Message-ID: <590754.c7051446647@nixpkgs.nixlore.dev>
In-Reply-To: <590754@nixpkgs.nixlore.dev>
References: <590754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590754#issuecomment-7051446647
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590754`
Commit: [`82d40a85d84480a66d1cfcc7861006632258dada`](https://github.com/NixOS/nixpkgs/commit/82d40a85d84480a66d1cfcc7861006632258dada) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82d40a85d84480a66d1cfcc7861006632258dada..pull/590754/head))
Merge: [`9c216ada804795bc0cf436128adfe483cbe9f315`](https://github.com/NixOS/nixpkgs/commit/9c216ada804795bc0cf436128adfe483cbe9f315)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44816260336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2c04jdadqm261jrs00jpzjlxm1icza8-python3.13-hoomd-blue-7.2.2 \
  /nix/store/3sfrqmccmgqqgs6ri9q3ihwbx6xqpvnb-python3.14-hoomd-blue-7.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b759xlv5gy4nwynfknp68qasnzbvnrgm-python3.14-hoomd-blue-7.2.2 \
  /nix/store/fwhzvbsxfsv7m2hj851bgcd7xcm1l77l-python3.13-hoomd-blue-7.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gczmgb5x1z8xxnf75mvkn1j64nn22km-python3.14-hoomd-blue-7.2.2 \
  /nix/store/5afhm1v7pkvzrmbz31hyksjhh1b0n038-python3.13-hoomd-blue-7.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.hoomd-blue
- python314Packages.hoomd-blue
