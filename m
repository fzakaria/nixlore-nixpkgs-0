From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelfmark: 1.4.0 -> 1.5.1
Date: Fri, 30 Oct 2026 08:22:06 +0000
Message-ID: <579860.c6518393538@nixpkgs.nixlore.dev>
In-Reply-To: <579860@nixpkgs.nixlore.dev>
References: <579860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579860#issuecomment-6518393538
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579860`
Commit: [`a9649efde08c0e02f2afa0b75d8f3ee9595bc284`](https://github.com/NixOS/nixpkgs/commit/a9649efde08c0e02f2afa0b75d8f3ee9595bc284) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9649efde08c0e02f2afa0b75d8f3ee9595bc284..pull/579860/head))
Merge: [`d84132a3152085745f441e91c5c77d5eb829f09a`](https://github.com/NixOS/nixpkgs/commit/d84132a3152085745f441e91c5c77d5eb829f09a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41023823221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbl3kj262b8xhb4grpks102w8vfb5liy-shelfmark-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjvkymvw1lnnvxdrwz6m902kyj156v9d-shelfmark-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shelfmark

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shelfmark

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shelfmark
