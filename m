From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytree: 2.13 -> 2.14
Date: Wed, 11 Nov 2026 12:06:58 +0000
Message-ID: <586078.c6795356212@nixpkgs.nixlore.dev>
In-Reply-To: <586078@nixpkgs.nixlore.dev>
References: <586078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586078#issuecomment-6795356212
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586078`
Commit: [`dfd59c65e8b0993d28d9cdc9ebe3255acf5faa78`](https://github.com/NixOS/nixpkgs/commit/dfd59c65e8b0993d28d9cdc9ebe3255acf5faa78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfd59c65e8b0993d28d9cdc9ebe3255acf5faa78..pull/586078/head))
Merge: [`7de0efcfe9e6b52d955d8c573cb904b640fb87d6`](https://github.com/NixOS/nixpkgs/commit/7de0efcfe9e6b52d955d8c573cb904b640fb87d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43016780407/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6g90ka44hyl0vfx6sjd5iddd82lvbcj-ytree-2.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7cb9c5xafj5zflakrxv11327k0xmsks-ytree-2.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fp2yc5v7is1r0cn6iym09p17q6a5dr6f-ytree-2.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ytree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ytree

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ytree
