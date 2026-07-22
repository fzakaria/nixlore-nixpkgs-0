From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-aiobotocore: 3.7.0 -> 3.8.0
Date: Wed, 22 Jul 2026 04:58:04 +0000
Message-ID: <544429.c5042019269@nixpkgs.nixlore.dev>
In-Reply-To: <544429@nixpkgs.nixlore.dev>
References: <544429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544429#issuecomment-5042019269
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544429`
Commit: [`469aba3b91087c5595825faf76a0323c0cdc5c5f`](https://github.com/NixOS/nixpkgs/commit/469aba3b91087c5595825faf76a0323c0cdc5c5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/469aba3b91087c5595825faf76a0323c0cdc5c5f..pull/544429/head))
Merge: [`a4f508a13367657615702d8c0118a7cc883ed1eb`](https://github.com/NixOS/nixpkgs/commit/a4f508a13367657615702d8c0118a7cc883ed1eb)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29892275693/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xhj7phnrma7gl4sv943ksjccjipnwfxc-python3.14-types-aiobotocore-3.8.0-dist \
  /nix/store/a4s3wvraga5l1jzr35nq9lz2rlva0l2b-python3.13-types-aiobotocore-3.8.0 \
  /nix/store/zzd0nxvmqa1yf5hk6513d54w8b36dmkd-python3.14-types-aiobotocore-3.8.0 \
  /nix/store/2ymws25l3p27yfrspry2y3bjavysrfj1-python3.13-types-aiobotocore-3.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/22f6zxq992h3lihpdajhsq88362cyx1y-python3.13-types-aiobotocore-3.8.0 \
  /nix/store/gza4npyfh7dan56h3cbm5qd07x2f2kki-python3.14-types-aiobotocore-3.8.0-dist \
  /nix/store/9246vand8j7lalcbrqc15yrq4pk96ai8-python3.14-types-aiobotocore-3.8.0 \
  /nix/store/lvpdakxfqq9q99yr2zpi0pj7qlv41xp5-python3.13-types-aiobotocore-3.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/viblikb1s2wb00hcsd9qpkissvsdhyk6-python3.13-types-aiobotocore-3.8.0-dist \
  /nix/store/35f815havy1imii8hc0zhak2yxkr79nh-python3.14-types-aiobotocore-3.8.0-dist \
  /nix/store/jr8gfk4mwvg4g9k3gkjc50w0vh4n64y5-python3.13-types-aiobotocore-3.8.0 \
  /nix/store/sp009ipy69q87nh5idswcy561g8yps2a-python3.14-types-aiobotocore-3.8.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.types-aiobotocore
- python314Packages.types-aiobotocore

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.types-aiobotocore
- python314Packages.types-aiobotocore

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.types-aiobotocore
- python314Packages.types-aiobotocore
