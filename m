From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: 0.17.4 -> 0.17.6
Date: Tue, 03 Nov 2026 05:58:14 +0000
Message-ID: <580964.c6596612352@nixpkgs.nixlore.dev>
In-Reply-To: <580964@nixpkgs.nixlore.dev>
References: <580964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580964#issuecomment-6596612352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580964`
Commit: [`8611389de3231d8cc924e4039763910d352161bf`](https://github.com/NixOS/nixpkgs/commit/8611389de3231d8cc924e4039763910d352161bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8611389de3231d8cc924e4039763910d352161bf..pull/580964/head))
Merge: [`b162e3fa9f47ce5a2c90d088e83bc703ad2ea6fc`](https://github.com/NixOS/nixpkgs/commit/b162e3fa9f47ce5a2c90d088e83bc703ad2ea6fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41586534891/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j0s56b6xbfahjpii0v7xp6i5xq4jlzg7-sentry-native-0.17.5 \
  /nix/store/v08j9688nhfair2g3z1cj5ma69c9pxks-protonmail-bridge-gui-3.27.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dz4yfm1ywj3ii5pgkbbpzwdhh7j7qyab-sentry-native-0.17.5 \
  /nix/store/pjiclbvgk6ibrd4ssm5vqrix6pdkndri-protonmail-bridge-gui-3.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sentry-native
- protonmail-bridge-gui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sentry-native
- protonmail-bridge-gui
