From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo-lang: 2.21.0 -> 2.22.0
Date: Fri, 27 Nov 2026 05:57:29 +0000
Message-ID: <593404.c7211090932@nixpkgs.nixlore.dev>
In-Reply-To: <593404@nixpkgs.nixlore.dev>
References: <593404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593404#issuecomment-7211090932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593404`
Commit: [`b35ad71288e6e0f638747851d2725a21b92f7928`](https://github.com/NixOS/nixpkgs/commit/b35ad71288e6e0f638747851d2725a21b92f7928) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b35ad71288e6e0f638747851d2725a21b92f7928..pull/593404/head))
Merge: [`bf44e4cbfacf02deb0e34c3fbac64c5d8b6cbc0b`](https://github.com/NixOS/nixpkgs/commit/bf44e4cbfacf02deb0e34c3fbac64c5d8b6cbc0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45947392012/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4ixj0kpk59n16b6857a8lwqa2yds01c-cairo-2.22.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dk5zyvfcm4a4sk1hmhdr4dhqi64vsh30-cairo-2.22.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwdypnr1i86in3a82j40zxdlri2zaxlz-cairo-2.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cairo-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cairo-lang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cairo-lang
