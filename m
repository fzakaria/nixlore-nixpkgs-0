From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hk: 2.8.1 -> 2.11.1
Date: Sat, 07 Nov 2026 08:00:20 +0000
Message-ID: <584206.c6704214220@nixpkgs.nixlore.dev>
In-Reply-To: <584206@nixpkgs.nixlore.dev>
References: <584206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584206#issuecomment-6704214220
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584206`
Commit: [`f4a266b8b208d08a35470b1aa43c09d6a13a8029`](https://github.com/NixOS/nixpkgs/commit/f4a266b8b208d08a35470b1aa43c09d6a13a8029) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4a266b8b208d08a35470b1aa43c09d6a13a8029..pull/584206/head))
Merge: [`87b24ae9fc35ad06cbda930e49a1c4a6cd232ed9`](https://github.com/NixOS/nixpkgs/commit/87b24ae9fc35ad06cbda930e49a1c4a6cd232ed9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42352518630/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ri5f3zw0qq4yn52k7ypq3n2c1s74i2h2-hk-2.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jqzwzn7nia6ik027zz6qrjh4qdyya5wg-hk-2.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jff886w7wr4qwv8g49dyimk53a4rx5nv-hk-2.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hk
