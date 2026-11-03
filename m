From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.052 -> 5.054
Date: Tue, 03 Nov 2026 08:39:54 +0000
Message-ID: <581737.c6599112862@nixpkgs.nixlore.dev>
In-Reply-To: <581737@nixpkgs.nixlore.dev>
References: <581737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581737#issuecomment-6599112862
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581737`
Commit: [`3a60adca6e20f0f9d8e1ee43307f863e80abae89`](https://github.com/NixOS/nixpkgs/commit/3a60adca6e20f0f9d8e1ee43307f863e80abae89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a60adca6e20f0f9d8e1ee43307f863e80abae89..pull/581737/head))
Merge: [`2afc838ecb76c79b5a8c3515d52981e295a19926`](https://github.com/NixOS/nixpkgs/commit/2afc838ecb76c79b5a8c3515d52981e295a19926)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41602255569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52ys42fb54ply9yaksppy0irw413k1zk-fusesoc-2.4.7 \
  /nix/store/fpwvzdjn1x6x8njis02l58l2jv4df4pq-librelane-3.0.17-dist \
  /nix/store/4d9n9d4dhnzvd02j6xg444ribs7j08xz-librelane-3.0.17 \
  /nix/store/n5lgvsi9wwfl8a9835476rfk88k0rf4g-verilator-5.054 \
  /nix/store/cwsbzyl1rpr4m2d28ha6m9csl70j42pk-fusesoc-2.4.7-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/688sj10hhx7h42cs2ppy4vv02l5qnr2l-librelane-3.0.17-dist \
  /nix/store/jq18vpkjvqkdsykqxi2zbqv9aydwd6h5-librelane-3.0.17 \
  /nix/store/x4cz5m9r1im55id06spfyzqyc357vfr9-fusesoc-2.4.7 \
  /nix/store/k4shf3k1j42qwhfnd6inccbd2h5y2bpd-verilator-5.054 \
  /nix/store/3v2r8snvynbrrr4gj6vws53ccfmhq8bz-fusesoc-2.4.7-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hal-hardware-analyzer
- veridian

  :white_check_mark: 3 packages built:

- fusesoc
- verilator
- librelane

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- hal-hardware-analyzer
- veridian

  :white_check_mark: 3 packages built:

- fusesoc
- verilator
- librelane

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- fusesoc
- hal-hardware-analyzer
- verilator
