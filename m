From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslscan: 2.2.3 -> 2.2.4
Date: Sat, 14 Nov 2026 23:17:12 +0000
Message-ID: <588308.c6885765375@nixpkgs.nixlore.dev>
In-Reply-To: <588308@nixpkgs.nixlore.dev>
References: <588308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588308#issuecomment-6885765375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588308`
Commit: [`db661ef687e3710a0baef4de9f0e9a7ce00c027b`](https://github.com/NixOS/nixpkgs/commit/db661ef687e3710a0baef4de9f0e9a7ce00c027b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db661ef687e3710a0baef4de9f0e9a7ce00c027b..pull/588308/head))
Merge: [`d8650d10e6875513e213af89de0f9e7cfbd6744d`](https://github.com/NixOS/nixpkgs/commit/d8650d10e6875513e213af89de0f9e7cfbd6744d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648382949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xzgha61lkw99icgahiafqjfczl708298-sslscan-2.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l8sr3648phxkcchxj7bs46c2fgbbsvwl-sslscan-2.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lrlx31jxb87nxazd7ayhphqxf03m4lhg-sslscan-2.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sslscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sslscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sslscan
