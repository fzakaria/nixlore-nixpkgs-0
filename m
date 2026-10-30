From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 2.4.7 -> 2.4.9
Date: Fri, 30 Oct 2026 11:27:03 +0000
Message-ID: <579087.c6521525755@nixpkgs.nixlore.dev>
In-Reply-To: <579087@nixpkgs.nixlore.dev>
References: <579087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579087#issuecomment-6521525755
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579087`
Commit: [`fd15f20c5fc3fff81cd3fa03baa1dbb0f28ffcb9`](https://github.com/NixOS/nixpkgs/commit/fd15f20c5fc3fff81cd3fa03baa1dbb0f28ffcb9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd15f20c5fc3fff81cd3fa03baa1dbb0f28ffcb9..pull/579087/head))
Merge: [`08dc5b7508db4d005725f4ec0a61c55a734cafa8`](https://github.com/NixOS/nixpkgs/commit/08dc5b7508db4d005725f4ec0a61c55a734cafa8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41043059175/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzv550fz64mwxpqfahmmwzhclwbci8as-steampipe-2.4.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh5p1rzi29v5p472l47sfnvpglpg0irz-steampipe-2.4.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- steampipe
