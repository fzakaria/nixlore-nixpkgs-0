From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: 17.14.1 -> 18.0.1
Date: Sun, 25 Oct 2026 05:55:18 +0000
Message-ID: <562314.c6394130896@nixpkgs.nixlore.dev>
In-Reply-To: <562314@nixpkgs.nixlore.dev>
References: <562314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562314#issuecomment-6394130896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562314`
Commit: [`9fc11d771eb2723ec5eb8e6d7877723c5da6397f`](https://github.com/NixOS/nixpkgs/commit/9fc11d771eb2723ec5eb8e6d7877723c5da6397f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fc11d771eb2723ec5eb8e6d7877723c5da6397f..pull/562314/head))
Merge: [`b8d139f5dfbfbd752b183b7e29d43421483431ff`](https://github.com/NixOS/nixpkgs/commit/b8d139f5dfbfbd752b183b7e29d43421483431ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40166722446/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ad673a8x09jm9bxbs8swfdaxa41w2rnp-schemacrawler-17.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qb9dyxpm552dfmzi7f3dgv5yk1vwd413-schemacrawler-17.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysx6xpqk3yn80ic65dg0p82zczz6sa3g-schemacrawler-17.16.0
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
