From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betula: 1.8.1 -> 1.9.1
Date: Thu, 19 Nov 2026 01:01:38 +0000
Message-ID: <589305.c6996388855@nixpkgs.nixlore.dev>
In-Reply-To: <589305@nixpkgs.nixlore.dev>
References: <589305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589305#issuecomment-6996388855
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589305`
Commit: [`57bdcf91a711da6275a4d73d4fbab029bf299cdb`](https://github.com/NixOS/nixpkgs/commit/57bdcf91a711da6275a4d73d4fbab029bf299cdb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57bdcf91a711da6275a4d73d4fbab029bf299cdb..pull/589305/head))
Merge: [`bf58374c011ca79217bbcc7ce215e5fc22771422`](https://github.com/NixOS/nixpkgs/commit/bf58374c011ca79217bbcc7ce215e5fc22771422)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44430113093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7ybw5ibw279sg6cfgadixncbgwiw8h1-betula-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4avslif1lh0i9srx28b023vm2a3w1r6z-betula-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- betula

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- betula

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- betula
