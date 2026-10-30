From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmldoc: 1.9.24 -> 1.9.25
Date: Fri, 30 Oct 2026 06:44:40 +0000
Message-ID: <580319.c6516725958@nixpkgs.nixlore.dev>
In-Reply-To: <580319@nixpkgs.nixlore.dev>
References: <580319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580319#issuecomment-6516725958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580319`
Commit: [`0aebbd21e5269b7d347eb55c04701653ccc8822f`](https://github.com/NixOS/nixpkgs/commit/0aebbd21e5269b7d347eb55c04701653ccc8822f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0aebbd21e5269b7d347eb55c04701653ccc8822f..pull/580319/head))
Merge: [`2f10f0a38d04b38f424d2663fddce828a75760a3`](https://github.com/NixOS/nixpkgs/commit/2f10f0a38d04b38f424d2663fddce828a75760a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41015438306/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hn0a5i6lczfyf62h63s0fcr7hs5drgzj-eaglemode-0.96.3 \
  /nix/store/nlz1g6dsxn780wnx37pm0mzf9zs3vnx9-htmldoc-1.9.25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ij2g1182l32cc31adazbp9kibbczx19l-htmldoc-1.9.25 \
  /nix/store/vzk1989gyixqjhlzis3d38l29lnjfwz5-eaglemode-0.96.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkiv6n5fyay4q0l44yhnav2m4ysi3qyi-htmldoc-1.9.25
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- htmldoc
- eaglemode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- htmldoc
- eaglemode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- htmldoc
