From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdownlint-cli: 0.50.0 -> 0.50.1
Date: Sun, 22 Nov 2026 09:14:28 +0000
Message-ID: <591561.c7077022018@nixpkgs.nixlore.dev>
In-Reply-To: <591561@nixpkgs.nixlore.dev>
References: <591561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591561#issuecomment-7077022018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591561`
Commit: [`c8c0395832e69adb0c293b5d413a26abe8760755`](https://github.com/NixOS/nixpkgs/commit/c8c0395832e69adb0c293b5d413a26abe8760755) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8c0395832e69adb0c293b5d413a26abe8760755..pull/591561/head))
Merge: [`1d731da6954bd14d077c9d8b5dcaf6e9305c6e39`](https://github.com/NixOS/nixpkgs/commit/1d731da6954bd14d077c9d8b5dcaf6e9305c6e39)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45005542984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzdnia6shl7abzf8ywzz1mqr966r0p8w-markdownlint-cli-0.50.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkz6nlm6gsflbgcg7faizwf85p3h309c-markdownlint-cli-0.50.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vzxm1fvh321x0rmr4prqc1zbrpq8xgv-markdownlint-cli-0.50.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- markdownlint-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- markdownlint-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- markdownlint-cli
