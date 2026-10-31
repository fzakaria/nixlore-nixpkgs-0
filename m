From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygmo: 2.19.7 -> 2.19.8
Date: Sat, 31 Oct 2026 07:45:09 +0000
Message-ID: <509427.c6540764838@nixpkgs.nixlore.dev>
In-Reply-To: <509427@nixpkgs.nixlore.dev>
References: <509427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509427#issuecomment-6540764838
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 509427 --eval local`
Commit: [`775ad87d09a4da05af3856dd357c752a22dc3f45`](https://github.com/NixOS/nixpkgs/commit/775ad87d09a4da05af3856dd357c752a22dc3f45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/775ad87d09a4da05af3856dd357c752a22dc3f45..pull/509427/head))
Merge: [`460247ff7b156e20595d014e8c714552fcf502cd`](https://github.com/NixOS/nixpkgs/commit/460247ff7b156e20595d014e8c714552fcf502cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41180044637/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7b0rldrbpw0w9p39hwx432i9z312mryy-pygmo-2.19.8 \
  /nix/store/a8zvd5mi1x8j55rpivpcy25rw5wma1gy-pygmo-2.19.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxiskrfpskrsy4flf9wvi6c76pakqmwn-pygmo-2.19.8 \
  /nix/store/ydxji884q62h2l7gflqzwkdd0w72z90m-pygmo-2.19.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/30wgz80pfpr2vh5dpn65gp01whdic971-pygmo-2.19.8 \
  /nix/store/b0dccz9qdwkrxl9ll4gnmbhp5xy5b4pp-pygmo-2.19.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pygmo
- python313Packages.pygmo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pygmo
- python313Packages.pygmo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pygmo
- python314Packages.pygmo
