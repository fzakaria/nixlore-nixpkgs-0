From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dput-ng: 1.46 -> 1.48
Date: Tue, 03 Nov 2026 05:25:33 +0000
Message-ID: <581293.c6596188293@nixpkgs.nixlore.dev>
In-Reply-To: <581293@nixpkgs.nixlore.dev>
References: <581293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581293#issuecomment-6596188293
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581293`
Commit: [`12b45335671f2184838f7d5f94f80a3ebc7e9934`](https://github.com/NixOS/nixpkgs/commit/12b45335671f2184838f7d5f94f80a3ebc7e9934) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12b45335671f2184838f7d5f94f80a3ebc7e9934..pull/581293/head))
Merge: [`8e80eacd1bde7d96b4e4eb1f4f4a2b04719a3c6b`](https://github.com/NixOS/nixpkgs/commit/8e80eacd1bde7d96b4e4eb1f4f4a2b04719a3c6b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583627121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9r2885185a6dwvvslv3jcp2inn4lx3cs-dput-ng-1.47 \
  /nix/store/89xsc2b6plfcp5i9h6m6aqkvl4n9n0hk-dput-ng-1.47-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m1nnynk903pac1qd4kmx0cr45dh849pj-dput-ng-1.47 \
  /nix/store/6j1zbwkwhmcbaimb3xwhzcxf9x77ywpj-dput-ng-1.47-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dput-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dput-ng
