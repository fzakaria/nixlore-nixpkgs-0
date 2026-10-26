From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 01:39:00 +0000
Message-ID: <578908.c6406319324@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6406319324
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578908`
Commit: [`5c4293f5c10ed93a6f703efe496ea758e31b0578`](https://github.com/NixOS/nixpkgs/commit/5c4293f5c10ed93a6f703efe496ea758e31b0578) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c4293f5c10ed93a6f703efe496ea758e31b0578..pull/578908/head))
Merge: [`69353ae51d47a795784283532fcad43d12db9e9c`](https://github.com/NixOS/nixpkgs/commit/69353ae51d47a795784283532fcad43d12db9e9c)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40234473321

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-578908-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/x7hpnmbncxraah2z6ag8706a878yhnim-blender-5.2.2 \
  /nix/store/4wq4lycf2fs0zli90bvcls19m1ixa07p-generic-sycl-components-unstable-2025-08-04 \
  /nix/store/54208965lc4wqbb7cilsaq1fsvir8hcq-intel-llvm-7.1.1 \
  /nix/store/mdllpkj60qydaxbfv9l1hdvh4m5idjr1-stdenv-linux \
  /nix/store/v3jk14jv727h3fzqnl0ny2p7s2609l2s-oneMath-0.9 \
  /nix/store/bv6ix01iydssb1j4qnr8adkd97sy2023-onedpl-2022.11.1 \
  /nix/store/76hq0mm5xjjib5qp0dl15qgp9yysvpa6-unified-memory-framework-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-578908-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/wrf4c0frkq925zfndpdhvfvf0b08y5sl-unified-memory-framework-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- blender-oneapi
- generic-sycl-components
- intel-llvm
- intelLlvmStdenv
- oneMath
- onedpl
- unified-memory-framework

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unified-memory-framework
