From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siege: 4.2.0 -> 4.2.2
Date: Fri, 30 Oct 2026 08:02:27 +0000
Message-ID: <579879.c6517958906@nixpkgs.nixlore.dev>
In-Reply-To: <579879@nixpkgs.nixlore.dev>
References: <579879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579879#issuecomment-6517958906
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579879`
Commit: [`96f23692d1c17d0f27ade027d7eb95f5cac39b88`](https://github.com/NixOS/nixpkgs/commit/96f23692d1c17d0f27ade027d7eb95f5cac39b88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96f23692d1c17d0f27ade027d7eb95f5cac39b88..pull/579879/head))
Merge: [`7fe6a993ba1fa452909e695565803111e45ddea9`](https://github.com/NixOS/nixpkgs/commit/7fe6a993ba1fa452909e695565803111e45ddea9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41021979880/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipyhq0v7a0svvrz2i2b3d6n35kf1bvfz-siege-4.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/99iivwbfpr6p0gkjn7syb96p10mbc896-siege-4.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ypfkck8v54ivbhkjjh8ysczl6f61kh8-siege-4.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- siege

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- siege

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- siege
