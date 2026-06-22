From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kvrocks: 2.15.0 -> 2.16.0
Date: Mon, 22 Jun 2026 06:22:19 +0000
Message-ID: <534139.c4765480739@nixpkgs.nixlore.dev>
In-Reply-To: <534139@nixpkgs.nixlore.dev>
References: <534139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534139#issuecomment-4765480739
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534139`
Commit: [`f6526ce18135eb0afa2e84d60bd2ccc908d77949`](https://github.com/NixOS/nixpkgs/commit/f6526ce18135eb0afa2e84d60bd2ccc908d77949) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6526ce18135eb0afa2e84d60bd2ccc908d77949..pull/534139/head))
Merge: [`3b0a3cab21fbf0fa9ad0177ff36095ff7d1ac3d3`](https://github.com/NixOS/nixpkgs/commit/3b0a3cab21fbf0fa9ad0177ff36095ff7d1ac3d3)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27932986324/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/0av03rd8gzaab5bi5qkhf64g2a4fdzgc-prometheus-kvrocks-exporter-1.0.9 \
  /nix/store/fz86kf8bzc8j3n9yaddn6yfcxyia4w46-kvrocks-2.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yjdmwv1fws8rjmx1ibpxs7f836jccrvz-kvrocks-2.16.0 \
  /nix/store/jgsc40p5bzf64agrl04pn0n56lsm1017-prometheus-kvrocks-exporter-1.0.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/y8ymdy17r85z7dha6q84kvdbj18rb4an-prometheus-kvrocks-exporter-1.0.9 \
  /nix/store/xjjxjlb1zjd21gsass7vc55d11qilkc8-kvrocks-2.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- kvrocks
- prometheus-kvrocks-exporter
