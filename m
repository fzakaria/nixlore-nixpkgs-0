From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tera: 0.1.0 -> 0.1.2
Date: Tue, 03 Nov 2026 07:56:21 +0000
Message-ID: <581883.c6598370345@nixpkgs.nixlore.dev>
In-Reply-To: <581883@nixpkgs.nixlore.dev>
References: <581883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581883#issuecomment-6598370345
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581883`
Commit: [`1c28e274b5fc5081f851b4c343d836ca9128bdf1`](https://github.com/NixOS/nixpkgs/commit/1c28e274b5fc5081f851b4c343d836ca9128bdf1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c28e274b5fc5081f851b4c343d836ca9128bdf1..pull/581883/head))
Merge: [`3e16d6a2265b07be8b4f0a689634a809bd4bf03c`](https://github.com/NixOS/nixpkgs/commit/3e16d6a2265b07be8b4f0a689634a809bd4bf03c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41596471210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y5vmj8dyfsqpr37yvcr9lb2wm9zibacf-python3.14-tree-sitter-tera-0.1.2-dist \
  /nix/store/k7dysfn6wgsql0b15gim59vqlschmn7w-diffsitter-0.8.4 \
  /nix/store/9rp07x3zii7s8pz811lry5pgdb9k0sn6-steelix-0-unstable-2026-10-22 \
  /nix/store/qv6ihknk10lvr664y8abfdlfxym62y27-python3.13-tree-sitter-tera-0.1.2 \
  /nix/store/ay739qlgmgqg3c548ymp2544csb2vblc-evil-helix-20250915 \
  /nix/store/gvkm0g33vfv6f4vpryml9snxq6yixfjj-tree-sitter-tera-0.1.2 \
  /nix/store/nm4i4xs0qlj2xzxs3qljjf0hkz91193f-helix-25.07.1 \
  /nix/store/gwpsk78wf07jw4q80jkw88z0asm01rfj-python3.13-tree-sitter-tera-0.1.2-dist \
  /nix/store/808mrvcpymjhixb6y1vfg1ig7vyi17z0-python3.14-tree-sitter-tera-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9a20qix0b8f2s77xwqh9c7q1bhwgwzz-python3.14-tree-sitter-tera-0.1.2-dist \
  /nix/store/1pj41y6wzimpmvch1v2z5bpr2m1fmxw8-steelix-0-unstable-2026-10-22 \
  /nix/store/6i6cwgciy729f0nyx39v1iyyk0b9drrx-tree-sitter-tera-0.1.2 \
  /nix/store/7pd9lry7gyqy4cqv31hhpmq5mrlmyac7-evil-helix-20250915 \
  /nix/store/ihsrrb61kkpnrjs5rkxx62yw4lnzixls-python3.14-tree-sitter-tera-0.1.2 \
  /nix/store/2w25s1wzlqv9gzr7lqcnjl03ywk8r3n5-python3.13-tree-sitter-tera-0.1.2-dist \
  /nix/store/g4ndrz8mx49xzwr0g24szhwgjgrlgcda-python3.13-tree-sitter-tera-0.1.2 \
  /nix/store/v7kgnsc0j7p3gyqannljfvncx5z2jjnv-helix-25.07.1 \
  /nix/store/kg4kfgd4l1bm6dfsvq82fa0p7f0d8l3q-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3glch2rc0vxalq5474gr3m86cvmzczkd-helix-25.07.1 \
  /nix/store/i78nb8drh9nh5d4l6s11dq0nz6mqxh9h-steelix-0-unstable-2026-10-22 \
  /nix/store/m5jbmycsh6wckzhqwplfigmm2fribp81-evil-helix-20250915 \
  /nix/store/4n8yynxf6f4rikjdv4w6z86gkcv02z88-python3.14-tree-sitter-tera-0.1.2-dist \
  /nix/store/f5xrfvy3wfc33ds39rnkbfcbspypavwz-diffsitter-0.8.4 \
  /nix/store/dlg6973yb95xvbhf0vl4gzv0z2gh1m4w-python3.13-tree-sitter-tera-0.1.2-dist \
  /nix/store/qjk95c28qw5gavbpf1636ni3incax1rf-python3.14-tree-sitter-tera-0.1.2 \
  /nix/store/0dx8n2bqzpc5a5z113qmk3x89yn1alyy-tree-sitter-tera-0.1.2 \
  /nix/store/z4injy2wa3l65kzz3argxvv0f8pkdcpm-python3.13-tree-sitter-tera-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-tera
- python313Packages.tree-sitter-grammars.tree-sitter-tera
- python314Packages.tree-sitter-grammars.tree-sitter-tera

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tera
- python313Packages.tree-sitter-grammars.tree-sitter-tera
- python314Packages.tree-sitter-grammars.tree-sitter-tera

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-tera
- python314Packages.tree-sitter-grammars.tree-sitter-tera
- steelix
- tree-sitter-grammars.tree-sitter-tera
