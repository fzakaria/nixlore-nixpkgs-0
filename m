From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: 17.14.1 -> 18.0.1
Date: Fri, 06 Nov 2026 07:14:33 +0000
Message-ID: <562314.c6679424391@nixpkgs.nixlore.dev>
In-Reply-To: <562314@nixpkgs.nixlore.dev>
References: <562314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562314#issuecomment-6679424391
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 562314`
Commit: [`bdb9065c56e5960f03cfbf68aacc5d0610bd7220`](https://github.com/NixOS/nixpkgs/commit/bdb9065c56e5960f03cfbf68aacc5d0610bd7220) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdb9065c56e5960f03cfbf68aacc5d0610bd7220..pull/562314/head))
Merge: [`a64d8eaf8fee56b5553ff752e31b20fa1ebe24aa`](https://github.com/NixOS/nixpkgs/commit/a64d8eaf8fee56b5553ff752e31b20fa1ebe24aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42174974903/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lg23v9zhr6vw0b72giks2gzg0dazwv56-schemacrawler-18.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svmanrvc4xagxjl2fpkfalg9pj2ywn52-schemacrawler-18.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j4zza5c7bz203447w2hifcmzsra49mi-schemacrawler-18.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- schemacrawler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- schemacrawler
