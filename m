From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-libev: fix compilation with GCC 13
Date: Mon, 12 Oct 2026 07:42:52 +0000
Message-ID: <573017.c6119936287@nixpkgs.nixlore.dev>
In-Reply-To: <573017@nixpkgs.nixlore.dev>
References: <573017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573017#issuecomment-6119936287
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 573017 -a nixosTests.shadowsocks.basic-libev -a nixosTests.shadowsocks.v2ray-plugin-libev`
Commit: [`1e860404992e11283ba363a645ee129901e87e2b`](https://github.com/NixOS/nixpkgs/commit/1e860404992e11283ba363a645ee129901e87e2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e860404992e11283ba363a645ee129901e87e2b..pull/573017/head))
Merge: [`36ddfb1a81654063f3c7959b6e097f703c410d3f`](https://github.com/NixOS/nixpkgs/commit/36ddfb1a81654063f3c7959b6e097f703c410d3f)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/38218570811/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/ghcng9qkr729j6f3xgbincy4mmwija1c-vm-test-run-v2ray-plugin-libev \
  /nix/store/hz515yl2f0v95x8ys4zikbzmx4cpfkbn-vm-test-run-basic-libev \
  /nix/store/zpsjxixxi1rwrgxlpi79s36v7dcvjgys-shadowsocks-libev-3.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/vqrxcgikckxx4g3d06zj8zph5xwi7cr3-shadowsocks-libev-3.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/qmdnjnhwbfcm6z0iw6lkc47jqyd77cgc-shadowsocks-libev-3.3.6
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- nixosTests.shadowsocks.basic-libev
- nixosTests.shadowsocks.v2ray-plugin-libev
:white_check_mark: 1 package built:

- shadowsocks-libev

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- shadowsocks-libev
:grey_question: 2 packages not supported on this runner:

- nixosTests.shadowsocks.v2ray-plugin-libev
- nixosTests.shadowsocks.basic-libev

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- shadowsocks-libev
:grey_question: 2 packages not supported on this runner:

- nixosTests.shadowsocks.basic-libev
- nixosTests.shadowsocks.v2ray-plugin-libev
