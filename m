From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.fcitx5-configtool: 5.1.16 -> 5.1.17
Date: Sun, 29 Nov 2026 00:17:29 +0000
Message-ID: <594573.c7248009772@nixpkgs.nixlore.dev>
In-Reply-To: <594573@nixpkgs.nixlore.dev>
References: <594573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594573#issuecomment-7248009772
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594573`
Commit: [`c013efa696842816d46590aaca4993b906e1b89c`](https://github.com/NixOS/nixpkgs/commit/c013efa696842816d46590aaca4993b906e1b89c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c013efa696842816d46590aaca4993b906e1b89c..pull/594573/head))
Merge: [`35bc4837727c042c46fb1950ef7c8b1a04549db5`](https://github.com/NixOS/nixpkgs/commit/35bc4837727c042c46fb1950ef7c8b1a04549db5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205341912/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2w9y951473ysd0axpvry86a16jg6l2yy-fcitx5-with-addons-5.1.23 \
  /nix/store/7y031wpxi717jgkdcm3c6fq72sjx3wwm-fcitx5-configtool-5.1.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nqydm85r657v63kv264j3mi5yvfs8dy-fcitx5-with-addons-5.1.23 \
  /nix/store/0p8br9j5r93xkc9rx7b0z77ar8bs1b2q-fcitx5-configtool-5.1.17
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- qt6Packages.fcitx5-configtool (kdePackages.fcitx5-configtool)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
