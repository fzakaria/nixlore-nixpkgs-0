From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi: 0.82.1 -> 0.83.0
Date: Fri, 30 Oct 2026 10:08:34 +0000
Message-ID: <579484.c6520165566@nixpkgs.nixlore.dev>
In-Reply-To: <579484@nixpkgs.nixlore.dev>
References: <579484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579484#issuecomment-6520165566
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579484`
Commit: [`3f43837fb91d8e555e3b24033bfbc4a3a726409e`](https://github.com/NixOS/nixpkgs/commit/3f43837fb91d8e555e3b24033bfbc4a3a726409e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f43837fb91d8e555e3b24033bfbc4a3a726409e..pull/579484/head))
Merge: [`a0a3f394d0e806bd347a12642e2abae882854d32`](https://github.com/NixOS/nixpkgs/commit/a0a3f394d0e806bd347a12642e2abae882854d32)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41032977597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8qbhrvmnp6iyk12pq90pvp3m0ylms7li-pixi-0.83.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yrmjlqc7x5ab4a9i5y79jlk9hzbq9yx-pixi-0.83.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kwps0hg0byknjdr4jagzy5vvg5waih2y-pixi-0.83.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pixi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pixi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pixi
