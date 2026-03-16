From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Mon, 16 Mar 2026 06:18:28 +0000
Message-ID: <494568.c4065314443@nixpkgs.nixlore.dev>
In-Reply-To: <494568@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#issuecomment-4065314443
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494568`
Commit: [`d46dd8dc088c577354c31dbb81930fd586580680`](https://github.com/NixOS/nixpkgs/commit/d46dd8dc088c577354c31dbb81930fd586580680) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d46dd8dc088c577354c31dbb81930fd586580680..pull/494568/head))
Merge: [`2607ee1e4ea44f35cdaf3a9c39698551d3f6adb1`](https://github.com/NixOS/nixpkgs/commit/2607ee1e4ea44f35cdaf3a9c39698551d3f6adb1)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23129597221

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494568-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xf8afkkjmck4qjrhm76z20q1l2f9slq6-hat-trie-0.7.1 \
  /nix/store/ci8w9692vv4zizlx56hnfxk192nrs88d-kvrocks-2.15.0 \
  /nix/store/5qsh672n1f6k90xzllw8b16482sk93hk-kvrocks-test-hook \
  /nix/store/0b3c5a16rxkvyfd7hgw3sgqmc6glm5ac-kvrocks_exporter-1.0.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494568-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qngyxy1dx82icrpkl00zpr99c63iwxri-hat-trie-0.7.1 \
  /nix/store/79180nhvlnmmg4sgsh99a4cic3s1kliy-kvrocks-2.15.0 \
  /nix/store/8wfa9awxy1wla6zxd4vkh34pnbw4j4rn-kvrocks-test-hook \
  /nix/store/sv0y8gz4l8nfkcs51yda1xszdjbsnai8-kvrocks_exporter-1.0.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494568-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/zmkjxwq9nj15b0jfyycm7xa4nmiy322w-hat-trie-0.7.1 \
  /nix/store/n0309rwmzdvddag5hmnliam5iplyifh3-kvrocks-2.15.0 \
  /nix/store/n8r7x0izl31gh7722bkfg72i5prk536b-kvrocks-test-hook \
  /nix/store/9qa07fpdk9wy8k8g1bn7gxvnx9axy6h7-kvrocks_exporter-1.0.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494568-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/f6zdi1fvdpxmimg9pgvqjjsg47p3y91h-hat-trie-0.7.1 \
  /nix/store/qkdaymxpvy09n2h1yd8j7bfp7lq8a9kf-kvrocks-2.15.0 \
  /nix/store/8pgdmm470ngx7gkg13s8kv0yck1l2s86-kvrocks-test-hook \
  /nix/store/f8mapmk4wwr4x1d3lyz3mqs44ffz3c7j-kvrocks_exporter-1.0.8
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- hat-trie
- kvrocks
- kvrocksTestHook
- prometheus-kvrocks-exporter
