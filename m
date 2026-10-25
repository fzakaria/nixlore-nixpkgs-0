From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whirlpool-sixth-sense: 2.1.0 -> 2.1.1
Date: Sun, 25 Oct 2026 07:00:17 +0000
Message-ID: <578474.c6394644074@nixpkgs.nixlore.dev>
In-Reply-To: <578474@nixpkgs.nixlore.dev>
References: <578474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578474#issuecomment-6394644074
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578474`
Commit: [`e9600bba39ea90834af5df77d7af1f0c56243b4c`](https://github.com/NixOS/nixpkgs/commit/e9600bba39ea90834af5df77d7af1f0c56243b4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9600bba39ea90834af5df77d7af1f0c56243b4c..pull/578474/head))
Merge: [`ae8443dc1159f8be600ca86d9a9171c6c06e6088`](https://github.com/NixOS/nixpkgs/commit/ae8443dc1159f8be600ca86d9a9171c6c06e6088)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40170141155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/29pa1svv5qbayfp78rk006mvxr2anxab-python3.14-whirlpool-sixth-sense-2.1.1-dist \
  /nix/store/alvg337llqzn4pbhq4h7g30nk8vgdcwd-python3.14-whirlpool-sixth-sense-2.1.1 \
  /nix/store/7ajjd40h3gi4ry7kvljy8dy5xr2hx4iw-homeassistant-test-whirlpool-2026.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdjcll983k79cl98g00b5c5xcn1530dc-python3.14-whirlpool-sixth-sense-2.1.1 \
  /nix/store/z6q10x1fappp4npwjxk2x7bizs951c0r-homeassistant-test-whirlpool-2026.10.2 \
  /nix/store/2pi3xm2fkfmpms44359s8fjk0bkcd1kf-python3.14-whirlpool-sixth-sense-2.1.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.whirlpool-sixth-sense

  :white_check_mark: 2 packages built:

- python314Packages.whirlpool-sixth-sense
- tests.home-assistant-components.whirlpool

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.whirlpool-sixth-sense

  :white_check_mark: 2 packages built:

- python314Packages.whirlpool-sixth-sense
- tests.home-assistant-components.whirlpool

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.whirlpool-sixth-sense
- python314Packages.whirlpool-sixth-sense
