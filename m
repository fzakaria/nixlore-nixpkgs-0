From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wtforms_3_3: 3.3.1 -> 3.3.2
Date: Thu, 12 Nov 2026 15:07:02 +0000
Message-ID: <587197.c6827327444@nixpkgs.nixlore.dev>
In-Reply-To: <587197@nixpkgs.nixlore.dev>
References: <587197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587197#issuecomment-6827327444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587197`
Commit: [`0e12bcef2d20c28b1253a9928e763b3cf6133bc5`](https://github.com/NixOS/nixpkgs/commit/0e12bcef2d20c28b1253a9928e763b3cf6133bc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e12bcef2d20c28b1253a9928e763b3cf6133bc5..pull/587197/head))
Merge: [`ba9e72e3ec2876a5f93ecdaf32ca96a421ee75b2`](https://github.com/NixOS/nixpkgs/commit/ba9e72e3ec2876a5f93ecdaf32ca96a421ee75b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43241997715/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zlpvavqnsvnc9k82abi7bd7n53b0v2x-python3.13-flask-wtforms-htmx-0.1.0-dist \
  /nix/store/2734iil15kwiqapxi3dc8kbbdvx7w0hj-python3.14-wtforms-htmx-0.1.3 \
  /nix/store/ynwb3c82f8g6w5cncaxzrv12jkajq22f-python3.14-wtforms-htmx-0.1.3-dist \
  /nix/store/zyypj1z7vkmwyns7filwgf4qzhbdmq7w-python3.14-wtforms-3.3.2-dist \
  /nix/store/6q9k24yy7ivqy0rvxk9p5xcy2b14dkf0-python3.14-wtforms-htmx-components-0.3.0-dist \
  /nix/store/vijj1x1mmpzxd78abvzv6ck35cm9ijjc-python3.13-flask-wtforms-htmx-0.1.0 \
  /nix/store/mj71z36y2fawbdcvs2fdsyzv7y574zcv-python3.14-flask-wtforms-htmx-0.1.0-dist \
  /nix/store/csh38xxs6fv6iyc5yx8rdg1vgaanlyg2-python3.13-wtforms-htmx-components-0.3.0-dist \
  /nix/store/g6zqfqdds2ykvsayv0w010yilziqwq4r-python3.13-wtforms-htmx-0.1.3-dist \
  /nix/store/k5460vq1d5ibwc6wmpibfsn793kafba5-python3.13-wtforms-htmx-0.1.3 \
  /nix/store/2ix4rlcrh8302pa8iyb391j327f3b0mi-python3.14-wtforms-htmx-components-0.3.0 \
  /nix/store/i2dvlm0b2jxgk12hyzk562xl9rns7b2k-python3.14-flask-wtforms-htmx-0.1.0 \
  /nix/store/6d212ji74gzprhgspzlhsbs89rlc3dix-python3.14-wtforms-3.3.2 \
  /nix/store/gbdn9sws06mk97jhmb2vvp1iy54pfa1h-python3.13-wtforms-htmx-components-0.3.0 \
  /nix/store/s5dq7mh4i9y6zkxxfcjvvw1j70vrsvi1-python3.13-wtforms-3.3.2 \
  /nix/store/abmfgb8m1w8dfaaxc45qrcxv867l7mj9-python3.13-wtforms-3.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rp5zh1bm5m6r6jywx321y8aamsh9z2mw-python3.13-flask-wtforms-htmx-0.1.0-dist \
  /nix/store/cbxf9f337zml3z5wyj72aqb11ns8ycmg-python3.14-flask-wtforms-htmx-0.1.0 \
  /nix/store/5q35dvcif0pa70ryafsj4jsxh46ijghj-python3.13-flask-wtforms-htmx-0.1.0 \
  /nix/store/lbmfi0dbwvaqlyyn2c9lhbh1y613vc3b-python3.13-wtforms-htmx-components-0.3.0 \
  /nix/store/w7kjwdqs2fka8q9p9i5i26pcznljc0nn-python3.13-wtforms-3.3.2-dist \
  /nix/store/vnvrqjafx7l2qniazlra78pxifw6wy6r-python3.14-wtforms-htmx-0.1.3 \
  /nix/store/pgpc0q8mcnjvj4jpa3qc4lazbg4wfpmy-python3.13-wtforms-htmx-0.1.3-dist \
  /nix/store/7by64h39agsw37lh358a9zxq47ribprv-python3.14-wtforms-3.3.2-dist \
  /nix/store/p4hvwj7v0zwp82d0l8l7jimbf82w4q83-python3.14-flask-wtforms-htmx-0.1.0-dist \
  /nix/store/a169iz2ip7j8a645mk42j6rkjlfxqw3d-python3.13-wtforms-htmx-components-0.3.0-dist \
  /nix/store/dm9n8m8kpdqm4g31rq3fg6bzpgydkwga-python3.14-wtforms-3.3.2 \
  /nix/store/z0j5mn27h5p8qnl6kjkx8dc2ajll12sk-python3.14-wtforms-htmx-components-0.3.0 \
  /nix/store/7wkw0fz0irg16jhrnxg213w4m3q03wfx-python3.14-wtforms-htmx-components-0.3.0-dist \
  /nix/store/yg1h9h2h2aalhmwvhswnjrhlmh8qxm7l-python3.13-wtforms-3.3.2 \
  /nix/store/1mrhxqghp1vhggf9k99z3456ya6cyj52-python3.13-wtforms-htmx-0.1.3 \
  /nix/store/jfnlm2qkn9xy22dbb57dlydiw5nmrv6r-python3.14-wtforms-htmx-0.1.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9nh8r37s66456fmsvas4hiqigmzl3r6-python3.14-wtforms-htmx-components-0.3.0-dist \
  /nix/store/k02ln5r5a69dxhcf4fmyiw9n7kg63vq0-python3.14-wtforms-htmx-components-0.3.0 \
  /nix/store/8m30xy6jvrdj2izp80c1cb18s3giwfps-python3.13-wtforms-htmx-components-0.3.0-dist \
  /nix/store/z4m39y7fmin0pg83r61cx4lsnprxxhcv-python3.14-wtforms-3.3.2 \
  /nix/store/kqzdilcwwiygb7sm3ks2jzq4g1xfap5v-python3.13-wtforms-htmx-components-0.3.0 \
  /nix/store/k739cplha9h8y592k3lq0k2ar6zi96g2-python3.13-wtforms-3.3.2 \
  /nix/store/fhfv5vzrp2hxisg7blhnffbb9v2qg45v-python3.13-wtforms-htmx-0.1.3 \
  /nix/store/yfy5w7297kfjf035qq29fig73k2p67xs-python3.13-flask-wtforms-htmx-0.1.0 \
  /nix/store/10wkwzbhpff0cd9703l5dwi9mx2dls6a-python3.14-wtforms-3.3.2-dist \
  /nix/store/dyc4fij4mb4wc00jcs61p8i99ki57v1s-python3.13-flask-wtforms-htmx-0.1.0-dist \
  /nix/store/7brjwr5w3q2m9f6pksxrpi7k34802njl-python3.14-flask-wtforms-htmx-0.1.0 \
  /nix/store/4r6y7crk21f2k92kmmjp02d8cgg2bf66-python3.14-wtforms-htmx-0.1.3-dist \
  /nix/store/5pvkmls2101xg7sjqzp26hsn2s3q61nh-python3.14-wtforms-htmx-0.1.3 \
  /nix/store/0ilvzbq3fcsdbwah0znvsjhykhj9jwkh-python3.13-wtforms-htmx-0.1.3-dist \
  /nix/store/56kjmqxssxc67x7b6w5zkjn0qhax198l-python3.13-wtforms-3.3.2-dist \
  /nix/store/36vkqiz65hym57inl01rwfa6zn08n5xh-python3.14-flask-wtforms-htmx-0.1.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- canaille

  :white_check_mark: 8 packages built:

- python313Packages.wtforms-htmx
- python313Packages.flask-wtforms-htmx
- python313Packages.wtforms_3_3
- python313Packages.wtforms-htmx-components
- python314Packages.wtforms-htmx
- python314Packages.wtforms-htmx-components
- python314Packages.wtforms_3_3
- python314Packages.flask-wtforms-htmx

---
### `aarch64-linux`

  :x: 1 package failed to build:

- canaille

  :white_check_mark: 8 packages built:

- python313Packages.wtforms-htmx
- python313Packages.wtforms-htmx-components
- python313Packages.wtforms_3_3
- python313Packages.flask-wtforms-htmx
- python314Packages.wtforms-htmx
- python314Packages.wtforms-htmx-components
- python314Packages.wtforms_3_3
- python314Packages.flask-wtforms-htmx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.flask-wtforms-htmx
- python313Packages.wtforms-htmx
- python313Packages.wtforms-htmx-components
- python313Packages.wtforms_3_3
- python314Packages.flask-wtforms-htmx
- python314Packages.wtforms-htmx
- python314Packages.wtforms-htmx-components
- python314Packages.wtforms_3_3
