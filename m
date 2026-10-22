From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: 0.68.0 -> 0.75.0
Date: Thu, 22 Oct 2026 01:40:08 +0000
Message-ID: <566826.c6330606522@nixpkgs.nixlore.dev>
In-Reply-To: <566826@nixpkgs.nixlore.dev>
References: <566826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566826#issuecomment-6330606522
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566826`
Commit: [`0eb995d3e485c2018374a75aa2f7d58b1385a8c8`](https://github.com/NixOS/nixpkgs/commit/0eb995d3e485c2018374a75aa2f7d58b1385a8c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0eb995d3e485c2018374a75aa2f7d58b1385a8c8..pull/566826/head))
Merge: [`74bfb3402f36fb58fecfc8bd67b9f6db3d34cf05`](https://github.com/NixOS/nixpkgs/commit/74bfb3402f36fb58fecfc8bd67b9f6db3d34cf05)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39705676161/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ac0mfv7fd891y2h3h0i60dibkqz3dax-vscode-extension-oxc-oxc-vscode-1.63.0 \
  /nix/store/q1n2fx98inrcics99wiq9424wynsqm3w-oxfmt-0.73.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dymqw4k0fnria93lnb2wwrgkw32iy21k-vscode-extension-oxc-oxc-vscode-1.63.0 \
  /nix/store/2kc608yzmh27xpvdqncjbr8l79cm43yx-oxfmt-0.73.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3kznqj7vz39984nayvh2djahifhz1bg-vscode-extension-oxc-oxc-vscode-1.63.0 \
  /nix/store/mzmwlhxmhdvb6v0bwkpvnrc9nk2m26b2-oxfmt-0.73.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode
