From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 16.9.0 -> 17.0.0
Date: Sat, 07 Mar 2026 12:31:55 +0000
Message-ID: <497523.c4016378139@nixpkgs.nixlore.dev>
In-Reply-To: <497523@nixpkgs.nixlore.dev>
References: <497523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497523#issuecomment-4016378139
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497523`
Commit: [`13c3ea0f553fc3e391f845d96d3a7ee41ae02acb`](https://github.com/NixOS/nixpkgs/commit/13c3ea0f553fc3e391f845d96d3a7ee41ae02acb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13c3ea0f553fc3e391f845d96d3a7ee41ae02acb..pull/497523/head))
Merge: [`e056e3ba660972b9db80a465371cfd04ae177c1e`](https://github.com/NixOS/nixpkgs/commit/e056e3ba660972b9db80a465371cfd04ae177c1e)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22798932658

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497523-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/715xq0ray20a8s7c1mg7173p7lh9jjv2-topgrade-17.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497523-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8q3ra6ndk0sy7p7ss3d4j0806lpziq9g-topgrade-17.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497523-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/91rhxg1qgsj34iypha4dahbws4x7zckj-topgrade-17.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497523-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jpdi8vi4xka6gaxjzis9xs5v9jg8s9dg-topgrade-17.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
