From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: enable structuredAttrs
Date: Wed, 04 Nov 2026 00:16:37 +0000
Message-ID: <582878.c6618911867@nixpkgs.nixlore.dev>
In-Reply-To: <582878@nixpkgs.nixlore.dev>
References: <582878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582878#issuecomment-6618911867
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 582878`
Commit: [`32ab394cc360e7ad11be852ef8c6f19e653c6d95`](https://github.com/NixOS/nixpkgs/commit/32ab394cc360e7ad11be852ef8c6f19e653c6d95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32ab394cc360e7ad11be852ef8c6f19e653c6d95..pull/582878/head))
Merge: [`9bf4f049b43caf47f36eeee1613e9b9b2905d3f5`](https://github.com/NixOS/nixpkgs/commit/9bf4f049b43caf47f36eeee1613e9b9b2905d3f5)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/41739827903/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/gvbrnnfmlzyf025252qr1c2558nlbvxz-snouty-0.8.0 \
  /nix/store/byhra1z85r77wfj9fzj9pjx2sgw8svzh-python3.14-ansible-builder-3.1.1 \
  /nix/store/ppqid31wp7752bdz8145vgz7az82fa44-apx-gui-1.1.0 \
  /nix/store/dy2lr8k69l3qcnvaags0wb25c14zv96b-apx-2.4.5 \
  /nix/store/68mwnn6rnaxim68cmvbnvfw35i4siwsj-python3.14-ansible-builder-3.1.1 \
  /nix/store/jn2dn490m1hh60vdywdap4nkjb2cysly-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/vqp9xk3f56s461b1hi69n08jch90wx24-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/y75brl8q9f03wmflwgkh39wznb325hc7-podman-desktop-1.30.5 \
  /nix/store/h96sc92l39zgnn010h7d7p0wd4qjrbcz-out-of-tree-2.1.1 \
  /nix/store/4a6q3nqvpcl6hnbb1i0ak9hfj8vmpfm3-ansible-navigator-26.10.0 \
  /nix/store/win3l6a5ldd9v62z5lfl03nbryi1iii2-podman-6.1.4 \
  /nix/store/azwssb7cjzh1hyv9arj4rjgx9v3si44n-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/d9x0krq8s3krwgqsyv6lylw5jxkvpa2y-ramalama-0.25.0-dist \
  /nix/store/iy9y2whvihb1p3daxhiw15l258x62b2n-python3.13-ansible-builder-3.1.1 \
  /nix/store/vxwppvjsvn8zi5a74vlqxqz77mlci4hc-podman-6.1.4-man \
  /nix/store/hiybkccy6b0k2ddklsgyp3b9q8zsiw03-ramalama-0.25.0 \
  /nix/store/1nyfn3bi8xjr6pslmflnf9i9ii7pm5ir-ansible-navigator-26.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/cmgj0bk6bprjrg6gbg1ahf3zcq44vfv6-podman-desktop-1.30.5 \
  /nix/store/7qwixsw7anc91lkls7rnsj193r8zc9lb-out-of-tree-2.1.1 \
  /nix/store/32803p6knrfz3a7m0hpxh4wc3yxi7yhl-python3.14-ansible-builder-3.1.1 \
  /nix/store/pznqpzdd3scxwsni90gmz0ps21k6i4dk-podman-6.1.4-man \
  /nix/store/4x9gc5czdq1jdwk3dcxd7wkimplf5vr8-ramalama-0.25.0 \
  /nix/store/zqfrazi55bs74v38ad9mncd7dirx6s32-python3.13-ansible-builder-3.1.1 \
  /nix/store/v2pjinsb7djkhxz8106zkapxd8finpnh-snouty-0.8.0 \
  /nix/store/x34xlsm2vw0icgzyib5k669y7vhdx1wn-ansible-navigator-26.10.0-dist \
  /nix/store/ab550vhwh622znw6ap9h33llgnkdksq0-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/p9pp44iyrqvday7fk9k8nn17m00hricf-podman-6.1.4 \
  /nix/store/qah0hl6ix70mmyfkl71pzsi12f78nakh-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/ksb8xfl8zr4cbhg6pd87sziav5fpfbp2-python3.14-ansible-builder-3.1.1 \
  /nix/store/jgxvds6rs95jbyvk44qi769m088v2a3y-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/0gmybn990v3my5xds4yynkjrqrfmccgz-ansible-navigator-26.10.0 \
  /nix/store/rn7vn9xg77haxjjs0jb42cjq7vprsz9x-apx-gui-1.1.0 \
  /nix/store/48h3kshp7xx5j7c9g0mz4kvmd9vi887j-apx-2.4.5 \
  /nix/store/03gi5j7nfdmi6bagg2mzxq5drsrb7fm0-ramalama-0.25.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/jrpfzik9w8l098ryprvn6lk0vxsqawn7-python3.14-ansible-builder-3.1.1 \
  /nix/store/378wl3r9ysnijwfi5ppvxdfkrxkqnrni-python3.13-ansible-builder-3.1.1-dist \
  /nix/store/wy4wcdigsq1qjb4h730k6yvl0nj02v0k-out-of-tree-2.1.1 \
  /nix/store/617vfiwjfk63kal4pfhas6zih12lij83-python3.13-ansible-builder-3.1.1 \
  /nix/store/blinzqij1p8vk1dicf20rmy5ck95qbpi-ansible-navigator-26.10.0 \
  /nix/store/2gm3d84r2rqcgg2w11m63k4frvz4lx2m-python3.14-ansible-builder-3.1.1 \
  /nix/store/4bw2hvk8lfh408fxwzcmn9c9sj0q8fh5-ramalama-0.25.0-dist \
  /nix/store/b13ys882wpznci5i2isnbmwx4yah18kx-podman-desktop-1.30.5 \
  /nix/store/rd8qfmq2pf6a19s4l2x1snv16iv3d4xg-ramalama-0.25.0 \
  /nix/store/l35ilgqhal3a328dhxs2iiby52mapxnc-podman-6.1.4 \
  /nix/store/qvb5b9jqpjhmdlibg9mmqrf4wv74b0ja-snouty-0.8.0 \
  /nix/store/zra0m0dda9p9msm78mc038dwxbz0b9k7-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/8ww34nnanq9khc1ri3a2fdf6lyslymwg-podman-6.1.4-man \
  /nix/store/kkmj5yr059rwa12b2rffv1fnn35rp6dg-python3.14-ansible-builder-3.1.1-dist \
  /nix/store/nziyv1gf5c4psrihhvxmpzbyd26pb0dc-ansible-navigator-26.10.0-dist
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- glances
:x: 1 package still failing to build (also failed on master):

- sh4d0wup
:white_check_mark: 11 packages built:

- apx
- ansible-builder
- apx-gui
- ansible-navigator
- podman
- out-of-tree
- python314Packages.ansible-builder
- python313Packages.ansible-builder
- ramalama
- snouty
- podman-desktop

---
### `aarch64-linux`
:x: 2 packages still failing to build (also failed on master):

- glances
- sh4d0wup
:white_check_mark: 11 packages built:

- apx
- ansible-builder
- ansible-navigator
- apx-gui
- podman
- out-of-tree
- python314Packages.ansible-builder
- podman-desktop
- python313Packages.ansible-builder
- ramalama
- snouty

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- sh4d0wup
:white_check_mark: 9 packages built:

- ansible-builder
- ansible-navigator
- out-of-tree
- podman
- podman-desktop
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- ramalama
- snouty
