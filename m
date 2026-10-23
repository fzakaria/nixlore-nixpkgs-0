From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.txredisapi: 1.4.12 -> 1.5.0
Date: Fri, 23 Oct 2026 17:56:46 +0000
Message-ID: <546320.c6371338539@nixpkgs.nixlore.dev>
In-Reply-To: <546320@nixpkgs.nixlore.dev>
References: <546320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546320#issuecomment-6371338539
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546320`
Commit: [`821668895343bdda8291e25a8b87f0994759c041`](https://github.com/NixOS/nixpkgs/commit/821668895343bdda8291e25a8b87f0994759c041) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/821668895343bdda8291e25a8b87f0994759c041..pull/546320/head))
Merge: [`ce8b7311788f6c0c1abefac9bd974c5592366fee`](https://github.com/NixOS/nixpkgs/commit/ce8b7311788f6c0c1abefac9bd974c5592366fee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39997500960/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lmkbi8ylk4wcqagskiyvyfcykxql8k9q-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/qgyfwz4xm4yl08y7922ypxg9hxiya3qs-matrix-synapse-1.163.0 \
  /nix/store/dy321wxrnnjyiipa4256lbx3hikxgyx2-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/cid1lif8i5595sr2jc1jr3l0y0y76k5a-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/qxd02s3dqspwwzzq19pwwsan97hy79s1-python3.13-txredisapi-1.5.0-dist \
  /nix/store/3x4g2ml6yj3gy8zwkjqibp9mkxg6b893-matrix-synapse-1.163.0-dist \
  /nix/store/jr0fxrjj6asm7k3r82amz4m1n72d47ks-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/w5hka051lwknydkziqdn00hr5k5bmbbh-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/lprag5zy7s19irl0sr4s3l4sywq3j6p1-python3.14-txredisapi-1.5.0 \
  /nix/store/a24n21nwdg3vwhq64r7xg6xxvq7p1nfz-python3.14-matrix-synapse-mjolnir-antispam-1.12.1 \
  /nix/store/rna7fy4z6v15i1j8196a8s11bxixfxf5-python3.14-matrix-synapse-mjolnir-antispam-1.12.1-dist \
  /nix/store/2543db86a55bx4618dbyf328xki8dvh0-python3.13-txredisapi-1.5.0 \
  /nix/store/q23iqpj6amyfy12csvly80lg9q7jhzvd-python3.14-txredisapi-1.5.0-dist \
  /nix/store/srqwcnsxyrbvri3iv29k3src4aq2ibxs-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/vxl70a2m16b6qqh6kq610w0srvsacvch-matrix-synapse-1.163.0 \
  /nix/store/9hjd29z0ywlvf3jqd0ldsvrpnv90vbvd-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/75m44ag63labxypnl3vzbs3n03qxn6qz-python3.14-synapse-http-antispam-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pv4kqw7i9swywvypn8pcq3adswzn0m63-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/2wcqjz8vffl3rp4r1iyjbnk53062xnk1-matrix-synapse-1.163.0 \
  /nix/store/vbl7vnb7hqpg6r5w2q1i9w26acpwy1r1-python3.14-matrix-synapse-mjolnir-antispam-1.12.1 \
  /nix/store/b47r8zs3kgxx66frdyzbks7pkfskm5xx-python3.13-txredisapi-1.5.0 \
  /nix/store/mcqfm33scgmdmgf3dy4fraxkjz3hps77-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/ghbxljr4kibkk8qa0v1viy4vhn6mczba-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/s8mnnifkfx972fmary4gndqhx15rc7mv-python3.14-txredisapi-1.5.0-dist \
  /nix/store/rkmrjkpnjj026s1lr0lfc0jgjmigwinh-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/zzg2glgqdsd6wjldz1lv93b7ycpipvbj-matrix-synapse-1.163.0-dist \
  /nix/store/7as6sa1fbir8s2787lwamzjd11ff7skd-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/gh9s13sd603n9d0sh3fzq0rhw2r4d7s2-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/6cpks8y3b3vzcmm1s4vlhcv094g3q0ma-matrix-synapse-1.163.0 \
  /nix/store/wfk9c7fzzdzj1myhj72z95l1blcjh6kw-python3.14-matrix-synapse-mjolnir-antispam-1.12.1-dist \
  /nix/store/dsx3y8alc6ww56ha6m61dkb8zcig1a8y-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/jn3bacm9501afp4wnvij5l1w2nnp9sgv-python3.13-txredisapi-1.5.0-dist \
  /nix/store/achjcpi1y1g9zz0dryi4b7gc9vgqj51b-python3.14-txredisapi-1.5.0 \
  /nix/store/g6g0dd1y4ki453yn73kbmmpx9239rsbn-python3.14-matrix-synapse-ldap3-0.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hr13hw4n0azd4qp3inbz9zh9b8f24g14-python3.13-txredisapi-1.5.0 \
  /nix/store/kh1y3didrf2ls5my8cni8inn4w925yf8-python3.13-txredisapi-1.5.0-dist \
  /nix/store/8gjl6n9x0wxpbpjzyrgvrjw68yfiblhk-python3.14-txredisapi-1.5.0 \
  /nix/store/fbbsbr7l75q7qwqssncb3av1rbb8yrf5-python3.14-txredisapi-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-ldap3
- python314Packages.txredisapi
- python313Packages.txredisapi
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- python314Packages.txredisapi
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- python313Packages.txredisapi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.txredisapi
- python314Packages.txredisapi
