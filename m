From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piped: 0-unstable-2026-09-11 -> 0-unstable-2026-12-01
Date: Sat, 24 Oct 2026 23:27:14 +0000
Message-ID: <578079.c6390870304@nixpkgs.nixlore.dev>
In-Reply-To: <578079@nixpkgs.nixlore.dev>
References: <578079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578079#issuecomment-6390870304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578079`
Commit: [`fc047b846eeb41b372741563425e042c2e79898a`](https://github.com/NixOS/nixpkgs/commit/fc047b846eeb41b372741563425e042c2e79898a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc047b846eeb41b372741563425e042c2e79898a..pull/578079/head))
Merge: [`2708b13b8fd46fa532c6dccf5bb8bb992ac8c6ba`](https://github.com/NixOS/nixpkgs/commit/2708b13b8fd46fa532c6dccf5bb8bb992ac8c6ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142244991/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p83ga6v7kp2jk59bdiwnaq4a5r04idqv-piped-0-unstable-2026-10-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/glnhpiac9sgw1kga6a4bsga18q9dzgkw-piped-0-unstable-2026-10-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9awr1p52jfvhlxc3absqidacwxis4sfb-piped-0-unstable-2026-10-17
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
