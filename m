From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Mon, 02 Mar 2026 04:05:18 +0000
Message-ID: <494568.c3981902024@nixpkgs.nixlore.dev>
In-Reply-To: <494568@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#issuecomment-3981902024
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494568`
Commit: [`8d629700e39b4ac595627da5540872aab82f8fe8`](https://github.com/NixOS/nixpkgs/commit/8d629700e39b4ac595627da5540872aab82f8fe8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d629700e39b4ac595627da5540872aab82f8fe8..pull/494568/head))
Merge: [`4d707de756d465c2cdde484f5fb228ae39df3ca5`](https://github.com/NixOS/nixpkgs/commit/4d707de756d465c2cdde484f5fb228ae39df3ca5)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22560463462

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
  /nix/store/z162wpfsr0fiagnjhz2pr7v1l4gip0s7-kvrocks-2.15.0 \
  /nix/store/j3yyi4axqn19f50r01qagcqs3fjc77ac-kvrocks-test-hook \
  /nix/store/hrkx1lrnsjy2y3ax59mnwwd5fdijmm13-kvrocks_exporter-1.0.8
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
  /nix/store/8wrk59vww2wqp720ngzij0dhgbldcmx3-kvrocks-2.15.0 \
  /nix/store/5yy6b17h4bcxl8vl7izcgv1gp5zns23d-kvrocks-test-hook \
  /nix/store/49s5vvpfdd3wll2yprxclax9vfbn5c9q-kvrocks_exporter-1.0.8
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
  /nix/store/77371x1dv0ahncdavr5cnc1s1dzizqp8-kvrocks-2.15.0 \
  /nix/store/mvgmb61qiw8pn1z1wkjq01w9jg0sb0c8-kvrocks-test-hook \
  /nix/store/aivsgwdw565kh0hvvidsqahvczwwrrqk-kvrocks_exporter-1.0.8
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
  /nix/store/06567r6dqxkqih7vw4924rjx8yqakrj2-kvrocks-2.15.0 \
  /nix/store/462nxiip1plpz5ccvlkr4lvd5azsy5ga-kvrocks-test-hook \
  /nix/store/qh7jzz2b90d438jrr7qbackgdmqj40xz-kvrocks_exporter-1.0.8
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
