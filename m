From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4est-sc: 2.8.7 -> 2.8.8
Date: Tue, 24 Nov 2026 05:58:09 +0000
Message-ID: <592265.c7123445772@nixpkgs.nixlore.dev>
In-Reply-To: <592265@nixpkgs.nixlore.dev>
References: <592265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592265#issuecomment-7123445772
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592265`
Commit: [`6155424ed284f3c1742cecdabab707cd84c27649`](https://github.com/NixOS/nixpkgs/commit/6155424ed284f3c1742cecdabab707cd84c27649) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6155424ed284f3c1742cecdabab707cd84c27649..pull/592265/head))
Merge: [`b45f4bba8ec17e400138c2811fbbb04c140a479b`](https://github.com/NixOS/nixpkgs/commit/b45f4bba8ec17e400138c2811fbbb04c140a479b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45335056757/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dflzyh3h7pw4bshqan0vkjh0wxv9v7w-p4est-sc-2.8.8 \
  /nix/store/3wkdbyh59br59ws99i6mrykvh0hbyk85-p4est-2.8.7 \
  /nix/store/06rgw583b1m683p1kg57z01ppwjcdjr4-p4est-2.8.7 \
  /nix/store/dsywwsm8rb5il7nqp2ncwkcgj1bb3xlx-p4est-sc-2.8.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1x7h8xb4wpk8c7yr4a9dp6kkhsicrhsi-p4est-sc-2.8.8 \
  /nix/store/ji3gf6d0svy7qh3d01662jgy2198xci0-p4est-2.8.7 \
  /nix/store/p6jmv9xc2cwvdy82mbfvwms4n9i49i87-p4est-sc-2.8.8 \
  /nix/store/i6sas88h2h1kkgiagcx0ra99fj5gi3zv-p4est-2.8.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qik1gfbs4i496f49cby47vdhabdwym3g-p4est-sc-2.8.8 \
  /nix/store/28kg1c3ff368p2kmqnx8brak9k1xzmvx-p4est-2.8.7 \
  /nix/store/n86mjwcpzyiswbm77cin67v2whkisks1-p4est-sc-2.8.8 \
  /nix/store/53r2b20j6316dhf89mrsrj8qxy4mjpa1-p4est-2.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- p4est-sc
- p4est
- p4est-sc-dbg
- p4est-dbg

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- p4est-sc
- p4est-sc-dbg
- p4est
- p4est-dbg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- p4est
- p4est-dbg
- p4est-sc
- p4est-sc-dbg
