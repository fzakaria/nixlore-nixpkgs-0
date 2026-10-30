From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-codspeed: 5.0.3 -> 6.1.0
Date: Fri, 30 Oct 2026 11:10:21 +0000
Message-ID: <579157.c6521235110@nixpkgs.nixlore.dev>
In-Reply-To: <579157@nixpkgs.nixlore.dev>
References: <579157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579157#issuecomment-6521235110
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579157`
Commit: [`094080988843786634d13cd7e86a6054965a0c61`](https://github.com/NixOS/nixpkgs/commit/094080988843786634d13cd7e86a6054965a0c61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/094080988843786634d13cd7e86a6054965a0c61..pull/579157/head))
Merge: [`ed749f2d6df783582af6f4a9b8cf49baa2559135`](https://github.com/NixOS/nixpkgs/commit/ed749f2d6df783582af6f4a9b8cf49baa2559135)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41041921214/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3gx5vmjw01ry0ib56i3aqgsv87asffz-cargo-codspeed-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/czdqcd4gjzhn6darc30v1b8lzsa2lmhd-cargo-codspeed-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8la8ckpvph4n51jdjjqw8y52ddys4f0a-cargo-codspeed-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-codspeed

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-codspeed

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-codspeed
