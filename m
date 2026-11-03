From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterircd: 0.33.0 -> 0.34.0
Date: Tue, 03 Nov 2026 05:27:43 +0000
Message-ID: <582389.c6596215774@nixpkgs.nixlore.dev>
In-Reply-To: <582389@nixpkgs.nixlore.dev>
References: <582389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582389#issuecomment-6596215774
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582389`
Commit: [`f283eb5c64bb681511f609c0725bce8b35c0020c`](https://github.com/NixOS/nixpkgs/commit/f283eb5c64bb681511f609c0725bce8b35c0020c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f283eb5c64bb681511f609c0725bce8b35c0020c..pull/582389/head))
Merge: [`5c9901fbc9a378d2c5db587e72817c41c9459b2a`](https://github.com/NixOS/nixpkgs/commit/5c9901fbc9a378d2c5db587e72817c41c9459b2a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41582835685/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmd4g7cyzq3srzyfli74964f6znj328w-matterircd-0.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fc79kjv9nlzmrff3gfqy92fq8bf64awr-matterircd-0.34.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zidffvzr8b2v2zv6g7rjn0skiji973ps-matterircd-0.34.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matterircd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matterircd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- matterircd
