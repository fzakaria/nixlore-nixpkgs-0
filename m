From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enzyme: 0.0.303 -> 0.0.304
Date: Fri, 06 Nov 2026 03:48:06 +0000
Message-ID: <582828.c6676343368@nixpkgs.nixlore.dev>
In-Reply-To: <582828@nixpkgs.nixlore.dev>
References: <582828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582828#issuecomment-6676343368
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582828`
Commit: [`51263ee724c65678e516d46bc707fbb59933ab34`](https://github.com/NixOS/nixpkgs/commit/51263ee724c65678e516d46bc707fbb59933ab34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51263ee724c65678e516d46bc707fbb59933ab34..pull/582828/head))
Merge: [`84265ed73e35bcf5f10b15125aad39d59ead1434`](https://github.com/NixOS/nixpkgs/commit/84265ed73e35bcf5f10b15125aad39d59ead1434)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42157687746/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdiksxfifiwvci92n79yinbzfdihccqq-enzyme-0.0.304
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/clqbkxrrvrmyhyn250ivz4m2mkj31gys-enzyme-0.0.304
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/baawx7g8nbw0bxpbc5qggpza7sw5fb1n-enzyme-0.0.304
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- enzyme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- enzyme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- enzyme
