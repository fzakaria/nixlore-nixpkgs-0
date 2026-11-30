From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chirpstack-api: 4.20.0 -> 4.20.2
Date: Mon, 30 Nov 2026 20:06:48 +0000
Message-ID: <595695.c7290427802@nixpkgs.nixlore.dev>
In-Reply-To: <595695@nixpkgs.nixlore.dev>
References: <595695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595695#issuecomment-7290427802
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595695`
Commit: [`b186f601c99db282cb662563355d1ce2770fa579`](https://github.com/NixOS/nixpkgs/commit/b186f601c99db282cb662563355d1ce2770fa579) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b186f601c99db282cb662563355d1ce2770fa579..pull/595695/head))
Merge: [`82ad0372c525d9c96ab4f500d3fb9c4e36c5cfa5`](https://github.com/NixOS/nixpkgs/commit/82ad0372c525d9c96ab4f500d3fb9c4e36c5cfa5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46497566810/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/49md0xhdqb3mg9gmisjfdqjijz0ahfzg-homeassistant-test-thethingsnetwork_lorawan-2026.11.3 \
  /nix/store/bv47mpgmq29ms5zxxqx6vnl6zb6iqli7-python3.13-lorawan-connection-1.3.2 \
  /nix/store/rwri4h0l645wwcvg1vf1yxwfzdgbvskx-homeassistant-test-chirpstack-2026.11.3 \
  /nix/store/zvv1qpa7ywz586vw8blid4yyvz1dwmp7-python3.13-chirpstack-api-4.20.2-dist \
  /nix/store/86n7srk5zj1ab1b9816nw5v4xcd9lz6k-python3.13-lorawan-connection-1.3.2-dist \
  /nix/store/px9mhwiljygk337xzsi7kmxgzz6ywg75-homeassistant-test-lorawan-2026.11.3 \
  /nix/store/kwy9qdd96zxlcjl4rnpl2l5jmsf7ya95-python3.14-lorawan-connection-1.3.2 \
  /nix/store/bns0alq85rninibn65yz1l0q7yrl0alh-homeassistant-test-sensecap_lorawan-2026.11.3 \
  /nix/store/cchc0jbqqjvkb83611xr8dkj94b3hlf0-python3.13-sensecap-lorawan-1.0.0 \
  /nix/store/zzxxz12m21gjiahc40239215rg89qkqc-python3.13-sensecap-lorawan-1.0.0-dist \
  /nix/store/g9y4498544ha8m4c92w6if83jq742rbq-python3.14-chirpstack-api-4.20.2-dist \
  /nix/store/ibvsk7qbm0hvd7hwajv5hvj8gcpjsz87-python3.14-sensecap-lorawan-1.0.0-dist \
  /nix/store/lkgfkjgjifm5vy10xf71qf886s8adrjq-python3.14-chirpstack-api-4.20.2 \
  /nix/store/9cgscxcy3jmiw7y3qzn0xgv8c3gvribl-python3.14-sensecap-lorawan-1.0.0 \
  /nix/store/bxfyrp7vhn19s0xkqx6ajyyllmghhdfq-python3.14-lorawan-connection-1.3.2-dist \
  /nix/store/plyb2b7p9vsd2nyxai80al6cic5fckwi-python3.13-chirpstack-api-4.20.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7z22kgpga7ah6hy470wwlz66q4h203i-python3.14-lorawan-connection-1.3.2-dist \
  /nix/store/i4s22hp2nfl0h1xk4dndlxwg09d30nha-python3.13-chirpstack-api-4.20.2 \
  /nix/store/i5m61hnihf9is51i0m1642hsngihckvx-python3.14-lorawan-connection-1.3.2 \
  /nix/store/3792l358c6838gsgg70ylkxdybdccsbm-homeassistant-test-chirpstack-2026.11.3 \
  /nix/store/y4b5n8hlay5fgqfx0ssbn2za28lkappz-homeassistant-test-sensecap_lorawan-2026.11.3 \
  /nix/store/8i6yp47kpn0r2jppzdqchvjwq20m49cn-python3.14-chirpstack-api-4.20.2-dist \
  /nix/store/ylsip88xg4b3b317b8yc0p5r5kw5ix9x-homeassistant-test-thethingsnetwork_lorawan-2026.11.3 \
  /nix/store/riqxrh52xrb7v5hs2dm6x3q9agm239x3-python3.13-lorawan-connection-1.3.2-dist \
  /nix/store/xnpj7vd4s81x78fnw93h0p2hlc2z9na1-python3.14-sensecap-lorawan-1.0.0 \
  /nix/store/wschcr0i1drxd6g8zpqx28v6xrlrqvj8-python3.13-lorawan-connection-1.3.2 \
  /nix/store/yan93i5y0pz7nq887ij8x1wq1vzfrmzl-homeassistant-test-lorawan-2026.11.3 \
  /nix/store/ivn9g2g3gfap6inmrz81dxpvcqkz6g5d-python3.13-chirpstack-api-4.20.2-dist \
  /nix/store/5h1mkl7dxi0hdpvv18xarb2rjl2k9jw5-python3.13-sensecap-lorawan-1.0.0-dist \
  /nix/store/spm1gpfcwrd3lcqn517x3bcq3si43szc-python3.14-chirpstack-api-4.20.2 \
  /nix/store/jhzzyfrm00dfzv9gh1qfqrh77kskhkpy-python3.13-sensecap-lorawan-1.0.0 \
  /nix/store/qr154503wx7flk9bfks3mx8g6b00gwiv-python3.14-sensecap-lorawan-1.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4zqyg3rh4shxgj7qq5jv549654cpwc2-python3.13-sensecap-lorawan-1.0.0 \
  /nix/store/h573k0ifya6l6dxl03abvjzxsnqm1a0r-python3.14-lorawan-connection-1.3.2 \
  /nix/store/nv5867hxn81di0bym65qsy05ksbrcldm-python3.14-chirpstack-api-4.20.2-dist \
  /nix/store/19ywchipjlavsk0im0gsqyp324swfdq9-python3.14-sensecap-lorawan-1.0.0 \
  /nix/store/lmkjhanpyh9fp1bym8mm8qpz9h0b5fg6-python3.13-lorawan-connection-1.3.2 \
  /nix/store/s6w54rqx2f8xbmxnvyy4zzqpnvj94qwa-python3.14-chirpstack-api-4.20.2 \
  /nix/store/ams3000z1dir1l4xf3bn9dmkd40771j0-python3.14-lorawan-connection-1.3.2-dist \
  /nix/store/i7sjxdjg6dpc64yi0sp8gpb80l5fcb9c-python3.13-chirpstack-api-4.20.2 \
  /nix/store/bc10ahmsab7lhm0wkp3fjvc53mc13sd9-python3.13-sensecap-lorawan-1.0.0-dist \
  /nix/store/9hvhfqhgyc7jr52ainvrmfbdszv5zprl-python3.13-chirpstack-api-4.20.2-dist \
  /nix/store/w70ywpfycr2rc2kinx79ja7vdv1ss6z2-python3.13-lorawan-connection-1.3.2-dist \
  /nix/store/yyzi6szr0fh8grapfla84hivwv1rlyyz-python3.14-sensecap-lorawan-1.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.chirpstack-api
- python313Packages.lorawan-connection
- python313Packages.sensecap-lorawan
- python314Packages.chirpstack-api
- python314Packages.lorawan-connection
- python314Packages.sensecap-lorawan
- tests.home-assistant-components.sensecap_lorawan
- tests.home-assistant-components.thethingsnetwork_lorawan
- tests.home-assistant-components.lorawan
- tests.home-assistant-components.chirpstack

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.chirpstack-api
- python313Packages.lorawan-connection
- python313Packages.sensecap-lorawan
- python314Packages.chirpstack-api
- python314Packages.lorawan-connection
- python314Packages.sensecap-lorawan
- tests.home-assistant-components.sensecap_lorawan
- tests.home-assistant-components.thethingsnetwork_lorawan
- tests.home-assistant-components.lorawan
- tests.home-assistant-components.chirpstack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.chirpstack-api
- python313Packages.lorawan-connection
- python313Packages.sensecap-lorawan
- python314Packages.chirpstack-api
- python314Packages.lorawan-connection
- python314Packages.sensecap-lorawan
