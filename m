From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: 8.3.703 -> 8.3.709
Date: Sun, 29 Nov 2026 01:09:16 +0000
Message-ID: <594606.c7248596108@nixpkgs.nixlore.dev>
In-Reply-To: <594606@nixpkgs.nixlore.dev>
References: <594606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594606#issuecomment-7248596108
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594606`
Commit: [`111544852c33720d7bfbbcfb9571e1da646b327a`](https://github.com/NixOS/nixpkgs/commit/111544852c33720d7bfbbcfb9571e1da646b327a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/111544852c33720d7bfbbcfb9571e1da646b327a..pull/594606/head))
Merge: [`1f5010bf5692799e99c9a87e26f100c267fac27c`](https://github.com/NixOS/nixpkgs/commit/1f5010bf5692799e99c9a87e26f100c267fac27c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46208851679/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w1mcrkkssddg21p2757wygdv9sq5zjiq-magic-vlsi-8.3.709
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgg33arcwvdayp1p86fk72wkz2zrpr6x-magic-vlsi-8.3.709
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3lgnlqvgn3sfan2npcznq8yqk3d7h3s9-magic-vlsi-8.3.709
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 1 package built:

- magic-vlsi

---
### `aarch64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 1 package built:

- magic-vlsi

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 1 package built:

- magic-vlsi
