From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsoncons: 1.8.1 -> 1.9.0
Date: Mon, 10 Aug 2026 15:19:23 +0000
Message-ID: <550324.c5242260803@nixpkgs.nixlore.dev>
In-Reply-To: <550324@nixpkgs.nixlore.dev>
References: <550324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550324#issuecomment-5242260803
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550324`
Commit: [`0bc573d060ead03364153830fa82624038d95380`](https://github.com/NixOS/nixpkgs/commit/0bc573d060ead03364153830fa82624038d95380) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bc573d060ead03364153830fa82624038d95380..pull/550324/head))
Merge: [`e506ae2ccee2db32ee2e2ef811c803326e959027`](https://github.com/NixOS/nixpkgs/commit/e506ae2ccee2db32ee2e2ef811c803326e959027)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/31398650788/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fhji5zx9h2aibh5rg559p76ncvid3j8s-kvrocks-2.16.0 \
  /nix/store/bmpc13kmyf9x7pjzm01wba42sxiy1aiy-bt-migrate-0-unstable-2025-05-31 \
  /nix/store/widd8g0qvvqqgd28n8v0k94rsdmgjdam-jsoncons-1.9.0 \
  /nix/store/4kri4qfndaaa87g3321v2jyaihrwq4h1-sail-riscv-0.12 \
  /nix/store/1cjjavdygvmq3xyigfwfqqgvpq1136wx-prometheus-kvrocks-exporter-1.0.9 \
  /nix/store/g9rx9f9anskvmvnfkf7l32h7al2jc2gk-irods-icommands-5.0.2 \
  /nix/store/4rxvpkm0ixzqivffhp9hdhvmd7zy85ps-irods-5.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b7nk2bdqz9jhvxypi33q7raxs0d8qd6j-irods-5.0.2 \
  /nix/store/2jcv5pxasdldhrqd8v42sng2kn7llrl1-bt-migrate-0-unstable-2025-05-31 \
  /nix/store/dfa9c8iqba03qd30fpjqp2mcjdqk1yrd-irods-icommands-5.0.2 \
  /nix/store/h14r4p37hlb7lwsvwmx05fp812hlpkck-prometheus-kvrocks-exporter-1.0.9 \
  /nix/store/4ng20zyqagh0lp6pkznf9ahcc9fymbx3-jsoncons-1.9.0 \
  /nix/store/9s7w9dvnckpfk5d5sl17fyyr7igmm0c2-kvrocks-2.16.0 \
  /nix/store/9h0l8dws9rg2245h895j1rmndhgv45m2-sail-riscv-0.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/6sss21d4nwpm4v6xc5m0r6sv51897hd4-prometheus-kvrocks-exporter-1.0.9 \
  /nix/store/6m5z594nwb8p4za4s1cmchm16s0qinlr-jsoncons-1.9.0 \
  /nix/store/0w5agibyk3018p33vcr2b63cwlhxr7zj-kvrocks-2.16.0 \
  /nix/store/xjp9z6jckz9mz12rkv2fnpxz1f55ckqf-bt-migrate-0-unstable-2025-05-31
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons
- kvrocks
- prometheus-kvrocks-exporter
- sail-riscv

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- bt-migrate
- irods
- irods-icommands
- jsoncons
- kvrocks
- prometheus-kvrocks-exporter
- sail-riscv

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sail-riscv

  :white_check_mark: 4 packages built:

- bt-migrate
- jsoncons
- kvrocks
- prometheus-kvrocks-exporter
