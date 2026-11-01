From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: fix typos and static build
Date: Sun, 01 Nov 2026 18:20:31 +0000
Message-ID: <581864.c6561982306@nixpkgs.nixlore.dev>
In-Reply-To: <581864@nixpkgs.nixlore.dev>
References: <581864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581864#issuecomment-6561982306
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581864 -a pkgsStatic.shadowsocks-libev -a nixosTests.shadowsocks.basic-libev -a nixosTests.shadowsocks.v2ray-plugin-libev`
Commit: [`5c0086dc5a4719b6a34a0974e0e61f28fcc8c3f6`](https://github.com/NixOS/nixpkgs/commit/5c0086dc5a4719b6a34a0974e0e61f28fcc8c3f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c0086dc5a4719b6a34a0974e0e61f28fcc8c3f6..pull/581864/head))
Merge: [`2b5a4672db8639ef0068aa571e08fd37ad07333a`](https://github.com/NixOS/nixpkgs/commit/2b5a4672db8639ef0068aa571e08fd37ad07333a)

Triggered by @hmenke (1903556)
Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/41335354675/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/vxpny26chl4bb9h9nw0qb3zfqn8i3583-vm-test-run-basic-libev \
  /nix/store/vhy9277mz8znhzy0kx49j6y752l378gk-shadowsocks-libev-static-x86_64-unknown-linux-musl-3.3.6 \
  /nix/store/rncf1s2h59y8lkqz6519gyv4pzrmvwmr-shadowsocks-libev-3.3.6 \
  /nix/store/az8z3q21rjii1x16qwjjy4bffqsrpk16-vm-test-run-v2ray-plugin-libev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/6vsw2li81wz1l506m5nf4s2nma029wfn-shadowsocks-libev-3.3.6 \
  /nix/store/77drzcvpifhgjhh3qjyyr40jl7m4y80w-shadowsocks-libev-static-aarch64-unknown-linux-musl-3.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/7scj0sz784xd5msyhcynbr7q49iiknq2-shadowsocks-libev-static-arm64-apple-darwin-3.3.6 \
  /nix/store/i987jw4y4087569qqswfpgxlbgw7g0kv-shadowsocks-libev-3.3.6
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- nixosTests.shadowsocks.v2ray-plugin-libev
- nixosTests.shadowsocks.basic-libev
:white_check_mark: 2 packages built:

- pkgsStatic.shadowsocks-libev
- shadowsocks-libev

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- pkgsStatic.shadowsocks-libev
- shadowsocks-libev
:grey_question: 2 packages not supported on this runner:

- nixosTests.shadowsocks.basic-libev
- nixosTests.shadowsocks.v2ray-plugin-libev

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- pkgsStatic.shadowsocks-libev
- shadowsocks-libev
:grey_question: 2 packages not supported on this runner:

- nixosTests.shadowsocks.basic-libev
- nixosTests.shadowsocks.v2ray-plugin-libev
