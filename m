From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix-apple: init at 3.13.0
Date: Thu, 19 Mar 2026 19:34:41 +0000
Message-ID: <500784.c4092797087@nixpkgs.nixlore.dev>
In-Reply-To: <500784@nixpkgs.nixlore.dev>
References: <500784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500784#issuecomment-4092797087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500784`
Commit: [`e99abd80614a4afbc7ff8d540be863e7788f1a34`](https://github.com/NixOS/nixpkgs/commit/e99abd80614a4afbc7ff8d540be863e7788f1a34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e99abd80614a4afbc7ff8d540be863e7788f1a34..pull/500784/head))
Merge: [`86af6590f22d6d5438aa76e1906f583bff1d613a`](https://github.com/NixOS/nixpkgs/commit/86af6590f22d6d5438aa76e1906f583bff1d613a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23313134783

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500784-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v626p1ix5r3rpg09gfwpb584mbrv7pzn-kiwix-apple-3.13.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500784-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1gfgm4ay634z00rgjyjm73dfz0ndh9s-kiwix-apple-3.13.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kiwix-apple

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kiwix-apple
