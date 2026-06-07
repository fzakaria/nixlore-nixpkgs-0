From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfatprogs: 1.3.2 -> 1.4.2
Date: Sun, 07 Jun 2026 18:19:29 +0000
Message-ID: <529210.c4643601559@nixpkgs.nixlore.dev>
In-Reply-To: <529210@nixpkgs.nixlore.dev>
References: <529210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529210#issuecomment-4643601559
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529210`
Commit: [`22817545ba41b950fc6c8e6f966e82cf0e6730b4`](https://github.com/NixOS/nixpkgs/commit/22817545ba41b950fc6c8e6f966e82cf0e6730b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22817545ba41b950fc6c8e6f966e82cf0e6730b4..pull/529210/head))
Merge: [`521c7486853d460ecaa359b1ac74550e10505c69`](https://github.com/NixOS/nixpkgs/commit/521c7486853d460ecaa359b1ac74550e10505c69)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27100199854

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529210-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/p8jsg8i7lkwxyih3f2a7wp8d3n1rmy4q-calamares-3.4.2 \
  /nix/store/1g2amsih2s1w8zycbv9c2jmsl7m91pm0-calamares-3.4.2-debug \
  /nix/store/f8a9j8j6k3svw3d7bs87wp7r5dxavz15-calamares-3.4.2 \
  /nix/store/yz4zjb7z7a3p3bv7xalx050zr9ljrpns-calamares-3.4.2-debug \
  /nix/store/lxdqvkj1nds55ij5kgh4kyskxkl6ygk8-exfatprogs-1.4.1 \
  /nix/store/gb0448ygwvx811m7fxfzyjpiqkbr4rkb-exfatprogs-1.4.1-man \
  /nix/store/ql3i3pw163ailwzn8ilp2i6077i6avx7-gparted-1.8.1 \
  /nix/store/jqxr169grskn7nv7p9npcfzhmsbvz6wk-kpmcore-26.04.2 \
  /nix/store/b1jbrrsk222qxgzkfrxz364lj1zql3dp-kpmcore-26.04.2-debug \
  /nix/store/hgnx9bd8hpn3zn9ysj3md4797sm79k86-kpmcore-26.04.2-dev \
  /nix/store/ldr5lz8vszad1d2by6mdh9x74qxqgv02-kpmcore-26.04.2-devtools \
  /nix/store/vzjbjs5w5i4a9c7x65ac7mvf6z97wnvb-partitionmanager-26.04.2 \
  /nix/store/0jmd86h8sn3zsgbrn369gnbkh5amrb8g-partitionmanager-26.04.2-debug \
  /nix/store/k0yx40fvxaw4x4459f1xfb46hflv6ys1-partitionmanager-26.04.2-dev \
  /nix/store/l0y4mjnbb2jh0n871b8rz2gm9wpgx3c0-partitionmanager-26.04.2-devtools \
  /nix/store/ardncn34f2axjd3ylzh95ljllg88vg3v-tparted-2025-11-02
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529210-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3id4hin5rikxbg4ixlngcwqapghjqk0c-calamares-3.4.2 \
  /nix/store/51008wlnqycq8yij5b57vgy9a951r4z5-calamares-3.4.2 \
  /nix/store/x3j4yknyrdmq7gxl5lwlf4xgnb6501p2-calamares-3.4.2-debug \
  /nix/store/lfq19602nllbl5kanmqyn4kfs78qrnwn-calamares-3.4.2-debug \
  /nix/store/wfmpz9f49wmq047x51m4g1r76gzajf49-exfatprogs-1.4.1 \
  /nix/store/0jg65ps55zx0vbpjd0czd4lp3c8m7xqr-exfatprogs-1.4.1-man \
  /nix/store/h75f3dgzm6z1v9nxhn16jw5c76kj4438-gparted-1.8.1 \
  /nix/store/l0lj490063db2adqk0hbixcc08s4m7cn-kpmcore-26.04.2 \
  /nix/store/kmhacwi10424n4hqplym82c7h7v3ap35-kpmcore-26.04.2-debug \
  /nix/store/8sc490xdyv335lx33c61cx2ln97kzf0p-kpmcore-26.04.2-dev \
  /nix/store/damyalvs7jn1skhfyhhj6b47iqi3gr3f-kpmcore-26.04.2-devtools \
  /nix/store/h15q1frxg5i55p8ji9fzw4qx06m9d7i3-partitionmanager-26.04.2 \
  /nix/store/ynxwvbvz4rg10xnhk680841vy7nhf0sw-partitionmanager-26.04.2-debug \
  /nix/store/xnk64f94dyzi5v5n538ryn07fzy9yjfq-partitionmanager-26.04.2-dev \
  /nix/store/9zxbs4r1prxchmbbi4r76adqrznxh9gi-partitionmanager-26.04.2-devtools \
  /nix/store/7xhxadibc2g9nipzk7s2nr6pcfcdca47-tparted-2025-11-02
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- calamares
- calamares-nixos
- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- calamares
- calamares-nixos
- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
