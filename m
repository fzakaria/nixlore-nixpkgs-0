From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trakit: 0.4.0 -> 0.5.0
Date: Tue, 24 Nov 2026 06:43:44 +0000
Message-ID: <592124.c7124230237@nixpkgs.nixlore.dev>
In-Reply-To: <592124@nixpkgs.nixlore.dev>
References: <592124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592124#issuecomment-7124230237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592124`
Commit: [`8d136e39721aa81db83050666d0aa53b29b1a5c3`](https://github.com/NixOS/nixpkgs/commit/8d136e39721aa81db83050666d0aa53b29b1a5c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d136e39721aa81db83050666d0aa53b29b1a5c3..pull/592124/head))
Merge: [`1dcf1ab757196696afe7833229a953bea40dcb4a`](https://github.com/NixOS/nixpkgs/commit/1dcf1ab757196696afe7833229a953bea40dcb4a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45339211711/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nlqbpawdv698aab6sh6k7ii3rmas0n1-python3.14-knowit-0.7.1 \
  /nix/store/8ijkdmwxbq8qpv6wc0gpf5fj61rg06py-python3.14-subliminal-2.8.0 \
  /nix/store/dcsk1vgmjzc5i35lxgv1z4h2c938z4kf-python3.13-knowit-0.7.1 \
  /nix/store/hf5s0rfq8v1l5mr3a1ii33j48sivcs73-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/dd77mdszv8540rg1dv9drmjdmnivv2sf-python3.13-subliminal-2.8.0-dist \
  /nix/store/c1snsy35979imwi91m5dcr5hr3m8ns92-python3.14-pgsrip-0.1.12 \
  /nix/store/0c5jzkjd4yqv5r2gnz2sr82ddhmc5clr-python3.14-knowit-0.7.1-dist \
  /nix/store/iid6drbsa4n24f8aa4w5dnbl7ax95jvg-python3.13-trakit-0.5.0 \
  /nix/store/715jpzqkhjqmwarphd3axbdzz52n8qzb-python3.13-subliminal-2.8.0 \
  /nix/store/jpaz7z5p1fpwc1f0x91zav43a0cvwz4b-python3.14-subliminal-2.8.0-dist \
  /nix/store/vy6hn005n4r7wpsypmcknp6pyx220rqy-python3.14-trakit-0.5.0-dist \
  /nix/store/ibhjki833nqb69g3pp1z88xb49rwimip-python3.13-pgsrip-0.1.12 \
  /nix/store/a0w349hpd4fnij132958vpa953xpihv0-pgsrip-0.2.1 \
  /nix/store/jn23f9g2kf9b1jjcy4bai3qqqqhyhprb-python3.13-trakit-0.5.0-dist \
  /nix/store/nr8ylyaacw375aqajwp4rd62z6y1w8f1-flexget-3.22.10-dist \
  /nix/store/9vl31nyywa8wichg5mr02k9paxcfavn9-python3.14-trakit-0.5.0 \
  /nix/store/54mq7jyw35719glylwp6f1r4vdaffhyj-python3.13-pgsrip-0.1.12-dist \
  /nix/store/wify5bhdv8yn3k6w6vqhribxi5dlsxgx-fastflix-6.3.2 \
  /nix/store/524sdqd761y27gl419ccjn02z682r2q1-pgsrip-0.2.1-dist \
  /nix/store/y8rj574298nayqmni71vf709vclmy99q-flexget-3.22.10 \
  /nix/store/hgqp6fz2yp6vm8zn76bjafijnp9kjm4f-fastflix-6.3.2-dist \
  /nix/store/3iix06w9axs2bbkkpjn8lsb27nwdl012-python3.13-knowit-0.7.1-dist \
  /nix/store/01qdgk36174rvl2n0jqkin5b9mhc0ybf-python3.14-pgsrip-0.1.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kgflww2w8mi3w1qvhh81vdv3vs1rw67a-python3.13-trakit-0.5.0-dist \
  /nix/store/wybmzxxq3l9ghrbwx3p6mqgnldxsqwpa-python3.14-knowit-0.7.1 \
  /nix/store/m9lpvbmivifv1bl4jfrpm8c9r07f1kcj-python3.13-trakit-0.5.0 \
  /nix/store/fcnmiqn9xgxxg2j9w307mw79y46nfz94-python3.13-knowit-0.7.1-dist \
  /nix/store/yc9bdz4iy71yfzd89hh0jnbjyjgfq8ms-flexget-3.22.10 \
  /nix/store/lnr6g5jvimpyygsfj51iwalzv0km1a0n-python3.13-pgsrip-0.1.12 \
  /nix/store/w07zmbjnv5a2xx8zvc1nz7kvig563w3y-python3.13-pgsrip-0.1.12-dist \
  /nix/store/xgk9k03xgv3ak4qzcrd8k0dm6gvbp7y7-pgsrip-0.2.1 \
  /nix/store/9gk38z19gxh264gam5wh6w9zi90k6hfq-pgsrip-0.2.1-dist \
  /nix/store/ifdfzv163szggjcnnl0biiqsmn5q3p8g-python3.14-pgsrip-0.1.12 \
  /nix/store/dzc9yk9rnnnijlp8jwh5ykx8yibv26fn-python3.14-knowit-0.7.1-dist \
  /nix/store/z9d120cd7zrbpxxb2gas0m7ni7qw6y69-python3.13-subliminal-2.8.0-dist \
  /nix/store/8m6i4npvpdbc8l9dhi52q1illdk6ps8n-python3.13-subliminal-2.8.0 \
  /nix/store/n5fscx8q5hffwqjm07gfw0qgh1s8f61k-python3.14-trakit-0.5.0-dist \
  /nix/store/zyj9qdignjwfbzppl61q5x10njz9dqcb-fastflix-6.3.2 \
  /nix/store/jx3l36y7bgxd7384qz61mr455q3ccawq-python3.13-knowit-0.7.1 \
  /nix/store/4z81ngg1srg4pnf3gcwck5759wxnsam6-python3.14-subliminal-2.8.0 \
  /nix/store/l5bbiwmrkb4vvin967x0qrvd67pnch5r-flexget-3.22.10-dist \
  /nix/store/58n709vwpyj0w7kvxvgx53q68kr8wlx5-fastflix-6.3.2-dist \
  /nix/store/nmhm7rsvwl0s4jwrlrq5gy15vcka76ac-python3.14-pgsrip-0.1.12-dist \
  /nix/store/hkmaapfki7mal1pq13d3i55dcn1rp4b4-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/2i6qkln03wrld2jylpsq029gj1yqv4y5-python3.14-trakit-0.5.0 \
  /nix/store/dc92qpq0rxxgv4nbvsw331l6fp1xhrl6-python3.14-subliminal-2.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84fdvxind83236q3sflw5r4wngfiz453-python3.13-subliminal-2.8.0 \
  /nix/store/3xzwv1hg19j0znzr8z9fmylvl30y4ayq-python3.14-subliminal-2.8.0-dist \
  /nix/store/8fhdwxhj20xh2hlvxfbi9wkfqyh04dz3-python3.14-trakit-0.5.0-dist \
  /nix/store/k6xwp9biar2j2x4ss49w8r0lpzca2vj4-python3.14-trakit-0.5.0 \
  /nix/store/3i6hfb9adz3i32w9prkb3z0bz6a3jv27-python3.13-trakit-0.5.0 \
  /nix/store/9dc4vhajl71l3klrl7amg6r281j5x7y9-python3.13-knowit-0.7.1 \
  /nix/store/yc4r33f0yn5bmwr1zy3gzswz9hsawaf0-python3.13-trakit-0.5.0-dist \
  /nix/store/w1b1zfrd2h7ykjhg7q25gg5z0vsslnq7-python3.14-knowit-0.7.1 \
  /nix/store/z1nz277gqb5hkb65xpc4kxvp9anpqsf9-pgsrip-0.2.1-dist \
  /nix/store/fcy2r69ykv360qk6nrlxixyirn7qs3bv-flexget-3.22.10-dist \
  /nix/store/c2cy50csmv8rn9bkdkg3gm03jraw8718-flexget-3.22.10 \
  /nix/store/590wcflxqvyvw3hna1i3g0s63b1ig2dq-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/7jp2an1fficnv6fa9p5xzj1ijhz2a6pc-python3.14-knowit-0.7.1-dist \
  /nix/store/ac57clspndrz88a8425gwfb13m4wv91h-pgsrip-0.2.1 \
  /nix/store/5zrbwax8mf531h1g7wkbdj3lszaqn1nx-python3.14-subliminal-2.8.0 \
  /nix/store/wf3bwfv4aymp9h418f9ba7is8js0ys2z-python3.13-pgsrip-0.1.12-dist \
  /nix/store/09fam85wpyrrnz5xm9bipkgdrx8m1j2s-python3.14-pgsrip-0.1.12-dist \
  /nix/store/iq0wzw2qn137lf26iqi5r3ka7cpv951h-python3.13-pgsrip-0.1.12 \
  /nix/store/yixn0942ll7h8226bizcmkfs852sfh10-python3.13-knowit-0.7.1-dist \
  /nix/store/szhnrm66q3pqyr6nsqsfwlgpb5m24kh9-python3.13-subliminal-2.8.0-dist \
  /nix/store/dgjyz3j7q2py24pyhlpb1dwh8ijbkj7n-python3.14-pgsrip-0.1.12
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- fastflix
- pgsrip
- python313Packages.knowit
- python313Packages.pgsrip
- flexget
- python313Packages.trakit
- python314Packages.knowit
- python314Packages.pgsrip
- python314Packages.subliminal
- python314Packages.trakit
- mpvScripts.autosub
- python313Packages.subliminal

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- fastflix
- pgsrip
- python313Packages.knowit
- python313Packages.pgsrip
- flexget
- python313Packages.trakit
- python314Packages.knowit
- python314Packages.pgsrip
- python314Packages.subliminal
- python314Packages.trakit
- mpvScripts.autosub
- python313Packages.subliminal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- flexget
- mpvScripts.autosub
- pgsrip
- python313Packages.knowit
- python313Packages.pgsrip
- python313Packages.subliminal
- python313Packages.trakit
- python314Packages.knowit
- python314Packages.pgsrip
- python314Packages.subliminal
- python314Packages.trakit
