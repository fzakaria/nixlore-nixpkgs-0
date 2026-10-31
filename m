From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdata: 0.11.0 -> 0.12.0
Date: Sat, 31 Oct 2026 12:53:52 +0000
Message-ID: <493584.c6543616806@nixpkgs.nixlore.dev>
In-Reply-To: <493584@nixpkgs.nixlore.dev>
References: <493584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493584#issuecomment-6543616806
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 493584 --eval local`
Commit: [`4a511357126ab73d95d67c609453447a6e20fee2`](https://github.com/NixOS/nixpkgs/commit/4a511357126ab73d95d67c609453447a6e20fee2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a511357126ab73d95d67c609453447a6e20fee2..pull/493584/head))
Merge: [`04b597d04b6146a5678bfa19b6bfef4eca9efafa`](https://github.com/NixOS/nixpkgs/commit/04b597d04b6146a5678bfa19b6bfef4eca9efafa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41201026024/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvp3kjn5xm11ary7ji01ikik81x7yac4-getdata-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9abi995ib3g93md59vsrqddzm8znshvh-getdata-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxpk923b7apwg0n4w8cac54n3ik9rh0f-getdata-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- getdata

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- getdata

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- getdata
