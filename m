From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.fcitx5-skk-qt: 5.1.11 -> 5.1.12
Date: Sun, 29 Nov 2026 00:16:25 +0000
Message-ID: <594572.c7247997509@nixpkgs.nixlore.dev>
In-Reply-To: <594572@nixpkgs.nixlore.dev>
References: <594572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594572#issuecomment-7247997509
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594572`
Commit: [`56558b69e3779023823151b3c1b6d73c4b625271`](https://github.com/NixOS/nixpkgs/commit/56558b69e3779023823151b3c1b6d73c4b625271) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56558b69e3779023823151b3c1b6d73c4b625271..pull/594572/head))
Merge: [`cee59aa6ecfe6dea0b5cd7f3e78f856ca77116ab`](https://github.com/NixOS/nixpkgs/commit/cee59aa6ecfe6dea0b5cd7f3e78f856ca77116ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205392217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p90618wbxb92rff68ms3ikqv2jm7bj2b-fcitx5-skk-5.1.12 \
  /nix/store/qm29rvlz79rdpk4gazm44dab9lh865ix-fcitx5-skk-5.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0kms2ig8bqx64597vhmh3bl9ry77bv01-fcitx5-skk-5.1.12 \
  /nix/store/ldry0j4xd585c49qmrxlxwf8mifqjkfn-fcitx5-skk-5.1.12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- fcitx5-skk

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fcitx5-skk
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
