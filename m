From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.86.0 -> 2.87.2
Date: Sun, 22 Feb 2026 18:35:54 +0000
Message-ID: <493028.c3941500573@nixpkgs.nixlore.dev>
In-Reply-To: <493028@nixpkgs.nixlore.dev>
References: <493028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493028#issuecomment-3941500573
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493028`
Commit: [`2d44cedc3a912dbc490afb1a5b108f50f98ae6e6`](https://github.com/NixOS/nixpkgs/commit/2d44cedc3a912dbc490afb1a5b108f50f98ae6e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d44cedc3a912dbc490afb1a5b108f50f98ae6e6..pull/493028/head))
Merge: [`0dba8f93f27f5d96207292fc83c934197a5543d4`](https://github.com/NixOS/nixpkgs/commit/0dba8f93f27f5d96207292fc83c934197a5543d4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22282742108

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493028-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wc41fprvl4i4968im22mi805j88y5k97-gh-contribs-0.10.1 \
  /nix/store/lpg7jxq37fw8n7gkiahilyjic2a4x2xj-gh-f-1.9.0 \
  /nix/store/8b4l0sc6j77m31lzki0bbw0x99lvw3vg-gh-notify-0-unstable-2024-08-01 \
  /nix/store/fq3hw7xk3kqj5a3b3blb4cv0kjvyxpr2-gh-signoff-0.2.1 \
  /nix/store/bhm6ydxkk0vjqqi76ykdsw36s3rr0rw9-gh-2.87.2 \
  /nix/store/rz5i2n88iryydxm3q9ady7aa4sd0dfzg-gitfetch-1.3.2 \
  /nix/store/mip4xgnxxhnily1ixd9kpsa0ak90nw4b-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493028-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1b5haim3196i8ck1j11gp3hdjcwy47hy-gh-2.87.2 \
  /nix/store/bvs5hfx34qfmjg5d9qc7whw53vaks2is-gh-contribs-0.10.1 \
  /nix/store/fqw2i2a9miqgkblzhpsa01xfn66hlpcb-gh-f-1.9.0 \
  /nix/store/ly98f4b9dyivgx0kbqs5ja0dbg15pr50-gh-notify-0-unstable-2024-08-01 \
  /nix/store/iwzpkwldr2d7n0khsq5s1mdnxa33j4kz-gh-signoff-0.2.1 \
  /nix/store/wbmml7qhxrvmvh1hr5w0drj3b3qm7vqn-gitfetch-1.3.2 \
  /nix/store/a6bssi1bl89lxjga06vnhqr0546zlbgp-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493028-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/795m9q6vwkfjdfckdbqxbb1xx6l4fyzd-gh-contribs-0.10.1 \
  /nix/store/mgiiakwb52psl1s1swjc539c5mscn3ah-gh-f-1.9.0 \
  /nix/store/wgai697d29jkr207qkm6d4gyqy7abyx0-gh-notify-0-unstable-2024-08-01 \
  /nix/store/n3bhplvw8dqhv1mw98advx3sdyvnpk75-gh-signoff-0.2.1 \
  /nix/store/2drnvqkyd510mzi2xwi82irnaz6hm6y6-gh-2.87.2 \
  /nix/store/92ssqgqj29cn5mlcv8h499jb5gaqlhm7-gitfetch-1.3.2 \
  /nix/store/idvbxracqcxjggg5x1qrm7il22xmlqd4-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493028-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k8cxgqj5b0xkdr1ijf4dc3xn84laxsqg-gh-2.87.2 \
  /nix/store/kfllc76xldkc3ji1xl1bhi9ssp0kwn0p-gh-contribs-0.10.1 \
  /nix/store/m128p7061sx1zz5hgy883nwllyrcx0jr-gh-f-1.9.0 \
  /nix/store/h7rssszx62wgvj5rx0rpg74km7wvvrfs-gh-notify-0-unstable-2024-08-01 \
  /nix/store/3r8a8dxihh5s0nwmwcswm4k0awg3gmrn-gh-signoff-0.2.1 \
  /nix/store/svhf3s646pbirqapmxvp005rchr42vhc-gitfetch-1.3.2 \
  /nix/store/4asb6gi3436cfyh5dwj7l1cppf9iimzs-gitfetch-1.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist
