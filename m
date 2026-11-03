From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie-desktop: 10.10.3 -> 10.10.4
Date: Tue, 03 Nov 2026 04:55:35 +0000
Message-ID: <582019.c6595804839@nixpkgs.nixlore.dev>
In-Reply-To: <582019@nixpkgs.nixlore.dev>
References: <582019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582019#issuecomment-6595804839
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582019`
Commit: [`62a809a72d0d9e0a8a95923dfceeef805c90edda`](https://github.com/NixOS/nixpkgs/commit/62a809a72d0d9e0a8a95923dfceeef805c90edda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62a809a72d0d9e0a8a95923dfceeef805c90edda..pull/582019/head))
Merge: [`d1162ae448a6caeb3e51cf575631883322b4c48c`](https://github.com/NixOS/nixpkgs/commit/d1162ae448a6caeb3e51cf575631883322b4c48c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41580367030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kf4kji2kqy8bvf3czb5rf6fvfyrasfxk-budgie-gsettings-overrides \
  /nix/store/i5xdq34g6xlw7njf4vngs2snn7ll8kk7-budgie-analogue-clock-applet-2.3 \
  /nix/store/rlj7y30zr02plwrs1gas7kq2r8h8amp2-budgie-systemmonitor-applet-0.2.1 \
  /nix/store/3vxl1xagr3dzdjimki2dq6dnn7ym13rv-budgie-desktop-10.10.4-dev \
  /nix/store/hqg340h9gl543j13k4vs5s97i5rjdgkk-budgie-control-center-2.1.3-debug \
  /nix/store/lvgn01d131qbxfvhgy68kispicpj2j9z-budgie-desktop-10.10.4 \
  /nix/store/slasky3393bb23ybyqwpasham3gkni49-budgie-desktop-with-plugins-10.10.4 \
  /nix/store/4vdm495xxx20nbfz1fz0q1ril4r7r1vy-budgie-desktop-10.10.4-man \
  /nix/store/1rdxfs7bf33p2vrw66fqy4c4i9w5r1lz-budgie-user-indicator-redux-1.1.0 \
  /nix/store/6h0n97qbwhp37gpjkg3qrw9ccw4rfxad-budgie-control-center-2.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1mjpzxzp7i7yrcf13mhanx4sg3y4wag-budgie-desktop-10.10.4-man \
  /nix/store/hrc72y4ks0f8ihx36v033jg5ywl7q567-budgie-desktop-10.10.4-dev \
  /nix/store/wmc1jdiwnavf4p8lgdilkmdamnmxqmv2-budgie-user-indicator-redux-1.1.0 \
  /nix/store/hrvipf1dlbw0gq44dlmxprfrz65v6ls8-budgie-control-center-2.1.3-debug \
  /nix/store/r6aqqswpdlxznvymp9vb0kar3wvhbay0-budgie-desktop-10.10.4 \
  /nix/store/l96r01arjzx9da3fsdspa8szbpd9dwzf-budgie-gsettings-overrides \
  /nix/store/flik1c62qifv457cvq6jwk2rx7xpx1w6-budgie-desktop-with-plugins-10.10.4 \
  /nix/store/wz45j2jk2h9hsnrvj93pvjsqkqdh9jjv-budgie-systemmonitor-applet-0.2.1 \
  /nix/store/qsr4nv6cbzq8kn4b1mcxvdplnjisnd8r-budgie-control-center-2.1.3 \
  /nix/store/a45m9b739z6wdr4r6qv4iwmglbg2d2mj-budgie-analogue-clock-applet-2.3
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- budgie-desktop
- budgie-analogue-clock-applet
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- budgie-desktop-with-plugins
- budgie-control-center

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- budgie-control-center
- budgie-analogue-clock-applet
