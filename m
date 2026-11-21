From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 3.4.7 -> 3.4.8
Date: Sat, 21 Nov 2026 00:49:35 +0000
Message-ID: <590190.c7054506061@nixpkgs.nixlore.dev>
In-Reply-To: <590190@nixpkgs.nixlore.dev>
References: <590190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590190#issuecomment-7054506061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590190`
Commit: [`60560e25b67882dd7ff7b0f0f532262907f71ce8`](https://github.com/NixOS/nixpkgs/commit/60560e25b67882dd7ff7b0f0f532262907f71ce8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60560e25b67882dd7ff7b0f0f532262907f71ce8..pull/590190/head))
Merge: [`dc6bcd240da37833373d83b214818a38476a1b34`](https://github.com/NixOS/nixpkgs/commit/dc6bcd240da37833373d83b214818a38476a1b34)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44839128689/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7ik82dk9nqhxyarva55jgrp6ny726z9-haproxy-3.4.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iyswyjz9kpav2ibvll44an4wp5jb0b0p-haproxy-3.4.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhg9nki615c7wzbm623ja9zv1jrxhsyc-haproxy-3.4.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- haproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- haproxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- haproxy
