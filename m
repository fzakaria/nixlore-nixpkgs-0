From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rancher: 2.15.3 -> 2.16.0
Date: Thu, 26 Nov 2026 04:01:40 +0000
Message-ID: <592832.c7182229841@nixpkgs.nixlore.dev>
In-Reply-To: <592832@nixpkgs.nixlore.dev>
References: <592832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592832#issuecomment-7182229841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592832`
Commit: [`1a26831aa6d43c1ce0874cab0501262c1ff16d02`](https://github.com/NixOS/nixpkgs/commit/1a26831aa6d43c1ce0874cab0501262c1ff16d02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a26831aa6d43c1ce0874cab0501262c1ff16d02..pull/592832/head))
Merge: [`a4368bbcaafff5a65b26ffd948b31e81d6f840ae`](https://github.com/NixOS/nixpkgs/commit/a4368bbcaafff5a65b26ffd948b31e81d6f840ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45751151250/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxrbrpvdn5nyfaaf3k4p1ar5nz763lnq-rancher-2.15.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yqgarxx2ihbsysa2r6bx1092b1bl0bg2-rancher-2.15.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rancher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rancher

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- rancher
