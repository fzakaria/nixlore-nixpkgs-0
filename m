From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5: 5.1.23 -> 5.1.25; remove update script for bot update
Date: Sat, 05 Dec 2026 13:02:13 +0000
Message-ID: <597903.c7438416449@nixpkgs.nixlore.dev>
In-Reply-To: <597903@nixpkgs.nixlore.dev>
References: <597903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597903#issuecomment-7438416449
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597903`
Commit: [`38b3d162cf9b3f9791f24fb5c2b2595ffa7bd4a4`](https://github.com/NixOS/nixpkgs/commit/38b3d162cf9b3f9791f24fb5c2b2595ffa7bd4a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38b3d162cf9b3f9791f24fb5c2b2595ffa7bd4a4..pull/597903/head))
Merge: [`ad6ca84ae9649f215ee18e0f844b052224627b9e`](https://github.com/NixOS/nixpkgs/commit/ad6ca84ae9649f215ee18e0f844b052224627b9e)

Logs: https://github.com/Vonfry/nixpkgs-review-gha/actions/runs/47518736871/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/h1pkc8j4h1w2ph6amaafssjik7gp3sf3-fcitx5-table-other-5.1.8 \
  /nix/store/k3lr85sidpg7c4bq68qqqxrj8bmrlfn9-fcitx5-mozc-3.35.6354 \
  /nix/store/qz8ji8zjk7wsmnnzmmcxh35945zqgkfv-fcitx5-vinput-lite-2.4.2 \
  /nix/store/iyiy7ylgv364979y13a93qg2gi5lmw02-fcitx5-hangul-5.1.11 \
  /nix/store/zg91sa5yyqp0wjz4hp1spxh3vq5n5mc9-fcitx5-array-1.0.4 \
  /nix/store/lfhng7ycdyl9rzvlmqrmjjg06mibpw34-mlterm-3.9.4 \
  /nix/store/02kz542wdbk0fq8g1q6h2sn8gl0imain-fcitx5-areca-6.0.1 \
  /nix/store/syk1y9bb40b5g9jn9m1njzv3wi4ip0yv-fcitx5-qt6-5.1.17-dev \
  /nix/store/h2jymi6yaz0bw6gxskw11n71kngmhyx9-fcitx5-5.1.25 \
  /nix/store/bjacc4n2f1ydq4ahk8jvvj5skyz9c1ry-fcitx5-lotus-6.1.1 \
  /nix/store/kcqxvm45ijrllgxj0md0r1z5x3hw5pb1-fcitx5-mcbopomofo-3.1.1 \
  /nix/store/jx7maxvmqnngrcrnk1c4z5j4xjqi8r5p-fcitx5-anthy-5.1.11 \
  /nix/store/jx5r707bxlv6zg82v6afrc69avnlbzri-openbangla-keyboard-2.0.0-unstable-2025-08-19 \
  /nix/store/si9n3j14bslcjl1hgck26zvs3gijhvb7-fcitx5-skk-5.1.11 \
  /nix/store/7lab0kvw664aq47pvyfw913j3xqq72kz-fcitx5-chinese-addons-5.1.14 \
  /nix/store/2r9y5bmc4hb99bgb044q100p90vkpw4f-fcitx5-table-extra-5.1.13 \
  /nix/store/d9xz9y7f3q5gk0kf7ayyj1d4rgrgxnvl-fcitx5-bamboo-1.0.11 \
  /nix/store/b7y3y4pxvgl0cpqcr1i3fry9m4zb908f-fcitx5-mozc-3.35.6354 \
  /nix/store/vqvp6x8sln373xqbf8jnr0sn41fh8n0z-fcitx5-skk-5.1.11 \
  /nix/store/pybq9vxjajcdddl4jf720hqrmgn8za3g-fcitx5-unikey-5.1.12 \
  /nix/store/bpmw69c19n79k50zxvppwrpkdbaavwzz-fcitx5-m17n-5.1.8 \
  /nix/store/vzhnwb67nispbqhh2hxc9msap1in554f-fcitx5-chewing-5.1.13 \
  /nix/store/ah83rfv8yn9xbgsg4ckq7vzy9j0vnlx2-fcitx5-qt6-5.1.17 \
  /nix/store/kyfn6s164fim6136c8640d3g4pki9wb7-fcitx5-with-addons-5.1.25 \
  /nix/store/j6sxwd87sz8p8laz02w3kp3b9008vwbh-fcitx5-configtool-5.1.16 \
  /nix/store/l4ffbfnl8y31vbc81s2zlxybfj63fk33-fcitx5-rime-5.1.16 \
  /nix/store/50lx62lzl7xwwi1hmgb7n3v2g26b84m7-fcitx5-vinput-2.4.2 \
  /nix/store/cqa7mjs1rvjrp3wgjx44vn9zlv7lm3bi-fcitx5-gtk-5.1.7 \
  /nix/store/sl7i1yaij69jc161g8p1yncsinnm5h99-fcitx5-qt5-5.1.17-dev \
  /nix/store/qz9z6zrpcba2vkcs5hcs7vlkjlqwlyz2-mlterm-3.9.4 \
  /nix/store/clba41qsgfx5r9kq5xnzp4l0bkap7crr-fcitx5-gtk-5.1.7-dev \
  /nix/store/klwk54na3hzz8s2wmwgyyhn8q9arhklf-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/cryjbazb0amk7lynnz3zyk4mc4bcnmb7-libime-1.1.16 \
  /nix/store/i6qgbbxg7vb8mks157gxgxfsdq26mvgd-fcitx5-lua-5.0.18 \
  /nix/store/zn1lch00y4wk2jb751gadlr9988dkwmv-fcitx5-qt5-5.1.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/kly25hz427yb8dcpnkgvcbdrikvqfk05-fcitx5-m17n-5.1.8 \
  /nix/store/5h139767py0ip5ichbg6fiv5irzprdai-fcitx5-unikey-5.1.12 \
  /nix/store/cwrl3ygaff7ck3gbrv3a7zajk2g7aqib-fcitx5-skk-5.1.11 \
  /nix/store/j4dyhk04mfhxlkkqmxyki10hkz3fcwdn-fcitx5-with-addons-5.1.25 \
  /nix/store/kj07mv7n68nb5vysbnb52qdmyj6x45m5-fcitx5-mozc-3.35.6354 \
  /nix/store/axdagyihwhacdq59c0m10b2banfwyrb7-fcitx5-table-other-5.1.8 \
  /nix/store/bcjrw84fn89483l16jhjw8h6is4rh9ng-fcitx5-bamboo-1.0.11 \
  /nix/store/igmaqj0arn12mpd4ddf3771wfihnqdv7-fcitx5-configtool-5.1.16 \
  /nix/store/zgpfv382rkxka6lmiwr0df0khl1909xz-fcitx5-table-extra-5.1.13 \
  /nix/store/n71pma4b9xsd19adlpm0cs4n70dd4izj-fcitx5-gtk-5.1.7 \
  /nix/store/nzs8ifcg4mizrsib0ybibbm1gkgpsh2y-fcitx5-mozc-3.35.6354 \
  /nix/store/fp6z4shh07lj9bjr417q6gck30snv4rn-fcitx5-skk-5.1.11 \
  /nix/store/54pdbn4skc21w07qaxixhqrb5xa0vrhw-fcitx5-array-1.0.4 \
  /nix/store/9j42f7r5rf7vva62n4iwcga4p78rsg63-fcitx5-areca-6.0.1 \
  /nix/store/rgq6jcl464l66ijazjlr3clkc26wsrk6-fcitx5-gtk-5.1.7-dev \
  /nix/store/f5h4dha4mzjck49rp41pyxm9v4a321yk-fcitx5-5.1.25 \
  /nix/store/vh5fphzizl0ihlxyr0m65jvhxg88zh66-fcitx5-qt6-5.1.17 \
  /nix/store/zdvv652bnafxyljx88adgndki27f8qfc-fcitx5-hangul-5.1.11 \
  /nix/store/wvz5jrks44j29kjz7rkc9hlymjv5v6af-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/1qqm6x4ij6rspg8wi7jf3hlas74qdyjx-fcitx5-chewing-5.1.13 \
  /nix/store/wg0xyj128kd9nkm8jrch6ngb31w8hjdf-fcitx5-mcbopomofo-3.1.1 \
  /nix/store/g5zaicjz6ng3n7rrdxn7001aia8wndxq-fcitx5-lotus-6.1.1 \
  /nix/store/5g33mkb98187qm29lwv1q21wzb86msb9-fcitx5-rime-5.1.16 \
  /nix/store/248fg2pqfw84ipfvhy5m77nkrc6m9clr-fcitx5-qt6-5.1.17-dev \
  /nix/store/ldflc4djw3nrq34lw405isx87sysijxn-mlterm-3.9.4 \
  /nix/store/6i0jykmdq21v3zqa2jm8b0igiz8c8vkf-libime-1.1.16 \
  /nix/store/4n5wq2lj8smjdn6hqqgw0x0wiqfhnqwy-fcitx5-qt5-5.1.17-dev \
  /nix/store/y4kba16qycwihznqa38jyw0g4drk50wy-fcitx5-anthy-5.1.11 \
  /nix/store/8dycdz30yabq4z1rxhgs7rzqcsa9av6x-fcitx5-vinput-lite-2.4.2 \
  /nix/store/wrd82hkjwb2csghc98mq4hs7vky6p8hl-mlterm-3.9.4 \
  /nix/store/vd0ps5gf1l0qfvh0k9pjs0rvyj99jnvw-fcitx5-chinese-addons-5.1.14 \
  /nix/store/n2bkzgqf9dfkil2jfis8w1h90ak7id9l-fcitx5-vinput-2.4.2 \
  /nix/store/mkk065cl96g73yk10ily3drw8kxdr6ac-fcitx5-lua-5.0.18 \
  /nix/store/f4p5wq7ar20rbjxlkqn0mdbvcvfg0dd6-fcitx5-qt5-5.1.17
```
---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-array
- fcitx5-hangul
- fcitx5-gtk
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-areca
- fcitx5-mozc
- fcitx5-lotus
- fcitx5-rime
- fcitx5-mozc-ut
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-openbangla-keyboard
- fcitx5-vinput-lite
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- fcitx5-sitelen-pona
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- libime
- libsForQt5.fcitx5-qt
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- mlterm
- mlterm-wayland
- fcitx5-vinput

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

- fcitx5
- fcitx5-array
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-anthy
- fcitx5-hangul
- fcitx5-gtk
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-areca
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-rime
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-lotus
- fcitx5-sitelen-pona
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- fcitx5-vinput-lite
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- fcitx5-vinput
- libime
- libsForQt5.fcitx5-qt
- mlterm
- mlterm-wayland
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
