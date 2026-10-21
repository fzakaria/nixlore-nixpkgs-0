From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sstorytime: 1.0-beta-unstable-2026-09-15 -> 1.0.0-unstable-2026-10-28
Date: Wed, 21 Oct 2026 23:40:40 +0000
Message-ID: <567256.c6329025123@nixpkgs.nixlore.dev>
In-Reply-To: <567256@nixpkgs.nixlore.dev>
References: <567256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567256#issuecomment-6329025123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567256`
Commit: [`762e47f6acf38a86fe66274a0bdf2c6fee7a148f`](https://github.com/NixOS/nixpkgs/commit/762e47f6acf38a86fe66274a0bdf2c6fee7a148f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/762e47f6acf38a86fe66274a0bdf2c6fee7a148f..pull/567256/head))
Merge: [`97471c15f1ec0f71d72b7f9b41cf0e27a0830fc8`](https://github.com/NixOS/nixpkgs/commit/97471c15f1ec0f71d72b7f9b41cf0e27a0830fc8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39694556614/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fz1dr1zzgckwd4n2sy8r2h1hdpnxh844-sstorytime-1.0-beta-unstable-2026-10-17-examples \
  /nix/store/88d76a9d5kh3jpskwfgvkwqyxvxi7lmr-sstorytime-1.0-beta-unstable-2026-10-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki0y87k5k9m22k4blgp546c7a69d1kg4-sstorytime-1.0-beta-unstable-2026-10-17 \
  /nix/store/ap0427g8as0kyy61i3i4bdh1hgc57rda-sstorytime-1.0-beta-unstable-2026-10-17-examples
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sstorytime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sstorytime

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
