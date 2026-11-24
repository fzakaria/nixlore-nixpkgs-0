From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaprilaire: 0.9.1 -> 0.10.0
Date: Tue, 24 Nov 2026 07:43:20 +0000
Message-ID: <591864.c7125298126@nixpkgs.nixlore.dev>
In-Reply-To: <591864@nixpkgs.nixlore.dev>
References: <591864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591864#issuecomment-7125298126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591864`
Commit: [`df7a12e8c55554468a3c15005d5fced4887a649d`](https://github.com/NixOS/nixpkgs/commit/df7a12e8c55554468a3c15005d5fced4887a649d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df7a12e8c55554468a3c15005d5fced4887a649d..pull/591864/head))
Merge: [`a6195227af6532673320e4a9d7a6db695c43c7d1`](https://github.com/NixOS/nixpkgs/commit/a6195227af6532673320e4a9d7a6db695c43c7d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45348232894/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p073bicg43di98fnzccagc5sikc84px9-homeassistant-test-aprilaire-2026.11.3 \
  /nix/store/mimj93s0fac8n3c87sasz0x7fbjhld01-python3.14-pyaprilaire-0.10.0-dist \
  /nix/store/dg498bx49jqdyzb10k1jbql8ajh76nrm-python3.14-pyaprilaire-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cs4bp3vy8sf93i725x9x0i70l4lsykd2-python3.14-pyaprilaire-0.10.0-dist \
  /nix/store/0p7hsb2xhfbsjz41sa5f2ajb0acin3zb-python3.14-pyaprilaire-0.10.0 \
  /nix/store/k9hsxfsv0dnddwjkvqg9mfhqy1n9fi7r-homeassistant-test-aprilaire-2026.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4f5dzf1h918xsg4fy8mmfgg2jzgwi3gh-python3.14-pyaprilaire-0.10.0 \
  /nix/store/4wcg7bwrg02gqm52p41jxd0zpa2p9fgm-python3.14-pyaprilaire-0.10.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.pyaprilaire

  :white_check_mark: 2 packages built:

- python314Packages.pyaprilaire
- tests.home-assistant-components.aprilaire

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.pyaprilaire

  :white_check_mark: 2 packages built:

- python314Packages.pyaprilaire
- tests.home-assistant-components.aprilaire

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.pyaprilaire

  :white_check_mark: 1 package built:

- python314Packages.pyaprilaire
