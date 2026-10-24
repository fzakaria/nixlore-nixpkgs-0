From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: 4.8.3 -> 5.0.1
Date: Sat, 24 Oct 2026 22:34:24 +0000
Message-ID: <572908.c6390385734@nixpkgs.nixlore.dev>
In-Reply-To: <572908@nixpkgs.nixlore.dev>
References: <572908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572908#issuecomment-6390385734
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572908`
Commit: [`970572f5cc234e5b973fac37d32f4198ebf7b4bf`](https://github.com/NixOS/nixpkgs/commit/970572f5cc234e5b973fac37d32f4198ebf7b4bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/970572f5cc234e5b973fac37d32f4198ebf7b4bf..pull/572908/head))
Merge: [`780ac5aeaa5256f75e0c97d22ca1069ae848f8f6`](https://github.com/NixOS/nixpkgs/commit/780ac5aeaa5256f75e0c97d22ca1069ae848f8f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137818154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wglbyy674rryr36dsr7azqzbaaxyja0-shopify-4.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jpm9lq57za0c0y0p2xkxihpmspwddpag-shopify-4.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shopify-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shopify-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- shopify-cli
