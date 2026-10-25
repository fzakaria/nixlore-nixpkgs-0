From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Sun, 25 Oct 2026 19:52:26 +0000
Message-ID: <578908.c6402388688@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6402388688
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578908`
Commit: [`9512695b328cbc23e20e10474c1b859a8474521c`](https://github.com/NixOS/nixpkgs/commit/9512695b328cbc23e20e10474c1b859a8474521c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9512695b328cbc23e20e10474c1b859a8474521c..pull/578908/head))
Merge: [`c5ec83d92ba14e09638ab0bc2c5851ac14499cb4`](https://github.com/NixOS/nixpkgs/commit/c5ec83d92ba14e09638ab0bc2c5851ac14499cb4)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40216065892

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-578908-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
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

  :x: 6 packages failed to build:

- blender-oneapi
- generic-sycl-components
- intel-llvm
- intelLlvmStdenv
- oneMath
- onedpl

  :white_check_mark: 1 package built:

- unified-memory-framework

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unified-memory-framework
