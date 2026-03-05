From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.136.0 -> 1.137.0
Date: Thu, 05 Mar 2026 10:38:02 +0000
Message-ID: <495877.c4004101072@nixpkgs.nixlore.dev>
In-Reply-To: <495877@nixpkgs.nixlore.dev>
References: <495877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495877#issuecomment-4004101072
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495877`
Commit: [`cf0baf2a5c4eae2431b1e73937403a3b3a18e013`](https://github.com/NixOS/nixpkgs/commit/cf0baf2a5c4eae2431b1e73937403a3b3a18e013) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf0baf2a5c4eae2431b1e73937403a3b3a18e013..pull/495877/head))
Merge: [`1867bb3eb9f5adfed18b12ab767741ec1e931548`](https://github.com/NixOS/nixpkgs/commit/1867bb3eb9f5adfed18b12ab767741ec1e931548)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22713401714

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495877-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8nlkwjnpfmj48k9p2mhym560ibb3b4w6-VictoriaMetrics-1.137.0 \
  /nix/store/jyfjna0q9d57qq6pcdcpng6sqxr4ijlp-VictoriaMetrics-1.137.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495877-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5v7r7mq76vpf06rh1cx27panpb45cfmj-VictoriaMetrics-1.137.0 \
  /nix/store/ff5n5bxfndjxc8fkmx1k7ryx4k4icxbk-VictoriaMetrics-1.137.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495877-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/w8mkpv7546p7y276bqkbd9y67gvsyiyr-VictoriaMetrics-1.137.0 \
  /nix/store/8hi2ymja46dzwqjmpj2vgsf8063m55v3-VictoriaMetrics-1.137.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495877-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gvj5awrfbn5mh8wkbjxfibjjlh3hfdca-VictoriaMetrics-1.137.0 \
  /nix/store/bn5f0if2h7a80llk0xxvsdaa4glkasgv-VictoriaMetrics-1.137.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- victoriametrics
- vmagent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- victoriametrics
- vmagent

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- victoriametrics
- vmagent

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- victoriametrics
- vmagent
