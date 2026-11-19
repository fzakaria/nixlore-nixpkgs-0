From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages.canary: 2026.2.3.3 -> 2026.3.1.1
Date: Thu, 19 Nov 2026 00:26:59 +0000
Message-ID: <589895.c6995772084@nixpkgs.nixlore.dev>
In-Reply-To: <589895@nixpkgs.nixlore.dev>
References: <589895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589895#issuecomment-6995772084
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589895`
Commit: [`e8c5ec077cf67e5447054f6ed26f998f787876ec`](https://github.com/NixOS/nixpkgs/commit/e8c5ec077cf67e5447054f6ed26f998f787876ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8c5ec077cf67e5447054f6ed26f998f787876ec..pull/589895/head))
Merge: [`938f450017e44ed9f1acab67aaa98590cc1cae30`](https://github.com/NixOS/nixpkgs/commit/938f450017e44ed9f1acab67aaa98590cc1cae30)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44424745809/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njawnm5k4axyw1yp69z7q2laglqhlml0-android-studio-dev-2026.3.1.1 \
  /nix/store/gcsfv242d3y6mldj9rlnlzr8vyj5qy7p-android-studio-canary-2026.3.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymfp34vil8jvakb2xpmax1zk9p3xk77n-android-studio-dev-2026.3.1.1 \
  /nix/store/g2d90w11kwla0ypx0sz41bmv6m8vpd4g-android-studio-canary-2026.3.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- androidStudioPackages.canary
- androidStudioPackages.dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- androidStudioPackages.canary
- androidStudioPackages.dev
