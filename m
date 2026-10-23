From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandown: 1.1.0 -> 1.1.1
Date: Fri, 23 Oct 2026 03:21:39 +0000
Message-ID: <559026.c6356590497@nixpkgs.nixlore.dev>
In-Reply-To: <559026@nixpkgs.nixlore.dev>
References: <559026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559026#issuecomment-6356590497
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559026`
Commit: [`6c83f370a4fddce8e45d062ea81040493b5bcaab`](https://github.com/NixOS/nixpkgs/commit/6c83f370a4fddce8e45d062ea81040493b5bcaab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c83f370a4fddce8e45d062ea81040493b5bcaab..pull/559026/head))
Merge: [`b38dd448e6a5c8bf5c79953bf3dd5a74a5a144ae`](https://github.com/NixOS/nixpkgs/commit/b38dd448e6a5c8bf5c79953bf3dd5a74a5a144ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39890956578/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ghjnqapmg7fgk3mi6ng6hqc903abygq4-buildah-1.45.2-man \
  /nix/store/fr9zzxqwapl5dr8zndj2izlbdjk1nnf0-python3.14-ansible-builder-3.1.1 \
  /nix/store/i6dyjal153fik454bqlwm7pigh7070vm-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/wirvz4g0ji9vns1ck4zir4y7x28hmydv-krunvm-0.2.6 \
  /nix/store/vcv6p5qzll7pklylxrvbkwanpap1phwx-mandown-1.1.1 \
  /nix/store/rrz99sjs437ri9s3gp8bc6c5959jrh79-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/z5xb6p998gf9j31cxjbcxj96xaf5zx9w-python3.13-ansible-builder-3.1.1 \
  /nix/store/q2dknd3vfychaal9kdxa143hhrbigfc3-buildah-wrapper-1.45.2 \
  /nix/store/y4ymk1n31ylnjp2cfdk4sa8w6zb3mqa9-ansible-navigator-26.9.0-dist \
  /nix/store/rj235xxdlzkxad9nr18l0ssmp52wp5cg-podman-5.8.9 \
  /nix/store/d8624rps6bsxqbhf8xhfglkn6g5sfij8-ramalama-0.25.0 \
  /nix/store/7z5i1jlp9f2r3kz9akzhgz5z6yyl500g-podman-5.8.9-man \
  /nix/store/1b1v85djfa3ad480k0a0ksqyzz3r4hix-podman-desktop-1.29.3 \
  /nix/store/f1il97c0pqqi5dznfqy7mbchhd337x74-ramalama-0.25.0-dist \
  /nix/store/7c7wyrcr6rdl7jrzy6qkhbsy5jbyiian-snouty-0.8.0 \
  /nix/store/xm3drjv6p0s2ngaiwbrmxd0nxxqpwzvs-apx-2.4.5 \
  /nix/store/adx9xxw1gcb66vs4sx52zi28w0vbim4c-python3.14-ansible-builder-3.1.1 \
  /nix/store/f52f80y57gdp0pxrlppi7ln8vijaysr5-out-of-tree-2.1.1 \
  /nix/store/mx0q84cqdcx3inz56k99xpgiind6953b-ansible-navigator-26.9.0 \
  /nix/store/84syik1qn98svq2nwpfywrzlmrmh92wm-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/5qmyvjl5df6n3qr3dl4mnx37vsqd6g4f-apx-gui-1.1.0 \
  /nix/store/7zv4b0cqlaqcf21rq5dvljlpq5wxsk0y-netavark-1.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfi4jayc7lb2siza1hfkg9fazwnizj86-out-of-tree-2.1.1 \
  /nix/store/zs7bgizx07407fbsc70g76099n2vbr45-ansible-navigator-26.9.0-dist \
  /nix/store/x5nd58wipdv6y9naaivvvi0rm4fmrkd7-podman-desktop-1.29.3 \
  /nix/store/angc28bjngwlfsrn2dyvk2bzs9l839fj-python3.14-ansible-builder-3.1.1 \
  /nix/store/dcq4jpbmyanvdazgr1dkw8lvpr0qjln2-python3.13-ansible-builder-3.1.1 \
  /nix/store/mck0ch22qbpaflj06a2wfah8a5py3pq5-buildah-1.45.2-man \
  /nix/store/ca8kh6v1rabx7379fh2rxirva87pzjxw-podman-5.8.9-man \
  /nix/store/lrsbpr75b6qm1qwx7alfh7am6x5x0nb7-ansible-navigator-26.9.0 \
  /nix/store/ngc8rgklwzxsa6hz64kzgpcvi88y76v3-python3.14-ansible-builder-3.1.1 \
  /nix/store/xhn6yxlh33dbpaakim9w07rpyb3g8rac-netavark-1.17.2 \
  /nix/store/rghqs5g21cm7lylbsadcf5yavbs609y1-ramalama-0.25.0-dist \
  /nix/store/22n2lnydkd8fi151bcrypbdb1v5q08dn-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/jirgzgwarsy8kgcp22nah6s6bai1391c-snouty-0.8.0 \
  /nix/store/wk2sgvsls5qzw5108y9k1fdv0siiqznm-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/mcjaj0dgyiqhlanhdgws309kbjpc5r59-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/03yh4al1bdks4vhmha3zdwxa5d1qg63j-mandown-1.1.1 \
  /nix/store/fmcyg1lys4q3wxlc6drkb0mp3f15y5al-buildah-wrapper-1.45.2 \
  /nix/store/b00n78g590k0ipakyll8dimr2snh2rxi-apx-gui-1.1.0 \
  /nix/store/2x4qd830asv0q3wfrnwwslcrlcrhk6iy-krunvm-0.2.6 \
  /nix/store/sgk5h4xajl2wxr4fjqpdflki5mnmikm6-apx-2.4.5 \
  /nix/store/anynh1pw1mgbhdskw0b71m9q7d6ad2x4-ramalama-0.25.0 \
  /nix/store/g0xrnsblipx4a9akipnj0d75him1hcix-podman-5.8.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6nnpdv02ff1idmryp3rr7l761fgqiqh5-mandown-1.1.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- glances
- sh4d0wup

  :white_check_mark: 15 packages built:

- apx
- ansible-builder
- buildah
- ansible-navigator
- apx-gui
- mandown
- netavark
- krunvm
- podman
- out-of-tree
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- snouty
- ramalama
- podman-desktop

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- sh4d0wup

  :white_check_mark: 15 packages built:

- apx
- ansible-builder
- buildah
- apx-gui
- krunvm
- mandown
- netavark
- ansible-navigator
- podman
- out-of-tree
- python314Packages.ansible-builder
- python313Packages.ansible-builder
- snouty
- ramalama
- podman-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mandown
