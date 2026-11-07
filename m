From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-vnc: 1.5.0 -> 1.6.0
Date: Sat, 07 Nov 2026 07:28:54 +0000
Message-ID: <584238.c6703924227@nixpkgs.nixlore.dev>
In-Reply-To: <584238@nixpkgs.nixlore.dev>
References: <584238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584238#issuecomment-6703924227
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584238`
Commit: [`8d17235560bc6340770111636d161c5c6f546179`](https://github.com/NixOS/nixpkgs/commit/8d17235560bc6340770111636d161c5c6f546179) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d17235560bc6340770111636d161c5c6f546179..pull/584238/head))
Merge: [`58b5bec5356f0d635396c2fc615fa805a2675fb0`](https://github.com/NixOS/nixpkgs/commit/58b5bec5356f0d635396c2fc615fa805a2675fb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350231904/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lshjcrcy2d9l6qij7qvw33pb2jz66dnf-appvm-0.6 \
  /nix/store/ydlsxd5fkmsp63h05sqwjq3ihfp1r1pz-field-monitor-51.0 \
  /nix/store/8rshm70xngwcw78ppklrv5x4bpivmqp5-gtk-vnc-1.6.0-devdoc \
  /nix/store/56sy48lyvqlj0qfn1fl9nnb1bg33nxvm-virt-viewer-11.0 \
  /nix/store/qqibzzxxz1pywy2y7lnpqfvd663s8byq-gtk-vnc-1.6.0-dev \
  /nix/store/5yk0zlnq2xw8hdnybc17b32fph7igzw2-virt-manager-5.1.0 \
  /nix/store/wa8sb4i61zsxwcmhs6azmhjbnairsqyi-gtk-vnc-1.6.0 \
  /nix/store/rc669nhajlkq2n491zaqv90azqj8y4f2-gnome-connections-50.0 \
  /nix/store/5g0zr2kphnqzx19qw0zm7sgbbmayb35a-gtk-vnc-1.6.0-man \
  /nix/store/n5kcicvlf36phhq3dwlngxlybgyj46nx-gtk-vnc-1.6.0-bin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6ippy7hlx2n0ph5h3irp5jp7b1k2s0z-gtk-vnc-1.6.0-man \
  /nix/store/wld8gsnh8abn0rg8ik6px5r9fa1mrrss-virt-manager-5.1.0 \
  /nix/store/0v0l9f1gawv3bd1clgx7wdw51bvg9mqz-gnome-connections-50.0 \
  /nix/store/gqxhyiv41kz3pzqahk9f8gc5d8r5hqf6-gtk-vnc-1.6.0-bin \
  /nix/store/pmr81pbikvjmyjl5agba7n6p3ndn8h6z-field-monitor-51.0 \
  /nix/store/37r9ivn19yxdsmfrrd5qs3q38k3fpm09-virt-viewer-11.0 \
  /nix/store/hi33sfbaaf9a0vyj19xn9xshvvmgpnyb-gtk-vnc-1.6.0-devdoc \
  /nix/store/v46g4p9jhl12ynrasjkl73ihkgqxlkzs-appvm-0.6 \
  /nix/store/bfczycsdsp0am5x2laibxgzd6v0lzkbg-gtk-vnc-1.6.0-dev \
  /nix/store/4iz2f3743j9nxb25b08mjv9fjzfh7x4m-gtk-vnc-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32k3l8q4wszg8hck01s4w1m9nxnm5f2w-gtk-vnc-1.6.0 \
  /nix/store/n7krshz6zmhx74jg7iwp275cd4qqpkgg-gtk-vnc-1.6.0-man \
  /nix/store/zprd4zzhy27l3s5wagd96lxwl3jid8aq-gtk-vnc-1.6.0-bin \
  /nix/store/3vvbvh2n8nbcc2ql6y9ag62kqr44nyck-gtk-vnc-1.6.0-devdoc \
  /nix/store/cg8fgh79mrf9fn052izm7ssi5rwp3gqh-gtk-vnc-1.6.0-dev \
  /nix/store/cgz6251r4lknf7x1lm8a34v4r3qisazg-virt-viewer-11.0 \
  /nix/store/4zh7fcij2c2i4xmvlz6fd20hpd9jx1d0-virt-manager-5.1.0 \
  /nix/store/2zhns2z4za1wyq8lz6szvqa1ws1ww18h-appvm-0.6
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- appvm
- gtk-vnc
- virt-manager
- virt-viewer
- gnome-connections
- field-monitor

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- appvm
- gtk-vnc
- virt-manager
- virt-viewer
- gnome-connections
- field-monitor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- appvm
- gtk-vnc
- virt-manager
- virt-viewer
