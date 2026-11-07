From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofs: 2.3.5 -> 2.3.7
Date: Sat, 07 Nov 2026 08:47:29 +0000
Message-ID: <584168.c6704670729@nixpkgs.nixlore.dev>
In-Reply-To: <584168@nixpkgs.nixlore.dev>
References: <584168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584168#issuecomment-6704670729
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584168`
Commit: [`e158cbbef8ab19bce94348bce6aa4e95b1645cc1`](https://github.com/NixOS/nixpkgs/commit/e158cbbef8ab19bce94348bce6aa4e95b1645cc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e158cbbef8ab19bce94348bce6aa4e95b1645cc1..pull/584168/head))
Merge: [`3bd79c595b9ca42cabeded7501709f1533d0e312`](https://github.com/NixOS/nixpkgs/commit/3bd79c595b9ca42cabeded7501709f1533d0e312)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42354501301/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7n5c7bvblmp43fgpx37xdz2xl05byv2g-zerofs-2.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qniab88vmq26xkl7w9s6dy0v91isrifw-zerofs-2.3.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zerofs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zerofs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zerofs
