From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apprise: 1.13.0 -> 2.1.0
Date: Wed, 04 Nov 2026 08:58:17 +0000
Message-ID: <554791.c6626822924@nixpkgs.nixlore.dev>
In-Reply-To: <554791@nixpkgs.nixlore.dev>
References: <554791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554791#issuecomment-6626822924
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 554791`
Commit: [`36c8e3c82ff5062ec90d4647161d155b07575523`](https://github.com/NixOS/nixpkgs/commit/36c8e3c82ff5062ec90d4647161d155b07575523) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36c8e3c82ff5062ec90d4647161d155b07575523..pull/554791/head))
Merge: [`307c9c580ad231884a4228dd4b68863fbc6ca135`](https://github.com/NixOS/nixpkgs/commit/307c9c580ad231884a4228dd4b68863fbc6ca135)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41800417206/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8r688zqgvryxd34dnq8wgv12w85alx7q-mealie-3.29.0 \
  /nix/store/6cfkp9gfwdir8y7b1znbd3lfq64kb9q5-moonraker-0.10.0 \
  /nix/store/4gjhfsaxpcvj848l0xwz59if2c7498w3-sabnzbd-5.1.3 \
  /nix/store/awwdbz3ll51bgsvkji6pawyy8m0x9d9a-homeassistant-test-apprise-2026.10.4 \
  /nix/store/13894rk6902ymrzk5q5x2sm05r07lhkp-python3.14-apprise-2.1.0 \
  /nix/store/rq03w1nadi610ax1978mnh1ikfg90hqf-pinchflat-ngx-2026.10.20 \
  /nix/store/qfb22gk17i5lrpy2ka45hbi0z6src83h-tdarr-node-2.87.01 \
  /nix/store/id7gl5yialrcnd918ipbw581j7n2j0py-changedetection-io-0.53.6-dist \
  /nix/store/dw2cpks1rfhj0ilflxi7rvx92w6aljwd-pinchflat-2025.9.26 \
  /nix/store/v8npbi4870z2ln1wgd6f3wa8m7bjx665-nemorosa-0.5.0-dist \
  /nix/store/xf6n9qz9v4p46fycqbhmh937vklhgq0i-python3.13-apprise-2.1.0-dist \
  /nix/store/k4vkf5cvmaywzlcfn7z8w4g28p7f4k9i-shelfmark-1.4.0 \
  /nix/store/b6pn827xm1b7v8p62vjw6fka63c679yq-tdarr-server-2.87.01 \
  /nix/store/dy1x128yr96xvz4xjhdfbz30r3w9cyj6-python3.13-apprise-2.1.0 \
  /nix/store/5938lc3867apz4pp3hyqa3g9rrkmj2pf-tdarr-2.87.01 \
  /nix/store/yi6k58kgv37r0qc9yybp6gp5g1zzrwm1-mealie-3.29.0-dist \
  /nix/store/z9pzy7fzilxbcs183f8agsnrpnzd732k-python3.14-apprise-2.1.0-dist \
  /nix/store/yvss6w2bsh3pxqlx4anj5af07qcv5bv6-python3.14-apprise-2.1.0-dist \
  /nix/store/xpb72sw3z20cp288g26x75s5v3c8qydz-python3.14-apprise-2.1.0 \
  /nix/store/qylr1wsni8ipxnbhyby6zgg6x78rcs9z-nemorosa-0.5.0 \
  /nix/store/nf6r279vkg2rvdl9n9lk1aqi8dh3g10s-changedetection-io-0.53.6 \
  /nix/store/08b8kc2d0nflzvxbg8zssg6h16zwl0il-healthchecks-5.0.3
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
  /nix/store/441knkdwzmnqnw1x6jafsscnjsdd4dxz-tdarr-2.87.01 \
  /nix/store/0lir0r4i0snipdfgdkjdiv2h14vdjzvl-shelfmark-1.4.0 \
  /nix/store/976cli2hg17ayblqzz2c1ckh0ghz32di-python3.13-apprise-2.1.0 \
  /nix/store/4rhpvk3w9fp563yaygx9gi8j4s39hvcv-python3.14-apprise-2.1.0 \
  /nix/store/r6s691l4c63ywcwzfdg3wd3a0j16jzib-tdarr-server-2.87.01 \
  /nix/store/3dzhc3z7536ks3mgjg0xsvazgc7ay3n0-homeassistant-test-apprise-2026.10.4 \
  /nix/store/5xdka91idrdb4wjp4r5r686sj9hs80qf-sabnzbd-5.1.3 \
  /nix/store/bb4l198g0p3zad74a534am4lcackmqgd-healthchecks-5.0.3 \
  /nix/store/83n44n62zggv3yl8yns09xrn4aa7pk6h-python3.14-apprise-2.1.0 \
  /nix/store/yhiqyiydb5zapk6m337wx5h1136jz8np-nemorosa-0.5.0-dist \
  /nix/store/qida03398mi451anckdqdlahlb0v2p5v-changedetection-io-0.53.6-dist \
  /nix/store/vgrqn9rafy99h5qsvwdlsn7wf1zxkc7a-pinchflat-ngx-2026.10.20 \
  /nix/store/wzpk8yzbxqzzclwqqpllk0dhzmv1fkss-changedetection-io-0.53.6 \
  /nix/store/18bqak4558zmzzbsxd28mcbc2i3dnby3-moonraker-0.10.0 \
  /nix/store/4h04qa4yq2p430hpxkb8pni73fdxvpvs-pinchflat-2025.9.26 \
  /nix/store/394ppinpikg0m7q0jvpb6krwlhzqz3ag-python3.14-apprise-2.1.0-dist \
  /nix/store/m0wv7ppdva950xq8pysvvgarcl7rw9v5-mealie-3.29.0-dist \
  /nix/store/z40cvxd3rmv7bfvdqbvhlxjz9jkx9bg5-python3.14-apprise-2.1.0-dist \
  /nix/store/kk3z8fz588m4k8rikkgvavjhyrkwk89i-mealie-3.29.0 \
  /nix/store/cw3s1mgxy8q7cygz314rq95s7fk68rdn-python3.13-apprise-2.1.0-dist \
  /nix/store/0fhlwm2bpp2ii7dfav96vhnvm8957jqv-tdarr-node-2.87.01
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- borgmatic
- prometheus-borgmatic-exporter
- prefect
- python314Packages.prefect
- python313Packages.prefect
- unifi-protect-backup

  :white_check_mark: 16 packages built:

- apprise
- healthchecks
- moonraker
- nemorosa
- changedetection-io
- pinchflat-ngx
- pinchflat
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

  :x: 6 packages failed to build:

- borgmatic
- prometheus-borgmatic-exporter
- prefect
- python314Packages.prefect
- python313Packages.prefect
- unifi-protect-backup

  :white_check_mark: 16 packages built:

- apprise
- healthchecks
- moonraker
- nemorosa
- changedetection-io
- pinchflat-ngx
- pinchflat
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
