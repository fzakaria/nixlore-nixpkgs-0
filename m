From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: 1.802.0 -> 1.803.2
Date: Fri, 30 Oct 2026 10:25:42 +0000
Message-ID: <579338.c6520464612@nixpkgs.nixlore.dev>
In-Reply-To: <579338@nixpkgs.nixlore.dev>
References: <579338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579338#issuecomment-6520464612
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579338`
Commit: [`d369aa789f3676b361cccbfb05d88d499bbd3157`](https://github.com/NixOS/nixpkgs/commit/d369aa789f3676b361cccbfb05d88d499bbd3157) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d369aa789f3676b361cccbfb05d88d499bbd3157..pull/579338/head))
Merge: [`a1f5e8f6599ca6d81d6c53b8bce2cde39fff1c7c`](https://github.com/NixOS/nixpkgs/commit/a1f5e8f6599ca6d81d6c53b8bce2cde39fff1c7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41039697647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2mhjqgamd2ax023f2cd7g8qrv5fpkla-speakeasy-cli-1.803.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/507b13imyaw4driwblsw0x94r9ba9smz-speakeasy-cli-1.803.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9smjj81srq0gja34g5kn90lxmkng3lg1-speakeasy-cli-1.803.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- speakeasy-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- speakeasy-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- speakeasy-cli
