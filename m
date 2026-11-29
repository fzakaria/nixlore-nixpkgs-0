From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioanylist: 1.0.2 -> 1.0.3
Date: Sun, 29 Nov 2026 05:44:24 +0000
Message-ID: <594875.c7251431232@nixpkgs.nixlore.dev>
In-Reply-To: <594875@nixpkgs.nixlore.dev>
References: <594875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594875#issuecomment-7251431232
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594875`
Commit: [`8369e9f90c54442006e7401e975d781c8af269c3`](https://github.com/NixOS/nixpkgs/commit/8369e9f90c54442006e7401e975d781c8af269c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8369e9f90c54442006e7401e975d781c8af269c3..pull/594875/head))
Merge: [`7e787eb7bed2ad19990fe0d4e5b820ac1bb58de3`](https://github.com/NixOS/nixpkgs/commit/7e787eb7bed2ad19990fe0d4e5b820ac1bb58de3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230019203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mhww3bi245hcgb1d70a5vjyj5bmk3p6-python3.14-aioanylist-1.0.3-dist \
  /nix/store/3spx7jvikvs2hvki28clcx7gfsgrviin-python3.14-aioanylist-1.0.3 \
  /nix/store/99m3dvjbjgv6jgydblfz14lbynyp8jlv-python3.13-aioanylist-1.0.3-dist \
  /nix/store/k8anhc5jvxxayp0kw2cpbl7ryq19g0r3-homeassistant-test-any_list-2026.11.3 \
  /nix/store/ml307ra4ii07mplg2fvs8dwdfbbj0qia-python3.13-aioanylist-1.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ddgrzp7qvjb6dfgq0hpivqp18vznrcv-python3.14-aioanylist-1.0.3-dist \
  /nix/store/gi0czirag3rx2pjvq3g8x4ybfsmcvc48-python3.14-aioanylist-1.0.3 \
  /nix/store/69v50fyc3g2is9nlhb2h41y22xl2a4w0-homeassistant-test-any_list-2026.11.3 \
  /nix/store/4rm5mbc8j592yag4cg430l0qyvlql5yw-python3.13-aioanylist-1.0.3 \
  /nix/store/0rk0h2nn4s1pkhpspmfkxcacmbrl7pd6-python3.13-aioanylist-1.0.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aioanylist
- python313Packages.aioanylist
- tests.home-assistant-components.any_list

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.aioanylist
- python314Packages.aioanylist
- tests.home-assistant-components.any_list

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.aioanylist
- python314Packages.aioanylist
