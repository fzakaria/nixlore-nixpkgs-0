From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 2.2.7 -> 3.0.2
Date: Sat, 07 Nov 2026 08:44:19 +0000
Message-ID: <583884.c6704641508@nixpkgs.nixlore.dev>
In-Reply-To: <583884@nixpkgs.nixlore.dev>
References: <583884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583884#issuecomment-6704641508
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583884`
Commit: [`7c4669be93edb04d65c704e4e0b1e4568fa5df1f`](https://github.com/NixOS/nixpkgs/commit/7c4669be93edb04d65c704e4e0b1e4568fa5df1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c4669be93edb04d65c704e4e0b1e4568fa5df1f..pull/583884/head))
Merge: [`d06e91ffcbec54ef1aba591602ffdc77c06a4328`](https://github.com/NixOS/nixpkgs/commit/d06e91ffcbec54ef1aba591602ffdc77c06a4328)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350338744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djv0iqcpa1bv9bavmxk16fmyd98q9566-plasma-setup-6.8.2-devtools \
  /nix/store/cxiyvjr4rx9q3mbsh08rgvqlww1mcrrn-plasma-mobile-6.8.2-devtools \
  /nix/store/08707vpv2wc7s0v7imsan38kcy88pczh-plasma-setup-6.8.2-debug \
  /nix/store/0dfnwpbw75cninwcmg2lcn35d3rnyk5j-durdraw-0.31.1-dist \
  /nix/store/6yv50rx9gqpqgnxlvyv3hl2m0fxjmw1m-vdu_controls-2.6.9 \
  /nix/store/alkr0g3bl5w2wv5x89yp99f86qigsph2-vdu_controls-2.6.9-dist \
  /nix/store/ysavapjr3arp1xwvjpnidz7ms0s8a9hq-kdeplasma-addons-6.8.2-debug \
  /nix/store/p66srzmv84biz6jbd15j8x3ipc5ywc1m-kdeplasma-addons-6.8.2-dev \
  /nix/store/27zxzfx490y9ilkp901k15l2v08r5sqv-plasma-desktop-6.8.2-devtools \
  /nix/store/di2xcl2b0vzpm5dmmd6wss6mqcs7hj9b-caelestia-shell-2.5.0 \
  /nix/store/pxiv9jc3zyjyd1lpm445c3q0b57qph2v-plasma-mobile-6.8.2 \
  /nix/store/xly6xqmfal9qyib6yfmfgbhfigfvmj6f-clightd-5.9 \
  /nix/store/jzj3086vr8176ia2bnv1i0qqm4bqcqbc-powerdevil-6.8.2-devtools \
  /nix/store/3hsi4qbxaa6wl5ca8wnkf1y3jm0sg93s-plasma-desktop-6.8.2-dev \
  /nix/store/aa5njvdxsbbhi11dnih0rbbizx1k8aaa-plasma-setup-6.8.2-dev \
  /nix/store/hza376zvn2ykmycmq3kdcc3c7qmmnj6c-fetch-2.3.0 \
  /nix/store/yax2gmyd3pbd1w262wi261kr8bd59jcx-durdraw-0.31.1 \
  /nix/store/icbjwcqv48cnwka5xvjx06m71hlgcxsv-fastfetch-unwrapped-2.70.0-man \
  /nix/store/j2rhfcma5igb5pdvvglr7r0hf8mag168-plasma-mobile-6.8.2-dev \
  /nix/store/90i98la933rair7dqfrd0glqw5928l9n-plasma-desktop-6.8.2 \
  /nix/store/rbn7ai64h94p0pm56bm977zwwb3500j7-plasma-panel-spacer-extended-1.16.1 \
  /nix/store/nc64gbq2c2xp69yndc738y97dkxqccrc-plasma-mobile-6.8.2-debug \
  /nix/store/icbjwcqv48cnwka5xvjx06m71hlgcxsv-fastfetch-unwrapped-2.70.0-man \
  /nix/store/cp88f211wnvj13gy2f8ymbf15an7bcn8-gummy-0.6.1 \
  /nix/store/d7l7xphwdwlfg4i8g99jrdqjwsrr2gjz-powerdevil-6.8.2-debug \
  /nix/store/4p2ppw3n3b69mdlzxslsnkvmdj1z2ikl-fastfetch-2.70.0 \
  /nix/store/jqqf0k6gbg1m8vwpv2lqsdhcilyi4d01-plasma-panel-colorizer-8.0.0 \
  /nix/store/wiqj0i062pcq82zc8mag6x1d0p0z8z66-plasma-desktop-6.8.2-debug \
  /nix/store/3whh392r7kp721347r68w2hwa7p2lc63-luminance-1.2.0 \
  /nix/store/14qfckhxwr045j31qwrjblh0j0g09w4s-ddcutil-3.0.2 \
  /nix/store/14awapi4iiqq8ym19fr3j3wm9ha7zm32-kdeplasma-addons-6.8.2 \
  /nix/store/vl423h6k730zyqjnwyfnnh4f8awdvanh-powerdevil-6.8.2 \
  /nix/store/4h62wm1pkizl7g7z1dbhn9ilhc5wkxwv-clight-4.11 \
  /nix/store/qvcpiagvycl54h25ir8wym10j84d5fng-ddcui-0.6.0 \
  /nix/store/p02n354nglqhl8px44x4x84fb8fgg8ip-plasma-setup-6.8.2 \
  /nix/store/m10fz728lqx34d4zdaw30zv8bd2mijbp-ddcutil-service-1.0.15 \
  /nix/store/nxkjaq62j0v7lm9rvd7vzdvrm44b9f8s-kdeplasma-addons-6.8.2-devtools \
  /nix/store/xp24rvb06nxxwig33gfaf7rmjq1mv1qk-gnome-shell-extension-brightness-control-using-ddcutil-59 \
  /nix/store/mlkzxz1kvbi2jhh7qcq4b6fx0n6b6gvz-enlightenment-0.27.1 \
  /nix/store/g69wlrxm0ndrw6iiq51979jnccd838vx-fastfetch-unwrapped-2.70.0 \
  /nix/store/mpmpyab9nabdf9qyfkhrnj2c24z07347-powerdevil-6.8.2-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/afcdprnmw3lzszxjxgzb09kwxsl8ymkv-durdraw-0.31.1-dist \
  /nix/store/df5lf5nma6aialzdsnnrw9wmpml2aisk-kdeplasma-addons-6.8.2-devtools \
  /nix/store/3kccxb5vl973b0kbc7ijggpcnzqk82zl-durdraw-0.31.1 \
  /nix/store/bf27wljpk59ld8pmkvgqhvq6zhfby0hr-clight-4.11 \
  /nix/store/jwk00m244px3fgfwzwxp42s70kra8x1m-plasma-desktop-6.8.2 \
  /nix/store/jmrp1056wa7i710amj7llcc7svg46gqz-powerdevil-6.8.2-devtools \
  /nix/store/gwsacwa2905xfwx9z3pir8pjgbxmlxf2-ddcutil-service-1.0.15 \
  /nix/store/bv327bw6kf9adzh1gfqlx59mhw0kl9zi-clightd-5.9 \
  /nix/store/1zb9w45cfpps5kkjq6l7p8i2jn2xazbb-plasma-mobile-6.8.2-devtools \
  /nix/store/5xnqb14cwa1rgm676lnj0br8pzhf35gg-kdeplasma-addons-6.8.2 \
  /nix/store/i3fc89smsi1q5lx0jxs8hyywv7xnq3q5-plasma-desktop-6.8.2-dev \
  /nix/store/whf05gyx562nw3n8irpkk9rhdg2fdkmq-plasma-mobile-6.8.2 \
  /nix/store/g3a26xgcaf5ifvfzq5pnfciwxmghq16l-fetch-2.3.0 \
  /nix/store/0blfv735wg7k0qw4n4pb6j13k5z81h0y-powerdevil-6.8.2 \
  /nix/store/l37lj29kjm81z0cj0dm13zymxb8bm1nb-gummy-0.6.1 \
  /nix/store/q7lr00aw266v3nsxnr82yhxyfcgyii74-fastfetch-2.70.0 \
  /nix/store/dv190im5cgzymanxp3xv0hzgbrrnmwvs-plasma-setup-6.8.2-dev \
  /nix/store/6mbagrrfbxh78407wi596934k300s1dw-plasma-desktop-6.8.2-debug \
  /nix/store/q8bqlfz5rghnrqldcds59g5h3lzkls1g-plasma-mobile-6.8.2-debug \
  /nix/store/vbhrqly7rbcqrfvgmgxaliply7nq8y3g-plasma-setup-6.8.2-debug \
  /nix/store/gnjirh89x2jj5c81d2xrngkiwwc6zymj-plasma-panel-spacer-extended-1.16.1 \
  /nix/store/xjr7q6wv5hcb7wp1gsgiyh6nnpvqf6vc-powerdevil-6.8.2-debug \
  /nix/store/ccagng0n59dyn6r0zsm8g6pzz4b603m7-ddcutil-3.0.2 \
  /nix/store/smiv1q0h71aaj9gjigwh1p993zm5pw7q-ddcui-0.6.0 \
  /nix/store/4hr7w49h6vwj727lfrbap3lx1515rdb5-fastfetch-unwrapped-2.70.0-man \
  /nix/store/q9plmw1b5dgfx96w419r4b2vh8wl9zwl-luminance-1.2.0 \
  /nix/store/7ai0b6yqikcyr31qmghj78c119c2lrbj-caelestia-shell-2.5.0 \
  /nix/store/yngj78i7vm68sfrmcf6rq7vhvd1gf3kv-powerdevil-6.8.2-dev \
  /nix/store/14lwq33afl4d52dblhafyf12rffck2ad-fastfetch-unwrapped-2.70.0 \
  /nix/store/4hr7w49h6vwj727lfrbap3lx1515rdb5-fastfetch-unwrapped-2.70.0-man \
  /nix/store/ykfqqgqmsamb4hsksacnl0vx9ysm7c3f-plasma-mobile-6.8.2-dev \
  /nix/store/384d8wnm5rvxl0h8x675476c2rj816n7-vdu_controls-2.6.9-dist \
  /nix/store/mvs3jnk47mjqwq4hnh0ni3kyc0y4l1c7-kdeplasma-addons-6.8.2-debug \
  /nix/store/5b1hm6r80qrm3ng4wyblwh2rq88mc8l3-plasma-setup-6.8.2-devtools \
  /nix/store/7g42mxswai4hf27h7y3ci43jaszckili-vdu_controls-2.6.9 \
  /nix/store/12dbqhpvm5d73mrmqvd5q0gam45dgp8f-plasma-desktop-6.8.2-devtools \
  /nix/store/4jfdnn963z3mmklz8z3r6xii6icqiwh5-gnome-shell-extension-brightness-control-using-ddcutil-59 \
  /nix/store/yqs4m03sh1ajznmqcv1k75ml99pdwkxq-plasma-setup-6.8.2 \
  /nix/store/8qzw4l49r93rqw8dmk0i6mk51idd1azi-kdeplasma-addons-6.8.2-dev \
  /nix/store/jnmwaj2l03bdpws2f5lnblls0yid0pqb-plasma-panel-colorizer-8.0.0 \
  /nix/store/jwz0v5laz40ida31ivbp2v0x6x8q0l0m-enlightenment-0.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- clightd
- ddcui
- ddcutil
- ddcutil-service
- clight
- durdraw
- fastfetch
- fastfetch-unwrapped
- fetch
- gnomeExtensions.brightness-control-using-ddcutil
- gummy
- enlightenment.enlightenment
- kdePackages.plasma-desktop
- kdePackages.kdeplasma-addons
- kdePackages.plasma-setup
- kdePackages.powerdevil
- luminance
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- vdu_controls
- kdePackages.plasma-mobile
- caelestia-shell

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- clightd
- ddcui
- ddcutil
- ddcutil-service
- clight
- enlightenment.enlightenment
- fastfetch
- fastfetch-unwrapped
- durdraw
- gnomeExtensions.brightness-control-using-ddcutil
- gummy
- fetch
- caelestia-shell
- kdePackages.plasma-desktop
- kdePackages.kdeplasma-addons
- kdePackages.powerdevil
- luminance
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- vdu_controls
- kdePackages.plasma-setup
- kdePackages.plasma-mobile
