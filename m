From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: 2.56.0 -> 2.57.0
Date: Fri, 30 Oct 2026 06:39:00 +0000
Message-ID: <580370.c6516648359@nixpkgs.nixlore.dev>
In-Reply-To: <580370@nixpkgs.nixlore.dev>
References: <580370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580370#issuecomment-6516648359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580370`
Commit: [`df9191ee506b2ecc34b6d1eb7505c2fa542ccb26`](https://github.com/NixOS/nixpkgs/commit/df9191ee506b2ecc34b6d1eb7505c2fa542ccb26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df9191ee506b2ecc34b6d1eb7505c2fa542ccb26..pull/580370/head))
Merge: [`246cf5ce2417c949c18ff6b1e8b206eb562738a3`](https://github.com/NixOS/nixpkgs/commit/246cf5ce2417c949c18ff6b1e8b206eb562738a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014627680/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbz1sznvi7krfpkkwjvlq1vkha4x2vk9-temporal-ui-server-2.57.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/my9f2r2fm8z4igjmwjiywad4jhw7w601-temporal-ui-server-2.57.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- temporal-ui-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- temporal-ui-server

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- temporal-ui-server
