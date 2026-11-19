From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headsetcontrol: 4.2.0 -> 4.3.0
Date: Thu, 19 Nov 2026 01:00:14 +0000
Message-ID: <589287.c6996363475@nixpkgs.nixlore.dev>
In-Reply-To: <589287@nixpkgs.nixlore.dev>
References: <589287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589287#issuecomment-6996363475
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589287`
Commit: [`3c06a6e21e11a8d52db33063948d5e43edf8dcb8`](https://github.com/NixOS/nixpkgs/commit/3c06a6e21e11a8d52db33063948d5e43edf8dcb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c06a6e21e11a8d52db33063948d5e43edf8dcb8..pull/589287/head))
Merge: [`0427ad14482d02eac69e0ec0c2b3b0ec42dcc5cd`](https://github.com/NixOS/nixpkgs/commit/0427ad14482d02eac69e0ec0c2b3b0ec42dcc5cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44430912355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yijl0q9xh15p1sv5al8dss8m2fg2nk3z-headset-charge-indicator-2021-08-15 \
  /nix/store/bkxaq5080g8l33fxk9hzal9bq8zdlb1z-headsetcontrol-4.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rb13k37qppy5dh8iif5aq4xf72y71n4-headsetcontrol-4.3.0 \
  /nix/store/pzdgxcfb6xiqbc2vrml0hrniygk1lgz8-headset-charge-indicator-2021-08-15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvchbcw91n3944rda1kmkbz1389fvh1x-headsetcontrol-4.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- headsetcontrol
- headset-charge-indicator

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- headsetcontrol
- headset-charge-indicator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- headsetcontrol
