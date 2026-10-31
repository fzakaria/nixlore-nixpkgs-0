From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compliance-trestle: 5.0.0 -> 5.2.0
Date: Sat, 31 Oct 2026 09:21:57 +0000
Message-ID: <501869.c6541636724@nixpkgs.nixlore.dev>
In-Reply-To: <501869@nixpkgs.nixlore.dev>
References: <501869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501869#issuecomment-6541636724
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 501869`
Commit: [`13e9250f3f9b2194665b96efc1e83cbd54d5e76a`](https://github.com/NixOS/nixpkgs/commit/13e9250f3f9b2194665b96efc1e83cbd54d5e76a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13e9250f3f9b2194665b96efc1e83cbd54d5e76a..pull/501869/head))
Merge: [`cd9cdf497306e23fa1ce3f039628733bd088ea09`](https://github.com/NixOS/nixpkgs/commit/cd9cdf497306e23fa1ce3f039628733bd088ea09)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41185966451/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhlb6vx8z12q0qv6hlr581f54qn3c8v7-python3.13-compliance-trestle-5.2.0-dist \
  /nix/store/3gx6d2bjfyraxlq4wsfvd2df33sm9zns-python3.14-compliance-trestle-5.2.0 \
  /nix/store/bn8pxyk7xrd93w85756a5idfny9zcdv4-python3.13-compliance-trestle-5.2.0 \
  /nix/store/8naziyzzpv4aqwy70wqn5jhc8i6amqq9-python3.14-compliance-trestle-5.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xc6nrdy7hhkrr0b08c3fafb7gkdgsw3-python3.13-compliance-trestle-5.2.0-dist \
  /nix/store/hxz6pzgxjrn6rjaxjp3cw8gbxa4lnr3w-python3.13-compliance-trestle-5.2.0 \
  /nix/store/7m2ymlcn6rpc9sr481k3hibvmcfgwh1w-python3.14-compliance-trestle-5.2.0-dist \
  /nix/store/2fwihh9k6h8kb1hj08q6h8nly27yv7f0-python3.14-compliance-trestle-5.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/frvv3pkanqgqihdsq04jf4dmjj6ryq8b-python3.14-compliance-trestle-5.2.0 \
  /nix/store/jc8x64ql61x1530jxdfdd4lfv1qqkj8h-python3.13-compliance-trestle-5.2.0 \
  /nix/store/hja1g5m201x3bi58nf8wdgpi0lzksvqd-python3.14-compliance-trestle-5.2.0-dist \
  /nix/store/2dhdass9x7jpr7cr0mcg5nj9nkg2n7bq-python3.13-compliance-trestle-5.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.compliance-trestle
- python313Packages.compliance-trestle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.compliance-trestle
- python313Packages.compliance-trestle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.compliance-trestle
- python314Packages.compliance-trestle
