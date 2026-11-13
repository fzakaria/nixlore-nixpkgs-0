From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: 5.15.2 -> 5.16.0
Date: Fri, 13 Nov 2026 07:17:47 +0000
Message-ID: <587483.c6846750706@nixpkgs.nixlore.dev>
In-Reply-To: <587483@nixpkgs.nixlore.dev>
References: <587483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587483#issuecomment-6846750706
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587483`
Commit: [`d7cc6636c4734aa2d2557459d69721cd098f232f`](https://github.com/NixOS/nixpkgs/commit/d7cc6636c4734aa2d2557459d69721cd098f232f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7cc6636c4734aa2d2557459d69721cd098f232f..pull/587483/head))
Merge: [`193c8e9dbf434336c52968527db56101cbe0ccaf`](https://github.com/NixOS/nixpkgs/commit/193c8e9dbf434336c52968527db56101cbe0ccaf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43383708429/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ic3kq4mm8mvvf9jkjq2aii5wh80cwq2-upsun-5.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1v14nxycab363sxlzmzncbza6hz8xf61-upsun-5.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/llvwzsxmyq8wi0s50qczqcsi17ab22dd-upsun-5.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- upsun

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- upsun

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- upsun
