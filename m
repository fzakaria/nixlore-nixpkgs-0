From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piped: 0-unstable-2026-09-11 -> 0-unstable-2026-12-01
Date: Wed, 04 Nov 2026 20:37:55 +0000
Message-ID: <578079.c6641520000@nixpkgs.nixlore.dev>
In-Reply-To: <578079@nixpkgs.nixlore.dev>
References: <578079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578079#issuecomment-6641520000
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 578079`
Commit: [`17f81469e278cd389e6d6fd53b9427c6ac3870a3`](https://github.com/NixOS/nixpkgs/commit/17f81469e278cd389e6d6fd53b9427c6ac3870a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17f81469e278cd389e6d6fd53b9427c6ac3870a3..pull/578079/head))
Merge: [`342b292e18b1fa0504821095f24fd1dfbdc4cd72`](https://github.com/NixOS/nixpkgs/commit/342b292e18b1fa0504821095f24fd1dfbdc4cd72)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41905451037/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wby55iw66kc66h0piwxg6l2pqchdizbj-piped-0-unstable-2026-10-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50b1rkqarhc7qk54n6nd173askz9wcfw-piped-0-unstable-2026-10-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bdclsjynaic0a75wjd4b2pgcd2x2mfl6-piped-0-unstable-2026-10-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- piped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- piped

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- piped
