From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awslambdaric: 4.1.0 -> 4.2.3
Date: Thu, 22 Oct 2026 06:16:47 +0000
Message-ID: <572248.c6334156132@nixpkgs.nixlore.dev>
In-Reply-To: <572248@nixpkgs.nixlore.dev>
References: <572248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572248#issuecomment-6334156132
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572248`
Commit: [`2487246d1ab0a2915466b734bd90bb700e3b654d`](https://github.com/NixOS/nixpkgs/commit/2487246d1ab0a2915466b734bd90bb700e3b654d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2487246d1ab0a2915466b734bd90bb700e3b654d..pull/572248/head))
Merge: [`12a5add84fb3bdb5f5cb2280d315d887c4e4a9d8`](https://github.com/NixOS/nixpkgs/commit/12a5add84fb3bdb5f5cb2280d315d887c4e4a9d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39479392338/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rsgwy406hh8msq8zxhkr8lmgfmgcbgdf-python3.13-awslambdaric-4.2.2 \
  /nix/store/7xihhqbq8jci1bj68nq65c1ry1sh2ij9-python3.14-awslambdaric-4.2.2 \
  /nix/store/n8lpzzjw24ix29icqd9ljp08kqsnl7nb-python3.13-awslambdaric-4.2.2-dist \
  /nix/store/1bh1rrndhr5hn74pv1irdrbcc7lz5hh0-python3.14-awslambdaric-4.2.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43h1xa1fgh14zw0css3z8l1rwamdcqyf-python3.14-awslambdaric-4.2.2-dist \
  /nix/store/0ag9ky0a61g7bvxqigbamwdsjwgasz6x-python3.14-awslambdaric-4.2.2 \
  /nix/store/ndimyvjc6ls53dcbsc4fj1fq86acqby5-python3.13-awslambdaric-4.2.2 \
  /nix/store/4cy6fkg5j6rhnakq5vnbvv6y5rilq5z1-python3.13-awslambdaric-4.2.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.awslambdaric
- python314Packages.awslambdaric

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.awslambdaric
- python314Packages.awslambdaric

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
