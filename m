From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oci: 2.165.1 -> 2.168.1
Date: Sat, 31 Oct 2026 16:13:46 +0000
Message-ID: <451122.c6545914572@nixpkgs.nixlore.dev>
In-Reply-To: <451122@nixpkgs.nixlore.dev>
References: <451122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451122#issuecomment-6545914572
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 451122 --eval local`
Commit: [`cd143cffa9a004321a881f4a4175c37a56f3d305`](https://github.com/NixOS/nixpkgs/commit/cd143cffa9a004321a881f4a4175c37a56f3d305) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd143cffa9a004321a881f4a4175c37a56f3d305..pull/451122/head))
Merge: [`4467be018aee54a9d33eb67b3c2f93e0ea62aa25`](https://github.com/NixOS/nixpkgs/commit/4467be018aee54a9d33eb67b3c2f93e0ea62aa25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41213433170/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q9wi5rlhlflqdh3c9wfxriig658zpy3b-python3.13-oci-2.168.1 \
  /nix/store/28l6ahp6giz57wfil1gp4cap2s3fgiv0-scoutsuite-5.14.0-dist \
  /nix/store/s44vp6rrcjmn6750j8kp716vm3j38vrf-python3.14-ocifs-1.3.1-dist \
  /nix/store/asl24s3h72d8ixpd3j183scy2rwlns44-python3.13-ocifs-1.3.1-dist \
  /nix/store/5c2d0c7q04z2xq63vp1ls7212x359lvz-python3.13-certbot-dns-ovh-5.6.0-dist \
  /nix/store/gv5qfjz0a76jrc12az0446ffq47pv0d5-python3.13-dns_lexicon-3.16.1-dist \
  /nix/store/9rnq2ckcwldl5m1dh2l80s3sqiggy2cw-prowler-5.47.0 \
  /nix/store/b7wls9kz6zmglfky8zx9wkajrns28g2a-python3.14-dns_lexicon-3.16.1 \
  /nix/store/xcljqhr8aq17x3fjhmawqbzglfg43wwx-python3.13-oci-2.168.1-dist \
  /nix/store/n64xpzm2bdbc4rfz37nz3vzxhxa3wrgy-oci-cli-3.95.1 \
  /nix/store/iaqp3dblf02cs6lgli7ilj8k575wf736-ocinferno-0.6.2-unstable-2026-08-03-dist \
  /nix/store/krhdk7n8s89qc68dx5wv70l6kv6rwr1c-python3.14-ocifs-1.3.1 \
  /nix/store/7bvn42f3icpl4b951r7h2nkgafyinp3x-python3.14-dns_lexicon-3.16.1 \
  /nix/store/r7360q2v3y9pyqcnk6z4c682bp74jr56-python3.14-oci-2.168.1-dist \
  /nix/store/cnncz9z4c5573z12knf3da24mccdgpi8-python3.14-oci-2.168.1 \
  /nix/store/2cxs4lpy3l1hxnn9f0d9jwrjwc0ilpjc-python3.14-certbot-dns-ovh-5.6.0 \
  /nix/store/2h0dxxh2y34khcac2h6bvp0qha8bqh50-prowler-5.47.0-dist \
  /nix/store/kmyxd0chhjzy6fvf3xylcvyr64vgyzq2-python3.14-dns_lexicon-3.16.1-dist \
  /nix/store/21x1r345kz2gpnkzv8qwjwbwkyspc0na-ocinferno-0.6.2-unstable-2026-08-03 \
  /nix/store/423zgrd16l48zd0h2ilmh76ky7y47d5s-python3.13-certbot-dns-ovh-5.6.0 \
  /nix/store/yagyrqx2gnmpxg8a6xwwqgjnpz7wypnl-python3.14-dns_lexicon-3.16.1-dist \
  /nix/store/hlrilik5k6p176w116ml61wy4002limw-python3.13-dns_lexicon-3.16.1 \
  /nix/store/23dhnizjmsvb0nfxzc3ghg1dvl7i4aiz-python3.13-ocifs-1.3.1 \
  /nix/store/f8cks8q9xf4rmk9mfa3cvjplnrxs3m86-python3.14-certbot-dns-ovh-5.6.0-dist \
  /nix/store/xrmzb7d3awcx8zhxgvlknj1rdgz3x896-certbot-with-plugins-5.6.0 \
  /nix/store/a17dzr8jp78waxbpakjzl90p979a3vxa-scoutsuite-5.14.0 \
  /nix/store/ql3gwknjy9qdr7mb7gd204f9fs44xbzy-oci-cli-3.95.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jkb5wx3wpxsh42z8qbynjnpjc7kbkr9-python3.14-dns_lexicon-3.16.1 \
  /nix/store/6lrkcl5gacyrbqdswlqjzyw3zg79s13l-prowler-5.47.0 \
  /nix/store/9039p04sl3jwql774iqhbas8lxb49m42-prowler-5.47.0-dist \
  /nix/store/vf7iwwbhfxrr0clymvwvl6630fgrks14-python3.14-oci-2.168.1-dist \
  /nix/store/d5y45gjhrpva4mfmx8hwx1j40kc21rih-oci-cli-3.95.1 \
  /nix/store/f00vpgndddw1lm5ji1i3qcs2x8na3709-python3.14-certbot-dns-ovh-5.6.0 \
  /nix/store/8g0v16knzg93awjirk9r2kmjjhk5bbmv-python3.13-ocifs-1.3.1 \
  /nix/store/f3yizxbkw1ldhp8c78fdifzi8wni9vc6-python3.13-certbot-dns-ovh-5.6.0 \
  /nix/store/8sf28h0giycn2klls8lm64zzzwij56gk-ocinferno-0.6.2-unstable-2026-08-03 \
  /nix/store/wqrjvjsx1q3qfa788lsxgbxdnvp5gcql-python3.14-dns_lexicon-3.16.1-dist \
  /nix/store/pndf90gbv16snkg2a3mjk37zblrqh7r3-ocinferno-0.6.2-unstable-2026-08-03-dist \
  /nix/store/2p2rwk2kqag5mfskq1lz8p2bimxhaqdf-python3.14-ocifs-1.3.1 \
  /nix/store/gy9nywbdldsfjxkmwi826xnkn3a3aybp-python3.13-dns_lexicon-3.16.1 \
  /nix/store/zjw0kgg5765kbynznbkbx9rxw621fzqn-python3.13-oci-2.168.1-dist \
  /nix/store/77p95m1whc2lzz66qb6hx285mwjh613r-scoutsuite-5.14.0 \
  /nix/store/kia4l936lxpf6cpspb4w4b6wny08gaq9-python3.13-certbot-dns-ovh-5.6.0-dist \
  /nix/store/jb7sfa9c43wydlz798g9shcb7jxxvz66-python3.13-dns_lexicon-3.16.1-dist \
  /nix/store/7rawhwkfnq5fq751gy0p7rwasygrvqrx-python3.14-certbot-dns-ovh-5.6.0-dist \
  /nix/store/wfq35m9kgbk275lpbp6mnqbvfx09qyhm-certbot-with-plugins-5.6.0 \
  /nix/store/vzp3mav1x08izqi2gyb3yqa8cl7chqvy-python3.14-oci-2.168.1 \
  /nix/store/a7z38c8qvcq71fx4h4xhjw4zig6f23sq-python3.14-dns_lexicon-3.16.1 \
  /nix/store/85sbsm1b1fh8n8rivr8nv6r203w0w7ng-scoutsuite-5.14.0-dist \
  /nix/store/7r0cp0y6w7kh1r92qlfwplr5n1i9mwgq-python3.13-ocifs-1.3.1-dist \
  /nix/store/14f4y025nxnj59rkkya5jqq40axgkn6r-python3.14-dns_lexicon-3.16.1-dist \
  /nix/store/1ylqv5yd4v3668sjhjsfpv3lk17k8mkx-oci-cli-3.95.1-dist \
  /nix/store/40kvicqncvf2bb7n8bs3ddqmsbsfm62x-python3.14-ocifs-1.3.1-dist \
  /nix/store/7jsxq5k49cg35rlaj4z5fyg2mwhyq041-python3.13-oci-2.168.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qsdpba2fpwiiz9x83br5cmlp8cllsh8c-python3.14-dns_lexicon-3.16.1-dist \
  /nix/store/ggrd4cqwgh4r4jdgbr5mkzi0kq861wn0-scoutsuite-5.14.0 \
  /nix/store/6d9qfp4rny5qgnnrnabxyld29m0awf39-ocinferno-0.6.2-unstable-2026-08-03-dist \
  /nix/store/7rlr157ny8135dmrdpcsmzsamx5rq7jv-python3.14-dns_lexicon-3.16.1-dist \
  /nix/store/4qhncjw4vhvgc1b40394x3s7jip8x8w9-certbot-with-plugins-5.6.0 \
  /nix/store/ix7mc828i6vf0rv51pyqgw1dwm25mswz-prowler-5.47.0-dist \
  /nix/store/n0mznnzy2z11y75m7fglsff8sx0rha9h-python3.13-dns_lexicon-3.16.1-dist \
  /nix/store/0h7fcamqcpgk1zsv1abdv7qapivw5i2s-python3.14-certbot-dns-ovh-5.6.0-dist \
  /nix/store/79qm0jyjhjppv94my81n18w6xdpb89xl-python3.13-ocifs-1.3.1-dist \
  /nix/store/svv12m33anik6k9s8sl1rz1dr9bjdcwx-python3.13-ocifs-1.3.1 \
  /nix/store/vfc0bwsxjh0s9z8pxxjgvs1pfjndis4n-prowler-5.47.0 \
  /nix/store/1z4qn6axsfnjxn4b3hh70hv8y124fds6-oci-cli-3.95.1-dist \
  /nix/store/4mpbyg8d071l8lrg9wn08gq87g2scp7v-python3.14-oci-2.168.1-dist \
  /nix/store/8rfrsw17nqbjxfwsj7nq710qjfym72xm-python3.14-certbot-dns-ovh-5.6.0 \
  /nix/store/ih3w09ky50y2cs79hmpdpx4q2rqg2b56-oci-cli-3.95.1 \
  /nix/store/5nl21xg2n3r7dv5qshfdp4fbbz30v4k6-scoutsuite-5.14.0-dist \
  /nix/store/z41j9mh0ya916wshfqvhwx8gmas86kla-python3.13-certbot-dns-ovh-5.6.0-dist \
  /nix/store/s5lh5lczwxnm3fhpp9iqqzrjrwh8kgxl-python3.13-dns_lexicon-3.16.1 \
  /nix/store/skk5f972ny8bh98fxlfqvc4592biradw-python3.13-certbot-dns-ovh-5.6.0 \
  /nix/store/x34yyrsjgpjgmfcvph2mzfn3k697wvcm-python3.14-oci-2.168.1 \
  /nix/store/sik2353gq09qsnkjabp73zqcwkm0zh37-python3.14-dns_lexicon-3.16.1 \
  /nix/store/l4kkmk2kbcyb4zakln2zf2y8wc9q8vnf-ocinferno-0.6.2-unstable-2026-08-03 \
  /nix/store/knkzids787qn93wvzgay304qmvbm9mg7-python3.14-dns_lexicon-3.16.1 \
  /nix/store/jv0l25fi6yhaw85fk1dy1hy1xkmm9bs3-python3.14-ocifs-1.3.1 \
  /nix/store/z9wp3rpa33b7krm8i9p443yc8qaia72r-python3.13-oci-2.168.1-dist \
  /nix/store/nszp68xk2accs9jxladfaglng740yp1y-python3.14-ocifs-1.3.1-dist \
  /nix/store/k0sznfqqcxapaszcnys595ncqj1cyidm-python3.13-oci-2.168.1
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- oci-cli
- ocinferno
- lexicon
- certbot-full
- python313Packages.dns-lexicon
- python313Packages.oci
- python313Packages.certbot-dns-ovh
- python314Packages.certbot-dns-ovh
- python314Packages.dns-lexicon
- python314Packages.oci
- python313Packages.ocifs
- python314Packages.ocifs
- scoutsuite
- prowler

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- oci-cli
- ocinferno
- lexicon
- python313Packages.certbot-dns-ovh
- python313Packages.dns-lexicon
- python313Packages.oci
- python313Packages.ocifs
- python314Packages.certbot-dns-ovh
- python314Packages.dns-lexicon
- python314Packages.oci
- python314Packages.ocifs
- certbot-full
- scoutsuite
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- certbot-full
- lexicon
- oci-cli
- ocinferno
- prowler
- python313Packages.certbot-dns-ovh
- python313Packages.dns-lexicon
- python313Packages.oci
- python313Packages.ocifs
- python314Packages.certbot-dns-ovh
- python314Packages.dns-lexicon
- python314Packages.oci
- python314Packages.ocifs
- scoutsuite
