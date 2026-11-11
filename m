From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-cli: 2.8.0 -> 2.11.2
Date: Wed, 11 Nov 2026 11:05:58 +0000
Message-ID: <586491.c6794147351@nixpkgs.nixlore.dev>
In-Reply-To: <586491@nixpkgs.nixlore.dev>
References: <586491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586491#issuecomment-6794147351
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586491`
Commit: [`8e5f7b884feee42a6ed680da5494e930ff7d3bfb`](https://github.com/NixOS/nixpkgs/commit/8e5f7b884feee42a6ed680da5494e930ff7d3bfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e5f7b884feee42a6ed680da5494e930ff7d3bfb..pull/586491/head))
Merge: [`1e6e4403c8c6210d6d0890e5b9c40a8fbea74c30`](https://github.com/NixOS/nixpkgs/commit/1e6e4403c8c6210d6d0890e5b9c40a8fbea74c30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008167050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/06iyq7ah6anx0b9cf3pxfyj6972pyqyp-svix-cli-2.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7sm1zy40xdzbni0msky17kwrwa25d8h-svix-cli-2.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbhakhyzxy2p3plbagmpkc300i02js61-svix-cli-2.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- svix-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- svix-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- svix-cli
