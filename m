From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meep: 1.34.0 -> 1.35.0
Date: Mon, 19 Oct 2026 09:33:51 +0000
Message-ID: <575850.c6264145934@nixpkgs.nixlore.dev>
In-Reply-To: <575850@nixpkgs.nixlore.dev>
References: <575850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575850#issuecomment-6264145934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575850`
Commit: [`29f8b842dea47fafd812b9e36a1e60a7cb29fb95`](https://github.com/NixOS/nixpkgs/commit/29f8b842dea47fafd812b9e36a1e60a7cb29fb95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29f8b842dea47fafd812b9e36a1e60a7cb29fb95..pull/575850/head))
Merge: [`f4850babff2defcb11ac194294d69959c3ad4276`](https://github.com/NixOS/nixpkgs/commit/f4850babff2defcb11ac194294d69959c3ad4276)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39230414108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6vyyb73c4ifj5cy3ii0pgfq2i9qsryf0-python3.13-meep-1.35.0 \
  /nix/store/xvjh10095hcymwbyniy0m2n8wf06xhx5-python3.14-meep-1.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dil0k2qk3xpibh8r6yblpy24xch32dh9-python3.13-meep-1.35.0 \
  /nix/store/15k51id3znsbh9x58h066qszplv2y60i-python3.14-meep-1.35.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.meep
- python313Packages.meep

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.meep
- python313Packages.meep

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
