From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: 0.6.4 -> 0.9.0
Date: Tue, 21 Jul 2026 06:07:45 +0000
Message-ID: <531635.c5030710433@nixpkgs.nixlore.dev>
In-Reply-To: <531635@nixpkgs.nixlore.dev>
References: <531635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531635#issuecomment-5030710433
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 531635`
Commit: [`ccc306cc0f97d353cd2c1b4edd77e1eb87198b01`](https://github.com/NixOS/nixpkgs/commit/ccc306cc0f97d353cd2c1b4edd77e1eb87198b01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccc306cc0f97d353cd2c1b4edd77e1eb87198b01..pull/531635/head))
Merge: [`30b2785dcc43d2c45c2cfc1c12afb35b5d0ebde5`](https://github.com/NixOS/nixpkgs/commit/30b2785dcc43d2c45c2cfc1c12afb35b5d0ebde5)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/29805804776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/725ply2gkz4am176940gw243n0pxb15z-gotip-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pr8n2ym4b91z8p32167mp5bdg3as2gyl-gotip-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/srfjiw2jgpqxpfy0i909ix9jb5zx9pid-gotip-0.9.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gotip

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gotip

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- gotip
