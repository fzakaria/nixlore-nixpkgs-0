From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgit: init at 0.0.11
Date: Mon, 03 Nov 2025 01:45:30 +0000
Message-ID: <457959.c3478661708@nixpkgs.nixlore.dev>
In-Reply-To: <457959@nixpkgs.nixlore.dev>
References: <457959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457959#issuecomment-3478661708
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457959`
Commit: [`52b7b0bef5e7a824fc5e8134333657037df9d8ac`](https://github.com/NixOS/nixpkgs/commit/52b7b0bef5e7a824fc5e8134333657037df9d8ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52b7b0bef5e7a824fc5e8134333657037df9d8ac..pull/457959/head))
Merge: [`75982adfd3b490d683f7097cea265cb0d51faa2b`](https://github.com/NixOS/nixpkgs/commit/75982adfd3b490d683f7097cea265cb0d51faa2b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19021461812

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457959-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2px4jg1hbpbkw2sflpv1m8pvm8zxhs7-pkgit-0.0.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457959-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljlv808gc6fhdvicya8j98n14s15az0m-pkgit-0.0.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457959-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5q4pbh119jpzf49969f4d5whild81p8z-pkgit-0.0.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457959-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fad5pdhfqwnirzbnxq2xypxgj7b00slp-pkgit-0.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkgit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pkgit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pkgit
