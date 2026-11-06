From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxlint: 1.89.0 -> 1.91.0
Date: Fri, 06 Nov 2026 01:24:49 +0000
Message-ID: <583794.c6674136120@nixpkgs.nixlore.dev>
In-Reply-To: <583794@nixpkgs.nixlore.dev>
References: <583794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583794#issuecomment-6674136120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583794`
Commit: [`106b83162c884a80f53bc55a542c7bb3cfc54485`](https://github.com/NixOS/nixpkgs/commit/106b83162c884a80f53bc55a542c7bb3cfc54485) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/106b83162c884a80f53bc55a542c7bb3cfc54485..pull/583794/head))
Merge: [`4d3684a8506f9f524d216548836775b6c1749b17`](https://github.com/NixOS/nixpkgs/commit/4d3684a8506f9f524d216548836775b6c1749b17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140437283/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xank3rnxyig7avp0p3bdj5dh21awi3h4-oxlint-1.91.0 \
  /nix/store/wdv6crk0vnz4ns223njh9bpgbzh3y5lw-vscode-extension-oxc-oxc-vscode-1.64.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68kvi3zss3yll5g3wygknk11ssbfqjmv-oxlint-1.91.0 \
  /nix/store/d47k4l5s648v90gsiwmk3rbk0mbw16bp-vscode-extension-oxc-oxc-vscode-1.64.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- oxlint
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- oxlint
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- oxlint
- vscode-extensions.oxc.oxc-vscode
