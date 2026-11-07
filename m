From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river-channel: 0.4.1 -> 0.5.2
Date: Sat, 07 Nov 2026 07:18:13 +0000
Message-ID: <583946.c6703830258@nixpkgs.nixlore.dev>
In-Reply-To: <583946@nixpkgs.nixlore.dev>
References: <583946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583946#issuecomment-6703830258
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583946`
Commit: [`f54dc8b6d1b50c055fbc6a33f1cf7f366c918af9`](https://github.com/NixOS/nixpkgs/commit/f54dc8b6d1b50c055fbc6a33f1cf7f366c918af9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f54dc8b6d1b50c055fbc6a33f1cf7f366c918af9..pull/583946/head))
Merge: [`bec15e16a78d05132259568b62d331260e73ef65`](https://github.com/NixOS/nixpkgs/commit/bec15e16a78d05132259568b62d331260e73ef65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350124344/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2yp11hnf20xsjxp1jmkv280gypjkrwnd-river-channel-0.5.2 \
  /nix/store/mq76fi9ffhwkp2awh72hlh7l4pn6ps5h-rhine-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7a7vzd02hb2cr58qll9k7cc33d3fpp8w-rhine-0.4.1 \
  /nix/store/8i9wvkqls4wq5mp95zyyn9jyqmsljigk-river-channel-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- river-channel
- rhine

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- river-channel
- rhine
