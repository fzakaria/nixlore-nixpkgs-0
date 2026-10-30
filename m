From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.findcrypt: 3.1.10 -> 3.1.11
Date: Fri, 30 Oct 2026 11:31:18 +0000
Message-ID: <579070.c6521596347@nixpkgs.nixlore.dev>
In-Reply-To: <579070@nixpkgs.nixlore.dev>
References: <579070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579070#issuecomment-6521596347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579070`
Commit: [`47af8ad2e8357f04a7277f205fc1ec9d447e17ae`](https://github.com/NixOS/nixpkgs/commit/47af8ad2e8357f04a7277f205fc1ec9d447e17ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47af8ad2e8357f04a7277f205fc1ec9d447e17ae..pull/579070/head))
Merge: [`099b6933f51c8c7b39f3974f5b9ac66c576334b2`](https://github.com/NixOS/nixpkgs/commit/099b6933f51c8c7b39f3974f5b9ac66c576334b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41045534335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvgzsf3h422nvsw11sg1hlmzs3haxk3a-findcrypt-3.1.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvavgyrp3ygrfasp606yp1y2ckvvbx9s-findcrypt-3.1.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.findcrypt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.findcrypt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghidra-extensions.findcrypt
