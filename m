From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: 1.36.0 -> 1.37.0
Date: Tue, 20 Oct 2026 14:17:17 +0000
Message-ID: <573164.c6292994355@nixpkgs.nixlore.dev>
In-Reply-To: <573164@nixpkgs.nixlore.dev>
References: <573164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573164#issuecomment-6292994355
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573164`
Commit: [`2dbddee7e18cc5842375e38034b2bd802637892e`](https://github.com/NixOS/nixpkgs/commit/2dbddee7e18cc5842375e38034b2bd802637892e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dbddee7e18cc5842375e38034b2bd802637892e..pull/573164/head))
Merge: [`481cec5a0314cdd9fc6e34177cf6a5bca75f0fcf`](https://github.com/NixOS/nixpkgs/commit/481cec5a0314cdd9fc6e34177cf6a5bca75f0fcf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39436579352/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i44762fzl1ycicrhfm4lbi32zbmlp1fc-vkquake-1.37.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n32hnj9q1ax66f2dc7hs4d31h0qlvcnn-vkquake-1.37.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9gg9xnf16pk16qwmwjc30jbf82xdl6n-vkquake-1.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vkquake

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vkquake

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vkquake
