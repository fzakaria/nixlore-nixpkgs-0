From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squawk: 2.70.0 -> 2.72.0
Date: Wed, 11 Nov 2026 13:57:21 +0000
Message-ID: <585038.c6797773250@nixpkgs.nixlore.dev>
In-Reply-To: <585038@nixpkgs.nixlore.dev>
References: <585038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585038#issuecomment-6797773250
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585038`
Commit: [`441bb55752e92fb78c89ddba9bef1a07c5f711c3`](https://github.com/NixOS/nixpkgs/commit/441bb55752e92fb78c89ddba9bef1a07c5f711c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/441bb55752e92fb78c89ddba9bef1a07c5f711c3..pull/585038/head))
Merge: [`9551a97884e53678c877ed443af91b6c3a121579`](https://github.com/NixOS/nixpkgs/commit/9551a97884e53678c877ed443af91b6c3a121579)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43030005059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fx7brrl8r07m1ci40f3dabx7572zngdk-squawk-2.72.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5rc83w9g7dc7742g2w1yrqqzfzr5lng1-squawk-2.72.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3blp8j9p7whjp90y5hcrsnjdj220y43q-squawk-2.72.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- squawk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- squawk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- squawk
