From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tableauserverclient: 0.41 -> 0.42
Date: Sat, 31 Oct 2026 13:16:06 +0000
Message-ID: <487492.c6543847480@nixpkgs.nixlore.dev>
In-Reply-To: <487492@nixpkgs.nixlore.dev>
References: <487492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487492#issuecomment-6543847480
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 487492`
Commit: [`fd4201bbcab74935891f0c5aea27c707a2b89cdd`](https://github.com/NixOS/nixpkgs/commit/fd4201bbcab74935891f0c5aea27c707a2b89cdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd4201bbcab74935891f0c5aea27c707a2b89cdd..pull/487492/head))
Merge: [`183df4a0e7576ec53511d7bf6048d2e323b41ad3`](https://github.com/NixOS/nixpkgs/commit/183df4a0e7576ec53511d7bf6048d2e323b41ad3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41203159463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ci4jjk9kcwdc3x69fjl73ll6kypgw12h-python3.13-tabcmd-2.0.20-dist \
  /nix/store/2g5bidyyhb7bllhcliv0b2lgw9hf6d3b-python3.14-tabcmd-2.0.20 \
  /nix/store/hw8iamghks648az29c0pqpjdwx6d2gdr-python3.13-tabcmd-2.0.20 \
  /nix/store/nqa7lvg1l5rvaxczk9w201la57hxwr0f-python3.14-tableauserverclient-0.42 \
  /nix/store/dqfy85hb32lv8cglavlwc2yphp90skb7-python3.14-tableauserverclient-0.42-dist \
  /nix/store/avd8zibfphlrn29xaa9z2r6p7w2wm2pl-python3.13-tableauserverclient-0.42-dist \
  /nix/store/qkqjryafdcyrv3d53x0mkmn7l2apa2pc-python3.14-tabcmd-2.0.20-dist \
  /nix/store/xcbsi5vi2rg0d8xawifw42zcgk72ps5z-python3.13-tableauserverclient-0.42
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3df0c9bwbdjv9dw3sjqr45320818x2a-python3.13-tabcmd-2.0.20-dist \
  /nix/store/n31lzndg2vfsgv1ykx81hvr3870z8khr-python3.14-tabcmd-2.0.20 \
  /nix/store/xnwxyk2lxdgn2vm1mbvqx89payygby0a-python3.14-tableauserverclient-0.42 \
  /nix/store/j8453dm47nvn8kwxdd68yar3rjdkb66y-python3.14-tabcmd-2.0.20-dist \
  /nix/store/pyg1m7b8wvawyk3kfa59yjwfjv4wg659-python3.13-tableauserverclient-0.42-dist \
  /nix/store/dq7pi8m5s4j85vh3nlkwsbvy0qcd7jc5-python3.13-tabcmd-2.0.20 \
  /nix/store/2i1bnm2z9hiafs7bm7lfnzfsylpi3vh3-python3.13-tableauserverclient-0.42 \
  /nix/store/a4h58b3fdlh6258wnf1ggpisjc9cyfki-python3.14-tableauserverclient-0.42-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yxnrfwdjifdwc9nk56zr0dxd8cvgn433-python3.13-tabcmd-2.0.20 \
  /nix/store/pam1wnwq639jxxa9bkcrvmz3xy3idrd4-python3.13-tableauserverclient-0.42 \
  /nix/store/4iip4fvrrdy9mzlcq7f29zxj8lkclrmy-python3.14-tabcmd-2.0.20 \
  /nix/store/vgm2j5k7cr7m3b28han94yipdfw5r855-python3.14-tableauserverclient-0.42-dist \
  /nix/store/m7a4jqr5c36j8yb1kpl5py8gq20cn599-python3.13-tableauserverclient-0.42-dist \
  /nix/store/8i7qk0mvpq2mrljf4vjdz50rjvxy63hc-python3.14-tableauserverclient-0.42 \
  /nix/store/c8bj2x9g8zr1f2qjb5wa5imr5rpa27sg-python3.14-tabcmd-2.0.20-dist \
  /nix/store/knl1qv71vhbwkghrk0kyjw2jl5z4a9d7-python3.13-tabcmd-2.0.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.tabcmd
- python314Packages.tableauserverclient
- python313Packages.tableauserverclient
- python313Packages.tabcmd

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.tabcmd
- python314Packages.tableauserverclient
- python313Packages.tableauserverclient
- python313Packages.tabcmd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.tabcmd
- python313Packages.tableauserverclient
- python314Packages.tabcmd
- python314Packages.tableauserverclient
