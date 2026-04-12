From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: init split-tabs
Date: Sun, 12 Apr 2026 06:31:24 +0000
Message-ID: <508742.c4230919122@nixpkgs.nixlore.dev>
In-Reply-To: <508742@nixpkgs.nixlore.dev>
References: <508742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508742#issuecomment-4230919122
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508742`
Commit: [`65e12b960f55a16c1121d77cb00d01f077bfe560`](https://github.com/NixOS/nixpkgs/commit/65e12b960f55a16c1121d77cb00d01f077bfe560) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65e12b960f55a16c1121d77cb00d01f077bfe560..pull/508742/head))
Merge: [`fecbccc9add4e94e5c5578396bb696ee9ff53c4e`](https://github.com/NixOS/nixpkgs/commit/fecbccc9add4e94e5c5578396bb696ee9ff53c4e)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24300450209

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508742-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5szlzcs65mb7kfy1118rjrn9cahkr8sz-split-tabs.yazi-0-unstable-2026-04-09
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508742-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/rkhqx0xgkq1rpajm7ag4vqx87vzgnkz0-split-tabs.yazi-0-unstable-2026-04-09
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508742-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ckd759f4yg463jrbd42ay1kc8kgv44r6-split-tabs.yazi-0-unstable-2026-04-09
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508742-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/6lb9alcd5npjjr723xnj9xpsmy36992y-split-tabs.yazi-0-unstable-2026-04-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.split-tabs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.split-tabs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.split-tabs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.split-tabs
