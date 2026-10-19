From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsort: 0.7.1 -> 0.7.3
Date: Mon, 19 Oct 2026 07:04:21 +0000
Message-ID: <575682.c6261650987@nixpkgs.nixlore.dev>
In-Reply-To: <575682@nixpkgs.nixlore.dev>
References: <575682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575682#issuecomment-6261650987
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575682`
Commit: [`adaf221a0862eda79adc25e2a69745628c105bb5`](https://github.com/NixOS/nixpkgs/commit/adaf221a0862eda79adc25e2a69745628c105bb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/adaf221a0862eda79adc25e2a69745628c105bb5..pull/575682/head))
Merge: [`82d4bf26a18c7e0b4f68b04a2a2d0d4904d64e53`](https://github.com/NixOS/nixpkgs/commit/82d4bf26a18c7e0b4f68b04a2a2d0d4904d64e53)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39213160906/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qihl400liiv9jzrl1w16v681lg7cn8fm-tfsort-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1w3vsl9y5a0pch4rybrk914si193gal7-tfsort-0.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70vkqk0lamnnxpnx2l8mq6c8db11ixb2-tfsort-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tfsort

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tfsort

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tfsort
