From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexusrpc: 1.4.0 -> 1.5.0
Date: Sat, 07 Nov 2026 08:59:08 +0000
Message-ID: <584137.c6704779935@nixpkgs.nixlore.dev>
In-Reply-To: <584137@nixpkgs.nixlore.dev>
References: <584137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584137#issuecomment-6704779935
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584137`
Commit: [`8d32808d6aea7de8ea52156088a4c2b2b0075e4b`](https://github.com/NixOS/nixpkgs/commit/8d32808d6aea7de8ea52156088a4c2b2b0075e4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d32808d6aea7de8ea52156088a4c2b2b0075e4b..pull/584137/head))
Merge: [`540784ddeb65297fbc8f6304692e35ffcadff521`](https://github.com/NixOS/nixpkgs/commit/540784ddeb65297fbc8f6304692e35ffcadff521)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42355543256/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/30gr1ip6jsgd55w0mcxfxal4384ag0ai-python3.14-nexus-rpc-1.5.0-dist \
  /nix/store/ajwlysh73lpg7w25a1mvia0pnwbgjhz0-python3.13-nexus-rpc-1.5.0 \
  /nix/store/0cz443niykqjbd6bg49s8ivaabkzqyw7-python3.14-nexus-rpc-1.5.0 \
  /nix/store/nanv11b8fgh4ahjvld5w932wa7a7j9b4-python3.13-nexus-rpc-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3rfswxd73h9y9i7qlk7mnbx81g5lcss-python3.13-nexus-rpc-1.5.0-dist \
  /nix/store/4v45fq5qs9pvb8nj1gdk1q08rzwlpxn0-python3.14-nexus-rpc-1.5.0-dist \
  /nix/store/mk93jbs3v44394vkgivvrhg0z91bgvc5-python3.14-nexus-rpc-1.5.0 \
  /nix/store/iaifidbvgygq96s2jv8c9cnwvdkl1d27-python3.13-nexus-rpc-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/prw356imllissr30br2hn0qh90kh2n69-python3.14-nexus-rpc-1.5.0 \
  /nix/store/90r1yr5z1bwwichi8q9vd8jp907y6bzd-python3.13-nexus-rpc-1.5.0 \
  /nix/store/apl4r0qiklmb45cxxlyicp5yd1fgg0jw-python3.13-nexus-rpc-1.5.0-dist \
  /nix/store/qwf31a48bqkwfwz26zizki8g573mlqqx-python3.14-nexus-rpc-1.5.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.temporalio
- python314Packages.temporalio

  :white_check_mark: 2 packages built:

- python314Packages.nexusrpc
- python313Packages.nexusrpc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.temporalio
- python314Packages.temporalio

  :white_check_mark: 2 packages built:

- python314Packages.nexusrpc
- python313Packages.nexusrpc

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.temporalio
- python314Packages.temporalio

  :white_check_mark: 2 packages built:

- python313Packages.nexusrpc
- python314Packages.nexusrpc
