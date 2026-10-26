From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.119 -> 1.123.1
Date: Mon, 26 Oct 2026 21:44:04 +0000
Message-ID: <573988.c6428060832@nixpkgs.nixlore.dev>
In-Reply-To: <573988@nixpkgs.nixlore.dev>
References: <573988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573988#issuecomment-6428060832
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573988`
Commit: [`f07bb1607951bf6b34e1387150080e96c2064c0b`](https://github.com/NixOS/nixpkgs/commit/f07bb1607951bf6b34e1387150080e96c2064c0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f07bb1607951bf6b34e1387150080e96c2064c0b..pull/573988/head))
Merge: [`d59e232478b3c0f39af7f58f2071b8afc94aab79`](https://github.com/NixOS/nixpkgs/commit/d59e232478b3c0f39af7f58f2071b8afc94aab79)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404811042/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrr3136vwwg2xzkbjssi98y4mdm46pgp-koboldcpp-1.123.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v24fl5cpjhdl0di3vn1p5pc5lz83m2pq-koboldcpp-1.123.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- koboldcpp
