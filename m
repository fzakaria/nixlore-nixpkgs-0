From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcsv: 9.07 -> 9.09
Date: Sat, 21 Nov 2026 22:35:22 +0000
Message-ID: <591209.c7070286738@nixpkgs.nixlore.dev>
In-Reply-To: <591209@nixpkgs.nixlore.dev>
References: <591209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591209#issuecomment-7070286738
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591209`
Commit: [`451902e5a7772f5795b9efd835e423227052bd59`](https://github.com/NixOS/nixpkgs/commit/451902e5a7772f5795b9efd835e423227052bd59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/451902e5a7772f5795b9efd835e423227052bd59..pull/591209/head))
Merge: [`3912b5eb7c5856162901c29bedb552f3cbb0e968`](https://github.com/NixOS/nixpkgs/commit/3912b5eb7c5856162901c29bedb552f3cbb0e968)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44956850134/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4a9fwsyz8x266bhci38nj1v1sh5pd8cl-rapidcsv-9.09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fp3j5smh3xrdl453lckwarppiwdq71ic-rapidcsv-9.09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gqwrh7lr5g30y4ab0g3sbvhd41zds7sy-rapidcsv-9.09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rapidcsv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rapidcsv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rapidcsv
