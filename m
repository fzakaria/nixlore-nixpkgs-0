From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] glitchtip: add missing pyyaml dependency
Date: Tue, 26 Aug 2025 12:02:18 +0000
Message-ID: <437091.c3223894226@nixpkgs.nixlore.dev>
In-Reply-To: <437091@nixpkgs.nixlore.dev>
References: <437091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437091#issuecomment-3223894226
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437091 -a glitchtip.tests`
Commit: [`04e1b71986e5a774d53bd7a7d63d2dfb783e542c`](https://github.com/NixOS/nixpkgs/commit/04e1b71986e5a774d53bd7a7d63d2dfb783e542c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04e1b71986e5a774d53bd7a7d63d2dfb783e542c..pull/437091/head))
Merge: [`b4ea6c9e6eb71fa1cf2187dbe10f6b0f5a859371`](https://github.com/NixOS/nixpkgs/commit/b4ea6c9e6eb71fa1cf2187dbe10f6b0f5a859371)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17237233787

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437091-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3hkv05xa9611pbi9kfa36zci03fl3c2d-glitchtip-4.2.10 \
  /nix/store/81yhkd9nsghga4rh6sv634kxjbp73cqg-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437091-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rgw3ag42mcx3pnki3p6fcvlp566lqlvr-glitchtip-4.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- glitchtip
- glitchtip.tests.glitchtip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glitchtip

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip
