From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-socketio: 5.6.1 -> 5.7.2
Date: Fri, 30 Oct 2026 16:52:30 +0000
Message-ID: <572031.c6528343510@nixpkgs.nixlore.dev>
In-Reply-To: <572031@nixpkgs.nixlore.dev>
References: <572031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572031#issuecomment-6528343510
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572031`
Commit: [`94406a69a31d667f1bf9efbbe06cf403511affa0`](https://github.com/NixOS/nixpkgs/commit/94406a69a31d667f1bf9efbbe06cf403511affa0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94406a69a31d667f1bf9efbbe06cf403511affa0..pull/572031/head))
Merge: [`2726d10acdaf229842eb8a63b48d2c402e3d1775`](https://github.com/NixOS/nixpkgs/commit/2726d10acdaf229842eb8a63b48d2c402e3d1775)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41087128840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2nbvx2g9j810xkg94p471wbch0sk4qq-powerhub-2.0.10-dist \
  /nix/store/69zlvpncrmwnw3y5i92kzc35xy2nzsfi-python3.13-flask-socketio-5.7.0 \
  /nix/store/ai9jly97f5mpdqxkpzap74d071h32bzc-pgadmin-9.18 \
  /nix/store/ibks9idwdi0gdlpqrgz9cnl32wx92w63-pgadmin-9.18-dist \
  /nix/store/q9ar0vsp8cra9n2zp4jdvvm2nipinzm1-onionshare-cli-2.7 \
  /nix/store/c0j6fp9psnx4ymfyxasdwrzhisyb7m7c-gdbgui-0.15.3.0 \
  /nix/store/64v4cbx8pgxpr9h5903prrcbik3ypqm1-changedetection-io-0.53.6-dist \
  /nix/store/z8ghpshrmksnl0vw3hc9aizxm6ggba67-gdbgui-0.15.3.0-dist \
  /nix/store/946mx4ig4w4v2yjw937prpqg212z8a8q-shelfmark-1.4.0 \
  /nix/store/93v5d2cibkjrzyf5v00572z24nzivlkn-btrpa-scan-0.6.0-unstable-2026-02-18-dist \
  /nix/store/ybgkwj9dfjxkcx13grzkpw3fnmpb2jhq-onionshare-2.7-dist \
  /nix/store/48ifvk85z8xrpjv9xg0nyla2s10m6w35-python3.14-flask-socketio-5.7.0 \
  /nix/store/q4mhlgylk13h4sccym7szbwfwnhha29x-pgadmin-9.18 \
  /nix/store/l5id8670s6gxsbi2yg4l3hmnxhn7csdm-python3.13-flask-socketio-5.7.0-dist \
  /nix/store/bn77zz1x4crgc7x61zm0615qhw9rj32s-pgadmin-9.18-dist \
  /nix/store/2vimfascdv0i398sxk4ivhpazb78qlv0-powerhub-2.0.10 \
  /nix/store/zc5y6jj4gxdyggl46lrgv19cwnhfwv84-onionshare-2.7 \
  /nix/store/szqy3wl1w4yx2dgjhlaifnlhhgr4w19w-btrpa-scan-0.6.0-unstable-2026-02-18 \
  /nix/store/0i6qcphjzv9gnfdfsxvir4qa8yrlj770-python3.14-flask-socketio-5.7.0-dist \
  /nix/store/4la17cd9nchzgm6h5h757xj5pchwf6w0-onionshare-cli-2.7-dist \
  /nix/store/jzscq5hwhdsa45ycb4ggfrjs79znj9la-changedetection-io-0.53.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zq4v3frlsnpyrq5agh59isy46zbz665g-onionshare-cli-2.7-dist \
  /nix/store/882jp84vfmp2gxw1526zmh5s4c8s0b5r-python3.14-flask-socketio-5.7.0 \
  /nix/store/n37l461vaf5hr0lwhzwnbni8baln1cvv-pgadmin-9.18 \
  /nix/store/6i3sw2lskwsmsa9wn9qlnsmdmxk7fjxc-powerhub-2.0.10-dist \
  /nix/store/7ghb97nj9px8x32jr432hkrj58lj74qn-shelfmark-1.4.0 \
  /nix/store/5s95llprywqmln9bgshrcvpfqvyvvm5b-onionshare-cli-2.7 \
  /nix/store/shr7am23vxir0rnrvvqykf7pffmp10nb-pgadmin-9.18-dist \
  /nix/store/fpy97h4767a24wdsjd4ql25pvfv0qsil-onionshare-2.7 \
  /nix/store/573pmqri5v4s3h6qsrmmg6jrgnjq5kmn-changedetection-io-0.53.6-dist \
  /nix/store/lvw69d82r2lclpbig2614jqjmxb2f0fi-powerhub-2.0.10 \
  /nix/store/r4syica4p58yz11x9b47dpa4m61agvg6-changedetection-io-0.53.6 \
  /nix/store/xqjd4xlr0xv2qrgl5dwbwhg1lzhw6l7n-python3.14-flask-socketio-5.7.0-dist \
  /nix/store/sanggzgd04wzihx2zclbra8lcy8mpxff-gdbgui-0.15.3.0 \
  /nix/store/9s4v15pfrzkxfxdja4820bzqqj7pqyr7-pgadmin-9.18-dist \
  /nix/store/q717b6qb8kxp87ccsnq7dc9hpzrg0ryi-python3.13-flask-socketio-5.7.0-dist \
  /nix/store/4r5zhhn3f469c6yfyk6n50s2njgsv2xf-btrpa-scan-0.6.0-unstable-2026-02-18-dist \
  /nix/store/8r9idl4655nzsbp0v5d315fjqb990571-gdbgui-0.15.3.0-dist \
  /nix/store/a7fwi5i626y3mqxddjs4fvvfp249qn3i-btrpa-scan-0.6.0-unstable-2026-02-18 \
  /nix/store/x2fjr58j5cy6j2hs375w76cl5fr9lyn2-onionshare-2.7-dist \
  /nix/store/ln4168axx50bj1hvc2l47w6c6ck0r3c2-pgadmin-9.18 \
  /nix/store/59yda6cs0274mzk3ip6n1iabjmazq3s2-python3.13-flask-socketio-5.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8bkpv5gbbhxjc6wyrs2s1pi06p2sfgnl-python3.14-flask-socketio-5.7.0-dist \
  /nix/store/sbqpdmjik1iv2nfa691dr10wbylj7wr2-gdbgui-0.15.3.0-dist \
  /nix/store/67szhwl5h434g0x2xb5x8xrllli0cibv-powerhub-2.0.10 \
  /nix/store/z8rkwmf9ff0kdsi89k4w5aahc0prjdj9-btrpa-scan-0.6.0-unstable-2026-02-18 \
  /nix/store/mqq59b989m1gnvdknwvqf8mn78k44ckz-python3.13-flask-socketio-5.7.0 \
  /nix/store/r49gkqgjgrs4ifvikisyw6hd1khzr144-shelfmark-1.4.0 \
  /nix/store/6c6wpfk85q1i84iia73jng3jkvwqhkd8-python3.14-flask-socketio-5.7.0 \
  /nix/store/wvmncn28d288k7rrzafqqirhm4cssd56-changedetection-io-0.53.6 \
  /nix/store/rkal33nyj6aisfdwa8gxvk49zdyvhxyk-btrpa-scan-0.6.0-unstable-2026-02-18-dist \
  /nix/store/qgl9mf1kh69zvyymdpzg0dick8wa34qi-powerhub-2.0.10-dist \
  /nix/store/bpf8jrgr7fdsxsbh9hj304yfx0ynb5y2-gdbgui-0.15.3.0 \
  /nix/store/ny69agpqgsmlr8a7lph6i7xkvvw4lsr3-python3.13-flask-socketio-5.7.0-dist \
  /nix/store/p273rq8f4khq9dggsdaapxqnq2bhcbm8-changedetection-io-0.53.6-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- ttnn-visualizer

  :white_check_mark: 11 packages built:

- btrpa-scan
- gdbgui
- onionshare
- pgadmin4
- changedetection-io
- powerhub
- onionshare-gui
- python314Packages.flask-socketio
- pgadmin4-desktopmode
- shelfmark
- python313Packages.flask-socketio

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ttnn-visualizer

  :white_check_mark: 11 packages built:

- gdbgui
- onionshare
- btrpa-scan
- pgadmin4
- changedetection-io
- powerhub
- pgadmin4-desktopmode
- python314Packages.flask-socketio
- onionshare-gui
- shelfmark
- python313Packages.flask-socketio

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- onionshare
- pgadmin4
- pgadmin4-desktopmode

  :white_check_mark: 7 packages built:

- btrpa-scan
- changedetection-io
- gdbgui
- powerhub
- python313Packages.flask-socketio
- python314Packages.flask-socketio
- shelfmark
