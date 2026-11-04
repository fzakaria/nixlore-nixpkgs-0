From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 26.10.117 -> 26.10.119
Date: Wed, 04 Nov 2026 20:29:26 +0000
Message-ID: <577761.c6641341155@nixpkgs.nixlore.dev>
In-Reply-To: <577761@nixpkgs.nixlore.dev>
References: <577761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577761#issuecomment-6641341155
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 577761`
Commit: [`5d8f0ad9a60fb381e8cc92a4dbe5c1134398919a`](https://github.com/NixOS/nixpkgs/commit/5d8f0ad9a60fb381e8cc92a4dbe5c1134398919a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d8f0ad9a60fb381e8cc92a4dbe5c1134398919a..pull/577761/head))
Merge: [`cb6b96fb448ab599c7e181de736dfb65d31402a0`](https://github.com/NixOS/nixpkgs/commit/cb6b96fb448ab599c7e181de736dfb65d31402a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41905555204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/idil5rp6cb8103ywb7qfl1nkzapvbaj7-roswell-26.10.119
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dbw2s8v7pd9kmwabfqrz9jhnrasgf0k-roswell-26.10.119
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4wkz8xwx68yadrwj3x9w6xxfgdl0whr-roswell-26.10.119
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- roswell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- roswell

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- roswell
