From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl-lock: 9.1.0 -> 10.0.0
Date: Sun, 25 Oct 2026 09:56:21 +0000
Message-ID: <568867.c6396206029@nixpkgs.nixlore.dev>
In-Reply-To: <568867@nixpkgs.nixlore.dev>
References: <568867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568867#issuecomment-6396206029
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 568867`
Commit: [`b1a39e362f2d0845ebb8e1e5972a19f35a6c0919`](https://github.com/NixOS/nixpkgs/commit/b1a39e362f2d0845ebb8e1e5972a19f35a6c0919) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1a39e362f2d0845ebb8e1e5972a19f35a6c0919..pull/568867/head))
Merge: [`7314fea1ae282f2211b9c6061c96c4bd9780a566`](https://github.com/NixOS/nixpkgs/commit/7314fea1ae282f2211b9c6061c96c4bd9780a566)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40167725263/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1mgipnk4whydl3gprgcapmcmmxvfcnm0-python3.14-mailman-3.3.10 \
  /nix/store/x2haxfi5iy05gnx8q1gh7mxlm6vqld05-python3.14-hyperkitty-1.3.12 \
  /nix/store/0wwacyy57ysf2si62f5sgmg091rsdsx5-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/grw6v9gz0x9l82vjwb4pkq7blm0klx32-python3.13-flufl-lock-10.0.0-dist \
  /nix/store/09v09a7mkdgfin309625xqmzg6bp78f4-python3.14-mailman_web-0.0.9-dist \
  /nix/store/xvapdxy911cf0mfxh77qb0lv5qzcg4l3-python3.13-flufl-lock-10.0.0 \
  /nix/store/3lmhds3v543dbr7rksa5yqlfkpv91q9x-python3.14-flufl-lock-10.0.0-dist \
  /nix/store/q11rqa8p9hirk0wy9s2lsxdh963c9f2d-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/hg457h170gp2w71hqrnr21x3msr1f7si-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/ablavwq1qvkhdsk2khnmf9025y6cn3lf-python3.14-mailman_web-0.0.9 \
  /nix/store/5jfp8fwi60zlkrb487x64vkykmig6fcr-python3.14-flufl-lock-10.0.0 \
  /nix/store/4gihn2z6rhdzx8x2yx28bd104nfl8cxi-python3.14-mailman-3.3.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7b2dv4sijxk093v57zkjzdwc8bbnw7jx-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/r2x6lwz47v5rgsqkj41x2h87zal9shmr-python3.14-flufl-lock-10.0.0 \
  /nix/store/xljnxg9aa8hbrhpp58qgiifq6pmqyf08-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/fyihcv92i6zddghkzbbzysrvriaqdxhn-python3.14-flufl-lock-10.0.0-dist \
  /nix/store/06ry38ji0pbfqgf7pycnidrncx097c1n-python3.13-flufl-lock-10.0.0 \
  /nix/store/lf07bk4m7wp0s07z807jmz6yjz8c81n4-python3.14-mailman-3.3.10-dist \
  /nix/store/lq8rscmj4dyvb93lr5l0r7mg4ggkcmjj-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/2ngx83k0plh86g1n4h5qma0qhkjbwzlr-python3.14-mailman_web-0.0.9-dist \
  /nix/store/m4pszbv4qbcdznhck6fjcyk6h3n09shf-python3.14-mailman_web-0.0.9 \
  /nix/store/xnh17n3yqc9vnxkg785zgfacllx6lcsv-python3.13-flufl-lock-10.0.0-dist \
  /nix/store/i132syk1wgss82q0mi782527klmdvh03-python3.14-hyperkitty-1.3.12 \
  /nix/store/zbrkn17isrvg7q6g98aj05b340wl5v5a-python3.14-mailman-3.3.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9mifcam9qhfkc9fmlvknhdcpwsmpprl-python3.14-flufl-lock-10.0.0-dist \
  /nix/store/z10a5k3348ivn1p3rd78fz3bfzykpvqf-python3.13-flufl-lock-10.0.0 \
  /nix/store/3x41dn1s0k5khgz5y8qkjn56yfa8nni7-python3.13-flufl-lock-10.0.0-dist \
  /nix/store/jc8j6nj5gnx51mvwn8cx7g30cm04pg58-python3.14-flufl-lock-10.0.0
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 6 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- python313Packages.flufl-lock
- python314Packages.flufl-lock

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- dvc
- dvc-with-remotes
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.dvc
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python313Packages.mmcv
- python314Packages.mmcv
- python313Packages.mmengine
- python314Packages.mmengine

  :white_check_mark: 6 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- python313Packages.flufl-lock
- python314Packages.flufl-lock

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- dvc
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 2 packages built:

- python313Packages.flufl-lock
- python314Packages.flufl-lock
