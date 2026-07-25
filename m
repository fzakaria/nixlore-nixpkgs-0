From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgcrypt: 1.1.10 -> 2.0.2
Date: Sat, 25 Jul 2026 16:19:17 +0000
Message-ID: <545659.c5079230566@nixpkgs.nixlore.dev>
In-Reply-To: <545659@nixpkgs.nixlore.dev>
References: <545659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545659#issuecomment-5079230566
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545659`
Commit: [`3949fdf8a3e05d77a69920795671beb7d1977dfa`](https://github.com/NixOS/nixpkgs/commit/3949fdf8a3e05d77a69920795671beb7d1977dfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3949fdf8a3e05d77a69920795671beb7d1977dfa..pull/545659/head))
Merge: [`999871a76611e9d54b548e05eb791c6f91e675e7`](https://github.com/NixOS/nixpkgs/commit/999871a76611e9d54b548e05eb791c6f91e675e7)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/30165175192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1gp8rxm0d71wq01xz6pj2rpk6ayygs8g-imgcrypt-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/62wv7qzx4c1lr6yi8lww6zj8b0zvjv1j-imgcrypt-2.0.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- imgcrypt

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- imgcrypt

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
