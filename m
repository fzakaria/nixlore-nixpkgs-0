From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher-unwrapped: 11.1.1 -> 12.0.0-pre1
Date: Wed, 11 Nov 2026 12:40:58 +0000
Message-ID: <585965.c6796083726@nixpkgs.nixlore.dev>
In-Reply-To: <585965@nixpkgs.nixlore.dev>
References: <585965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585965#issuecomment-6796083726
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585965`
Commit: [`93679bb63a1ba0b7e43796da3ea0cc55c7b00c0b`](https://github.com/NixOS/nixpkgs/commit/93679bb63a1ba0b7e43796da3ea0cc55c7b00c0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93679bb63a1ba0b7e43796da3ea0cc55c7b00c0b..pull/585965/head))
Merge: [`b86b1934e08b26d7a1375033d1b5be9e68e7cdb8`](https://github.com/NixOS/nixpkgs/commit/b86b1934e08b26d7a1375033d1b5be9e68e7cdb8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43019866541/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95ckj9bcraala5pg0cdbdmpv9qvw3r89-prismlauncher-12.0.0-pre1 \
  /nix/store/1kzhy83kcjmxpb6hffc805l21mm7lnkw-prismlauncher-unwrapped-12.0.0-pre1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jjagyccinrwq39p96151n4730qmkixk-prismlauncher-unwrapped-12.0.0-pre1 \
  /nix/store/05p9362lbq80bzg6gz1cxbzkf01dxjq2-prismlauncher-12.0.0-pre1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- prismlauncher-unwrapped
- prismlauncher

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- prismlauncher-unwrapped
- prismlauncher

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- prismlauncher
- prismlauncher-unwrapped
