From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rcssmin: 1.2.2 -> 1.3.0
Date: Tue, 20 Oct 2026 03:28:15 +0000
Message-ID: <575082.c6282644524@nixpkgs.nixlore.dev>
In-Reply-To: <575082@nixpkgs.nixlore.dev>
References: <575082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575082#issuecomment-6282644524
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575082`
Commit: [`e7a43c0e436581d1dc118e78cab0efbe887d53e4`](https://github.com/NixOS/nixpkgs/commit/e7a43c0e436581d1dc118e78cab0efbe887d53e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7a43c0e436581d1dc118e78cab0efbe887d53e4..pull/575082/head))
Merge: [`c1472c9dee75f8ecd5566ceb2e13dae9e3e27bae`](https://github.com/NixOS/nixpkgs/commit/c1472c9dee75f8ecd5566ceb2e13dae9e3e27bae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39363063146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jp5cvkjnn4pfq81jcvnyp5b4g6f2sk3y-umap-3.8.1-dist \
  /nix/store/vmh7zdy52lksr7qz61xxrfm9c5qrfwnr-powerdns-admin-2026.08.1 \
  /nix/store/qn9yh812vmpzxnzivgsn9lsaqf4zafq0-python3.14-rcssmin-1.3.0 \
  /nix/store/2vcrzxbwkhjk5si0nrrfc6d9iwa6ckf5-python3.14-hyperkitty-1.3.12 \
  /nix/store/kqf7xdimhw5sdrhsvzml659nisxniykz-python3.13-django-compressor-4.6 \
  /nix/store/3l82cfjy8f9cbcm89fgpnflmb8bn8093-python3.13-django-libsass-0.9-dist \
  /nix/store/mm0dyxdznyb7i3rri0zya44q5826pn97-healthchecks-4.4 \
  /nix/store/hz1mnlyi1mrv7ncz116pk0hydqjb70i7-python3.14-django-libsass-0.9 \
  /nix/store/p56566rp37i9cqg6aky754021kvc7y2y-umap-3.8.1 \
  /nix/store/pmb8bmz0jjviiwlshxla5kg5nqhcrkrr-python3.13-django-compressor-4.6-dist \
  /nix/store/gj11z6a9masiq2li9bmmz4g3b3i5zzw8-python3.13-rcssmin-1.3.0-dist \
  /nix/store/ygn2zcfsxhlxirafpfarqx4j0mihjvql-pretix-2026.8.0 \
  /nix/store/1ssjkfi6nayk4221ja2if39crqzi0kmx-devtoolbox-1.3.0 \
  /nix/store/l12kx0ap4p5vls383ny2kd9n6by8vm8l-python3.13-django-libsass-0.9 \
  /nix/store/b4vmqhf200iv07pq7m65swbqnnnp6djf-python3.14-django-compressor-4.6-dist \
  /nix/store/a609nqv5charb81hqsip1k0h3r3fiqkl-python3.13-rcssmin-1.3.0 \
  /nix/store/9qhi8wnqj51318xc9s6f1qzld97mpx18-python3.14-django-compressor-4.6 \
  /nix/store/jshrs070g3q5m1fzx92c8rc81gq53dxg-python3.14-rcssmin-1.3.0-dist \
  /nix/store/rjs36rjfjjqfdisa9idzx5bw745ryxmp-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/gz15ykgs99snq8bzga2039gjxw6azr99-python3.14-django-libsass-0.9-dist \
  /nix/store/dd2gfdv3qjj22n4r6x198sz2q5y3srx7-pretix-2026.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/501r3qwmj5gkxv5cias1hx4xavrimwh6-python3.13-django-compressor-4.6 \
  /nix/store/x6qyzhx1kr0cffi47mcryzw47426afiw-python3.14-django-compressor-4.6 \
  /nix/store/4gjshm02m2n2sm08grhdn250fbghw777-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/lmr7nkwmazi2y1pxm3rc6xxvcp1aq57q-powerdns-admin-2026.08.1 \
  /nix/store/jfplvqh80n3dyhfnxnjqb9f10da5v7nl-python3.13-rcssmin-1.3.0-dist \
  /nix/store/b69jarbbaa656whs53a4q603vyls6jzy-devtoolbox-1.3.0 \
  /nix/store/ww099zd3xvxrwrjsll9bga5v980pmyki-python3.14-rcssmin-1.3.0 \
  /nix/store/9wq570vf015rv8xb90z6i99g3066mcb4-python3.14-django-libsass-0.9-dist \
  /nix/store/n19gk2lsil5byxh12c0fk7zldhim8wfm-python3.13-django-libsass-0.9-dist \
  /nix/store/j50k8n3qgrlxy141971r0hkfxhrqa962-umap-3.8.1-dist \
  /nix/store/7z92xq4g1lpc7z38fwwpw2zibyrca0yc-umap-3.8.1 \
  /nix/store/fr7jkyqax5755687bf5850g600asa08z-python3.14-django-compressor-4.6-dist \
  /nix/store/02x9947rmg56svd9baw2z5vdkznfbv3g-python3.14-django-libsass-0.9 \
  /nix/store/yabfixdjsfbwsrp6yy30nchcf63r2rbg-pretix-2026.8.0-dist \
  /nix/store/7axws6xfsp6n9j5g2zbnzyq2jc9pb0li-python3.13-django-libsass-0.9 \
  /nix/store/g7747lq6rzp39f6kwvl0zcv2s0a1dmcx-pretix-2026.8.0 \
  /nix/store/lc68kc8b3ivxm9rrqy7lj2x1y58rd62y-healthchecks-4.4 \
  /nix/store/hyfjp21walc7fmr6bszfznp0r06x8pb7-python3.14-hyperkitty-1.3.12 \
  /nix/store/5c0lkqrbad1gq5f817cjy464acy8rk14-python3.13-django-compressor-4.6-dist \
  /nix/store/99ip8c1d4w6ca5359byw2ffcfgawk4f6-python3.14-rcssmin-1.3.0-dist \
  /nix/store/gb7jgcvlb9rzm4idrshgffnwv7fbk3qr-python3.13-rcssmin-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r4hhj3ypsifqcawnwlv8jkjdjf1qd0q-python3.14-django-compressor-4.6 \
  /nix/store/79d73ifv10m2i7b39ldbk44v2y30cff7-python3.13-django-libsass-0.9-dist \
  /nix/store/nv87v1nkrz0hq47h9k0wl4qsy2vwvc7b-python3.13-django-compressor-4.6-dist \
  /nix/store/zyc1n1k88xvn4kc5xdiggkvrxiaz8rng-python3.14-rcssmin-1.3.0-dist \
  /nix/store/5px9nb6z30d40b3fchnxqg6wwpma29jc-python3.13-django-compressor-4.6 \
  /nix/store/w9ggn2qmj52rw2yg1q2ni2aw1m7knj5d-python3.13-rcssmin-1.3.0-dist \
  /nix/store/zwx4yx3cydbg0xjs20k5202zicr1fnqq-python3.14-django-libsass-0.9-dist \
  /nix/store/9gv5alrjx4qyh0l4ppnwgd75mkspwx90-python3.14-django-compressor-4.6-dist \
  /nix/store/qr4yndls7j9h0jbxl11milxcskc1kf98-python3.14-rcssmin-1.3.0 \
  /nix/store/1f6lphgkbn89kna5k52xhcsizywia38v-healthchecks-4.4 \
  /nix/store/pc450afcp0qhl777j51xgvmlx4w2p6fs-python3.13-django-libsass-0.9 \
  /nix/store/m0gmvgkwv3d3sh03rqblkkc6xicvyhk4-python3.13-rcssmin-1.3.0 \
  /nix/store/2wkd72wzg80hngimzxbbqs5ar7x36b9i-python3.14-django-libsass-0.9
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mailman-web (mailmanPackages.web)

  :white_check_mark: 12 packages built:

- healthchecks
- mailmanPackages.hyperkitty
- powerdns-admin
- devtoolbox
- python313Packages.django-compressor
- python313Packages.rcssmin
- python313Packages.django-libsass
- python314Packages.django-compressor
- python314Packages.rcssmin
- python314Packages.django-libsass
- pretix
- umap

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mailman-web (mailmanPackages.web)

  :white_check_mark: 12 packages built:

- healthchecks
- mailmanPackages.hyperkitty
- powerdns-admin
- devtoolbox
- python313Packages.django-compressor
- python313Packages.rcssmin
- python314Packages.django-compressor
- python313Packages.django-libsass
- python314Packages.rcssmin
- python314Packages.django-libsass
- pretix
- umap

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- powerdns-admin

  :white_check_mark: 7 packages built:

- healthchecks
- python313Packages.django-compressor
- python313Packages.django-libsass
- python313Packages.rcssmin
- python314Packages.django-compressor
- python314Packages.django-libsass
- python314Packages.rcssmin
