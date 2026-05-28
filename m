From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.{keep-preferences, piper}: updates
Date: Thu, 28 May 2026 18:49:38 +0000
Message-ID: <525277.c4567228813@nixpkgs.nixlore.dev>
In-Reply-To: <525277@nixpkgs.nixlore.dev>
References: <525277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525277#issuecomment-4567228813
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525277`
Commit: [`697158f123906f87e203085b0e2d76ee9e761715`](https://github.com/NixOS/nixpkgs/commit/697158f123906f87e203085b0e2d76ee9e761715) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/697158f123906f87e203085b0e2d76ee9e761715..pull/525277/head))
Merge: [`073a143541698e4c4b1d33a42af2c63b17f80f09`](https://github.com/NixOS/nixpkgs/commit/073a143541698e4c4b1d33a42af2c63b17f80f09)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/26595047484

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525277-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cijairqbsms4i3261rf0jwi592pf7jvi-keep-preferences.yazi-0-unstable-2026-05-25 \
  /nix/store/ksq5xclc0xxil3qwm4a2z2llmjc5w0cn-piper.yazi-0-unstable-2026-05-26
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525277-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mlb1zd1w6g44gvajgh3rvc71ah893ppp-keep-preferences.yazi-0-unstable-2026-05-25 \
  /nix/store/3bqcz8nvpb08kg90ai85cmadc0x021mc-piper.yazi-0-unstable-2026-05-26
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525277-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/r17dy41sm0kzsknpyz3yr57l8y4fwkla-keep-preferences.yazi-0-unstable-2026-05-25 \
  /nix/store/44g9rlyf8xmrpa0x893yi2bi609185yc-piper.yazi-0-unstable-2026-05-26
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525277-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/dpxcpca9z97548cc0jbq9xfrxhh6nk32-keep-preferences.yazi-0-unstable-2026-05-25 \
  /nix/store/7a03hhnk3vdwafscps2cdsimbsfmi81h-piper.yazi-0-unstable-2026-05-26
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.keep-preferences
- yaziPlugins.piper

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.keep-preferences
- yaziPlugins.piper

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.keep-preferences
- yaziPlugins.piper

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.keep-preferences
- yaziPlugins.piper
