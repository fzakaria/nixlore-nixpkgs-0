From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyang: 3.13.6 -> 6.4.13
Date: Sat, 31 Oct 2026 14:50:45 +0000
Message-ID: <467730.c6544953181@nixpkgs.nixlore.dev>
In-Reply-To: <467730@nixpkgs.nixlore.dev>
References: <467730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467730#issuecomment-6544953181
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 467730`
Commit: [`b2949924cbd25c7edcff4c93b7d29eda501c1afa`](https://github.com/NixOS/nixpkgs/commit/b2949924cbd25c7edcff4c93b7d29eda501c1afa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2949924cbd25c7edcff4c93b7d29eda501c1afa..pull/467730/head))
Merge: [`e0f7e721145f6ef5cbabfee70c1d6f49dd437428`](https://github.com/NixOS/nixpkgs/commit/e0f7e721145f6ef5cbabfee70c1d6f49dd437428)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41211701814/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/66qvf5c0vk9mnfx9xscrh6m7lwy4idr8-libyang-6.4.13 \
  /nix/store/5d9drbgiz0wg79jywsxvi2zwrnmakcfi-libyang-6.4.13-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0q6ny83l5dfr7xxsd8rcbsl9afq6vf3c-libyang-6.4.13-dev \
  /nix/store/36jy9z8snnqfhcbm1fyz51zqqxbwinjl-libyang-6.4.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1hdirsz98wxs4bms917v0q4avydz309w-libyang-6.4.13-dev \
  /nix/store/ih8c6469aihj73b2q0x3hrnzksyaia97-libyang-6.4.13
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- frr

  :white_check_mark: 1 package built:

- libyang

---
### `aarch64-linux`

  :x: 1 package failed to build:

- frr

  :white_check_mark: 1 package built:

- libyang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libyang
