From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apprise: 1.13.0 -> 2.1.0
Date: Fri, 06 Nov 2026 11:04:20 +0000
Message-ID: <538562.c6683352442@nixpkgs.nixlore.dev>
In-Reply-To: <538562@nixpkgs.nixlore.dev>
References: <538562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538562#issuecomment-6683352442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 538562`
Commit: [`eab9ee3684425534ae92ec007918d07284f7fdb3`](https://github.com/NixOS/nixpkgs/commit/eab9ee3684425534ae92ec007918d07284f7fdb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eab9ee3684425534ae92ec007918d07284f7fdb3..pull/538562/head))
Merge: [`bbf3e52dd1def6f8bb820f2227298b2bd2b7a525`](https://github.com/NixOS/nixpkgs/commit/bbf3e52dd1def6f8bb820f2227298b2bd2b7a525)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42189994335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qylr1wsni8ipxnbhyby6zgg6x78rcs9z-nemorosa-0.5.0 \
  /nix/store/dy1x128yr96xvz4xjhdfbz30r3w9cyj6-python3.13-apprise-2.1.0 \
  /nix/store/9i9dc2cazq58la4dcrxi9j7z7g2hqg8y-pinchflat-ngx-2026.10.20 \
  /nix/store/z9pzy7fzilxbcs183f8agsnrpnzd732k-python3.14-apprise-2.1.0-dist \
  /nix/store/zy16c6j7igdbw3ywcj60gi18f39c5j57-borgmatic-2.1.7-dist \
  /nix/store/x6yscvlmhrap70y6jyxfzhljcr3364b7-changedetection-io-0.53.6-dist \
  /nix/store/9db7pwmwj1042rkkzp89ba6vy4lr99qq-borgmatic-2.1.7 \
  /nix/store/awwdbz3ll51bgsvkji6pawyy8m0x9d9a-homeassistant-test-apprise-2026.10.4 \
  /nix/store/yvss6w2bsh3pxqlx4anj5af07qcv5bv6-python3.14-apprise-2.1.0-dist \
  /nix/store/v8npbi4870z2ln1wgd6f3wa8m7bjx665-nemorosa-0.5.0-dist \
  /nix/store/nhamzirjn3w0jzr3s8fjq2045n88bpfv-mealie-3.29.0-dist \
  /nix/store/6cfkp9gfwdir8y7b1znbd3lfq64kb9q5-moonraker-0.10.0 \
  /nix/store/08b8kc2d0nflzvxbg8zssg6h16zwl0il-healthchecks-5.0.3 \
  /nix/store/4gjhfsaxpcvj848l0xwz59if2c7498w3-sabnzbd-5.1.3 \
  /nix/store/xpb72sw3z20cp288g26x75s5v3c8qydz-python3.14-apprise-2.1.0 \
  /nix/store/k4vkf5cvmaywzlcfn7z8w4g28p7f4k9i-shelfmark-1.4.0 \
  /nix/store/xf6n9qz9v4p46fycqbhmh937vklhgq0i-python3.13-apprise-2.1.0-dist \
  /nix/store/d595yswxg22paxb6xrlp21sy5c4malz6-tdarr-server-2.87.01 \
  /nix/store/rym18d54p7621if2bjhpwbx9n1nh7iih-pinchflat-2025.9.26 \
  /nix/store/bczfwc37yvhq28q0s5riwsy75xh54kwz-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/m9vq795565grdah8z1pg6dsbjzhnbgsa-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/s3b8km1abd5864dwgafnkkk8jwh6ji1n-tdarr-node-2.87.01 \
  /nix/store/la0qy3y8k3cjvgparpl7vs859xzxg8g3-changedetection-io-0.53.6 \
  /nix/store/13894rk6902ymrzk5q5x2sm05r07lhkp-python3.14-apprise-2.1.0 \
  /nix/store/gvq1yaa1w3x3cic18bjqaiddvympm8lg-mealie-3.29.0 \
  /nix/store/127byrjxqwiwf3sm398xlm312sqadxsv-tdarr-2.87.01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxm379pb7gzycs72gp82ah0v3ivkknz5-nemorosa-0.5.0 \
  /nix/store/4jg4ya55m0xh4m9d4qaivxns5avfgnk6-tdarr-2.87.01 \
  /nix/store/0lir0r4i0snipdfgdkjdiv2h14vdjzvl-shelfmark-1.4.0 \
  /nix/store/976cli2hg17ayblqzz2c1ckh0ghz32di-python3.13-apprise-2.1.0 \
  /nix/store/4rhpvk3w9fp563yaygx9gi8j4s39hvcv-python3.14-apprise-2.1.0 \
  /nix/store/7dcnzi25nranagdxl255fkjinnbr404c-tdarr-server-2.87.01 \
  /nix/store/3dzhc3z7536ks3mgjg0xsvazgc7ay3n0-homeassistant-test-apprise-2026.10.4 \
  /nix/store/5xdka91idrdb4wjp4r5r686sj9hs80qf-sabnzbd-5.1.3 \
  /nix/store/bb4l198g0p3zad74a534am4lcackmqgd-healthchecks-5.0.3 \
  /nix/store/83n44n62zggv3yl8yns09xrn4aa7pk6h-python3.14-apprise-2.1.0 \
  /nix/store/yhiqyiydb5zapk6m337wx5h1136jz8np-nemorosa-0.5.0-dist \
  /nix/store/wp0cpsxks62ghb8kdfi7b4k32hfnwl7j-changedetection-io-0.53.6-dist \
  /nix/store/rmfayx8sn49s2hjynscba123k3nzkga9-pinchflat-ngx-2026.10.20 \
  /nix/store/pnwabzbzlf0fikbg7axqx3dbgl5pcd2l-changedetection-io-0.53.6 \
  /nix/store/dl5y7wqpzw6fy4mz9mgz1dgdvi1xy5k2-borgmatic-2.1.7-dist \
  /nix/store/18bqak4558zmzzbsxd28mcbc2i3dnby3-moonraker-0.10.0 \
  /nix/store/8jql8101xi0cmxrwr3mif5k0ka16qx1x-pinchflat-2025.9.26 \
  /nix/store/394ppinpikg0m7q0jvpb6krwlhzqz3ag-python3.14-apprise-2.1.0-dist \
  /nix/store/bzxmapz2k21sxzzlxwsbif4r1gd3a22g-mealie-3.29.0-dist \
  /nix/store/3barliq39kas4n9axgny0p4sqqf90aa8-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/z40cvxd3rmv7bfvdqbvhlxjz9jkx9bg5-python3.14-apprise-2.1.0-dist \
  /nix/store/m63dq5nw2vi3piz96lfgr14i9wzwpxv8-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/rqliv9xz5v4lsvlkxg2xx9p2xq45w2zf-mealie-3.29.0 \
  /nix/store/nw1jaz513q997qy8qcfq6xr2m63lfky0-borgmatic-2.1.7 \
  /nix/store/cw3s1mgxy8q7cygz314rq95s7fk68rdn-python3.13-apprise-2.1.0-dist \
  /nix/store/rrqi91qwz6a2acxdni0yzpp9jkjjin91-tdarr-node-2.87.01
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect
- unifi-protect-backup

  :white_check_mark: 18 packages built:

- apprise
- healthchecks
- borgmatic
- moonraker
- nemorosa
- changedetection-io
- pinchflat-ngx
- pinchflat
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python314Packages.apprise
- sabnzbd
- shelfmark
- mealie
- tdarr-node
- tdarr-server
- tdarr
- tests.home-assistant-components.apprise

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect
- unifi-protect-backup

  :white_check_mark: 18 packages built:

- apprise
- healthchecks
- borgmatic
- moonraker
- nemorosa
- changedetection-io
- pinchflat-ngx
- pinchflat
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python314Packages.apprise
- sabnzbd
- shelfmark
- mealie
- tdarr-server
- tdarr-node
- tdarr
- tests.home-assistant-components.apprise

---
### `aarch64-darwin` (sandbox = true)

  :x: 17 packages failed to build:

- apprise
- borgmatic
- changedetection-io
- healthchecks
- mealie
- moonraker
- nemorosa
- pinchflat
- pinchflat-ngx
- prefect
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python313Packages.prefect
- python314Packages.apprise
- python314Packages.prefect
- shelfmark
- unifi-protect-backup
