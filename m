From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: 1.0.99 -> 1.0.100
Date: Wed, 18 Nov 2026 20:01:54 +0000
Message-ID: <589977.c6990017130@nixpkgs.nixlore.dev>
In-Reply-To: <589977@nixpkgs.nixlore.dev>
References: <589977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589977#issuecomment-6990017130
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589977`
Commit: [`e90a812bbcbc3eab66dc317dc02d4a73fd583e4e`](https://github.com/NixOS/nixpkgs/commit/e90a812bbcbc3eab66dc317dc02d4a73fd583e4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e90a812bbcbc3eab66dc317dc02d4a73fd583e4e..pull/589977/head))
Merge: [`b498b07a4a0e92a5838b8f5b4dd23de0b99ecbf0`](https://github.com/NixOS/nixpkgs/commit/b498b07a4a0e92a5838b8f5b4dd23de0b99ecbf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44367870043/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sin5xjnnpjpsvmwvwdlhbrlm29i81054-lark-cli-1.0.100
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cx04hfgj6b6ivkzcjj5wi79k417knl16-lark-cli-1.0.100
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73gmfh43xsxm8vw74h9afar2c7pg3mlr-lark-cli-1.0.100
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lark-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lark-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lark-cli
