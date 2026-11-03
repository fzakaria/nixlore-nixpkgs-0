From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glyphslib: 6.16.1 -> 6.17.2
Date: Tue, 03 Nov 2026 10:53:25 +0000
Message-ID: <581229.c6601791037@nixpkgs.nixlore.dev>
In-Reply-To: <581229@nixpkgs.nixlore.dev>
References: <581229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581229#issuecomment-6601791037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581229`
Commit: [`2bb8f895fef762d851afebe880ffc280d54c8b2c`](https://github.com/NixOS/nixpkgs/commit/2bb8f895fef762d851afebe880ffc280d54c8b2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bb8f895fef762d851afebe880ffc280d54c8b2c..pull/581229/head))
Merge: [`6b14ea17c9743e81143354a1b28132c1077bdc7b`](https://github.com/NixOS/nixpkgs/commit/6b14ea17c9743e81143354a1b28132c1077bdc7b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41618864608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjn03h3ncii6gk8j2x2fah6jhc8zpng3-python3.13-gftools-0.10.7-dist \
  /nix/store/1q6vali71dmgi71m3g0lf55129bpzpic-python3.13-glyphtools-0.8.0 \
  /nix/store/9h5zimk6x4x0vjkfgaqvnsacyj8yafs2-jetbrains-mono-2.304-webfont \
  /nix/store/ngk804dsmsn6p7dk7v4w0kk3dvh820vk-python3.14-fontbakery-1.1.0-dist \
  /nix/store/n56pv41bn4cwb44qvbb76x5kc2d6nf40-martian-mono-1.1.0-webfont \
  /nix/store/cj8n6jrbqmdf3jl6j2i0x1477s55i5cq-python3.14-gftools-0.10.7 \
  /nix/store/zh62fgxv7bjrni6vqzxfaj0sraijqgpy-python3.13-gftools-0.10.7 \
  /nix/store/h54sb7cr13szwlz168c60ajl1d19vfxv-python3.13-glyphsets-1.1.3 \
  /nix/store/c8y38lx5bxpgxlmin5wnawmbml1qjk82-chilanka-1.7 \
  /nix/store/5y7ykz9dg1dh8dvj70slgazkfvf5ca18-python3.14-glyphslib-6.16.2-dist \
  /nix/store/inkvpch99fhrlv0qlh832aq04mgy9mj0-pixel-code-2.2-webfont \
  /nix/store/8y221qv8rzlgxmmd1m6c56wpscv0drs8-python3.14-gftools-0.10.7 \
  /nix/store/d8c2zxhfi9kkpjkgfsh1xmwnpmpn6r70-python3.13-glyphtools-0.8.0-dist \
  /nix/store/9q70jjjr0rrg1czwv9gw8md5m8i8hvw0-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/vbgb5433jvcy3jh78qdqr28iznm3980p-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/qrgdkfzral8ahqhkgsw7ak6pg429li2k-python3.13-fontmake-3.12.2-dist \
  /nix/store/0k25q28skz3mc7y9b0bxv7c3hni7m92g-python3.14-babelfont-3.1.3-dist \
  /nix/store/1ajrhfckv384877f7v0z1ycxyfhfa6dx-python3.14-glyphtools-0.8.0-dist \
  /nix/store/dkm6a8xmwppdav545lmmflkrrzm12qb8-python3.14-fontbakery-1.1.0-dist \
  /nix/store/gjg7a5cqlh18kxpw7c5m1w9692wn76si-python3.14-glyphslib-6.16.2 \
  /nix/store/59y6gnx85i3hix7cyv3rv41hsh9mlh0d-python3.14-glyphsets-1.1.3 \
  /nix/store/8rnxrinyq7ak6vmih1xi4z9lm80a4ga2-python3.13-glyphslib-6.16.2-dist \
  /nix/store/czpr7v2qcv7gz2ivp1z7a8vw3w4fylic-python3.13-glyphsets-1.1.3-dist \
  /nix/store/gkw0bgis0j6qxajid8k01yh11pz77z1i-python3.14-glyphsets-1.1.3-dist \
  /nix/store/c3j4qif35yiwp904z844mppyvpx6j9wm-python3.13-fontbakery-1.1.0 \
  /nix/store/13q03d6c73msai0vpbcr3w8dlqay6qwj-python3.13-fontbakery-1.1.0-dist \
  /nix/store/r4g935f99ksg1sspvymh32nd87si7rpb-martian-mono-1.1.0 \
  /nix/store/f9a5m1pvymiqm9p8fd9h0p9m58kc4saj-python3.14-babelfont-3.1.3 \
  /nix/store/5p0pmhkbh9m059fl48xl32s40pk1da5d-jetbrains-mono-2.304 \
  /nix/store/ir5bclyj0dnzk2vmkc86xrmm10vrn54s-python3.14-fontmake-3.12.2-dist \
  /nix/store/ysn9ppl4nifch22by06l407yd3iz9a3q-smc-manjari-2.200 \
  /nix/store/imzvkwkl8ifsrpm99zdgxaf2x2rpy5zi-python3.14-gftools-0.10.7-dist \
  /nix/store/nwwzm6n7aa5k2pnv8fxlw1h7grzhab6g-python3.13-babelfont-3.1.3-dist \
  /nix/store/1mrpl9hffasip66lw2gil3rnssgz50fv-python3.14-collidoscope-0.6.5 \
  /nix/store/z37m7a2vcjxc8xs9h4n9kb3i59r3smhx-python3.14-gftools-0.10.7-dist \
  /nix/store/f4763sd92c7mmwg0xc9zafr7f1wi854i-python3.13-diffenator2-0.5.0-dist \
  /nix/store/5mkpz2snx5jp66pffngfh932mjs0z2il-python3.14-collidoscope-0.6.5-dist \
  /nix/store/myah5x8ry2xxm63zb640qaxgibk7a2gz-python3.14-fontbakery-1.1.0 \
  /nix/store/hdb7f1x5vxc6iavwayqks4m5mbzxh2kg-python3.13-diffenator2-0.5.0 \
  /nix/store/g0bc739xxih6a5pddwy5cz30a7la0xb5-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/mrybcs719wx2bxcic397lrmaffv7z7cs-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/mz2fr0qzrwfyy65nfhkxx8yz54abail0-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/g4ig46nb71lhk84yliqgz50002kxrsph-python3.13-collidoscope-0.6.5 \
  /nix/store/4w632993qlllgb4r25gv2gksrhxwyg7m-python3.14-glyphtools-0.8.0 \
  /nix/store/8y6qb33a28x5ajc0fq5nhlrcy5mbmmwn-python3.13-babelfont-3.1.3 \
  /nix/store/bsgm0bx971d7vvxdj31r1g768xa9zmlc-python3.13-collidoscope-0.6.5-dist \
  /nix/store/kkgqhg5g5d2isdic8n4bwgym32gi4vbv-python3.14-diffenator2-0.5.0-dist \
  /nix/store/h3b7w616carb60p5iargwb9lvf7f5kkx-python3.14-fontbakery-1.1.0 \
  /nix/store/bljr07yyxmnv5rnpssavzdp4fkq5zb67-python3.14-fontmake-3.12.2 \
  /nix/store/q00v2qr32pgm1h6rrgal364jwqjmf8ji-pixel-code-2.2 \
  /nix/store/vyicrl46waafwvipvxgwaiqpgsq874k5-python3.13-glyphslib-6.16.2 \
  /nix/store/ybf0jsxkv3rv1n6npmdfhv94s5wgwq69-python3.13-fontmake-3.12.2 \
  /nix/store/m9bpkrfmxzj6j7msgzj345lca5qzrm28-python3.14-diffenator2-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhlxbcakbcy9dclv7yvyi0zg263yalws-python3.13-collidoscope-0.6.5-dist \
  /nix/store/vm098zhzfz46kj5br0i6hgazqhd5aj18-martian-mono-1.1.0-webfont \
  /nix/store/p4h9p7x9xpk06gqq5hxn6cl6ij9h0kl9-jetbrains-mono-2.304 \
  /nix/store/5pnnra2dxpwkpxgnrav1niw12az29sdk-python3.13-glyphsets-1.1.3-dist \
  /nix/store/32kw7hg4xnyprb8mz1qwjpqidlw4fdhm-python3.13-glyphslib-6.16.2 \
  /nix/store/nrjrnpjy8kz0kh08bn5vqgp3yckjw5wl-python3.13-collidoscope-0.6.5 \
  /nix/store/7f01v17q7zakb3bigcxwzg7w395arklm-python3.14-fontbakery-1.1.0-dist \
  /nix/store/2j4n1fkgdp6382wg5g5bh7v02ciqmn67-python3.13-gftools-0.10.7 \
  /nix/store/wa2h6hf1frkn5bmzwpi0yf4mzwpn5a76-jetbrains-mono-2.304-webfont \
  /nix/store/1yfwhd04g5k928397v596nzawwf4mxif-python3.14-glyphsets-1.1.3-dist \
  /nix/store/hfh6nszwkdxmqw6jz0rad7h0vz25i9ra-pixel-code-2.2-webfont \
  /nix/store/hw609sdbq9y4a3rxv6wf5f1vw94ppb39-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/3nbkvf6bn11hm6na821kc47imj5xjqka-python3.14-gftools-0.10.7-dist \
  /nix/store/vs7qlnf5kkz77gks7nkjc38irxqksd3b-python3.14-collidoscope-0.6.5 \
  /nix/store/bl5zd0irsb1j24sbc1pv4vgf577g4agh-python3.14-glyphslib-6.16.2-dist \
  /nix/store/aj4i70jxaawi8qd5zscjwiswzfwzi0pp-python3.14-collidoscope-0.6.5-dist \
  /nix/store/j9h95ixpjx4ds8miqw5yvwrjgi5zcrvp-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/jcng2gk4phialayr6l78kbiygz614c82-python3.14-babelfont-3.1.3-dist \
  /nix/store/4skimy81iy46xps0w7rpb9bx59sns7na-python3.14-diffenator2-0.5.0-dist \
  /nix/store/x42nyw0a96iicasi7h0njxnyamz12rnw-python3.14-fontbakery-1.1.0-dist \
  /nix/store/2hqxd3ngdmlqc169q17cd35ib215nnfa-smc-manjari-2.200 \
  /nix/store/bw5hb8lkqchsjir7di93859zsjdhxx2l-python3.14-diffenator2-0.5.0 \
  /nix/store/3667zxdgm2a4rcj94b19301mffyr6w3q-python3.13-fontmake-3.12.2-dist \
  /nix/store/fvbnip3gjr9dvzjv09zbq66sn531m06p-martian-mono-1.1.0 \
  /nix/store/q46dw3chmmw1577zcnyp58hxnpzfndbb-python3.14-gftools-0.10.7 \
  /nix/store/9rx70bj91y5mxm1xla3f2i12hp5qjd0h-python3.14-glyphtools-0.8.0 \
  /nix/store/ymwrjwbwn1p888947cfqxbjpwf50w8i0-python3.14-babelfont-3.1.3 \
  /nix/store/wckydz8vs15rqpnpfg7ihk2px18wkfvh-python3.13-fontmake-3.12.2 \
  /nix/store/hacicxmjapibncczby53wyjdypyrh39i-python3.14-fontbakery-1.1.0 \
  /nix/store/18bnvabmnp2qf0zb0gvh7ya9yzhssylm-python3.14-fontbakery-1.1.0 \
  /nix/store/3py87ifqs1c244ls7jyfa9xla0zfzsws-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/pd4d23i9yzjrxg6hf3011fbh8b7qj4jq-python3.13-fontbakery-1.1.0 \
  /nix/store/5vi0m7yx1scbxql9zpaxxw64fxm5h6qg-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/ia2s3dy590yj0rk689ka1qy0lm00w3yg-python3.14-gftools-0.10.7 \
  /nix/store/6wf5cylna354d1wp09sifhnghnv3l9zd-python3.13-glyphsets-1.1.3 \
  /nix/store/59kzsf5m05mvnxr91z1b61pm4f739yyw-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/hxh9gz08vhfr9hilnxl273lpl3p6dadz-python3.13-glyphslib-6.16.2-dist \
  /nix/store/sd2x3ail0yd80pxl9bcr97c8h2nf50z9-python3.13-diffenator2-0.5.0 \
  /nix/store/4rfw34gkgl3cdkrryf416is4af3v4a6d-chilanka-1.7 \
  /nix/store/yxrlyllw4vm8xi672s678cqqvcrvxmp5-python3.14-gftools-0.10.7-dist \
  /nix/store/wmkhh6v32imwx2ndhqzdy2gmsc0fpn9b-python3.13-fontbakery-1.1.0-dist \
  /nix/store/335av55xhsm03c4rk8n7fc1vwapd1y1c-python3.14-glyphslib-6.16.2 \
  /nix/store/pp7w7ma2hmc0dw4wr4hg9rkm3v32jzxg-python3.13-glyphtools-0.8.0 \
  /nix/store/7nxp6r701k41c3yysrrw3nrv4rik27j5-python3.13-glyphtools-0.8.0-dist \
  /nix/store/125mgqkpqxdm93sdapj0ympkkf5jyb42-python3.14-fontmake-3.12.2-dist \
  /nix/store/vi4r1f3hq5xizxqlml9pn75fvm2g0bgg-python3.13-babelfont-3.1.3 \
  /nix/store/gjzqs575srai3cppx877xsl0fy6qhamf-python3.13-babelfont-3.1.3-dist \
  /nix/store/97l8gwkj1b29l1y1791q55lgjblsmfvw-python3.14-glyphtools-0.8.0-dist \
  /nix/store/fm8pkqw72yz7gv6nydnyplivgzcv0fdl-python3.14-fontmake-3.12.2 \
  /nix/store/ylsnair51vh8w3ncqczs282cla14lgkz-python3.13-diffenator2-0.5.0-dist \
  /nix/store/5gjfb3azg6m8xxl27hzjnavgdkmb3bmk-python3.14-glyphsets-1.1.3 \
  /nix/store/lbrmdbkazfnnlgp7ym69a867vzxa9q1g-pixel-code-2.2 \
  /nix/store/404f7ni2wv9m20d86dpz6lxw7vbg1sps-python3.13-gftools-0.10.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sb8r13mxya45xl4v2q0c71lx1854yha4-python3.13-diffenator2-0.5.0-dist \
  /nix/store/98200saf4ij5mpbqvypfcvq40ppbkl2f-python3.13-collidoscope-0.6.5 \
  /nix/store/489c4j9cd42na0464p26xhrv64x57s7a-pixel-code-2.2 \
  /nix/store/i1zl8lngplcv0y86zf1mpympfv8krly5-python3.14-gftools-0.10.7-dist \
  /nix/store/dk4q51syg8cryz9g9jakq0ivq3ppqs92-martian-mono-1.1.0 \
  /nix/store/sklicpadq33csxxmcd9fbarhdixkwnpf-python3.14-babelfont-3.1.3 \
  /nix/store/9267ml73i343jc660wlciahzd7wvqw87-python3.14-glyphtools-0.8.0-dist \
  /nix/store/a17gankmi2asszzgc2wsvi5n0rhvxals-python3.14-notobuilder-0-unstable-2026-09-24 \
  /nix/store/1shv6ndh84bi3hblqkzhnalis5cbjmlp-python3.14-fontbakery-1.1.0-dist \
  /nix/store/d3q1fzzlbqdrgyh4h3sa86lzjsflrjlh-python3.13-diffenator2-0.5.0 \
  /nix/store/d0z8k3hy08dwl90vc3gdbvwf26ck89q7-python3.13-fontbakery-1.1.0 \
  /nix/store/455z8gvpngnwyg3d4d9alf4sishdphz8-python3.14-diffenator2-0.5.0 \
  /nix/store/pksvzjirggqnagwkgzl7hjjva7ksf4wk-python3.13-notobuilder-0-unstable-2026-09-24 \
  /nix/store/knx4z91c46d26g371w80xlq5c46v0zj3-python3.14-fontmake-3.12.2 \
  /nix/store/8qw9cz5w5a7m7zvz2jmkg0lxhpgwqkm4-python3.13-babelfont-3.1.3 \
  /nix/store/fk7q68ilqgqy7d8m3pz5nf4blpsrcczc-python3.14-glyphtools-0.8.0 \
  /nix/store/zz2sx4inkl87f5683lavjyx56df9j2af-jetbrains-mono-2.304-webfont \
  /nix/store/nz94p4ymwdrz9a09mvq6g1xq7jiw8y6i-python3.14-diffenator2-0.5.0-dist \
  /nix/store/w45fbwmz6mp4jx7ghr8sr1xj8n2a514q-python3.14-babelfont-3.1.3-dist \
  /nix/store/ymp94kb9nqk8wi9dxg5cs6sxjsvg9zib-python3.13-babelfont-3.1.3-dist \
  /nix/store/2y541pf7f4pwjfc2navkksanciyihscm-chilanka-1.7 \
  /nix/store/17sqv3imz635ahv8dqlnfbnrhc97slvy-python3.14-glyphslib-6.16.2-dist \
  /nix/store/04n0vpfv4fw67v8r57ii7jgi705fc4bn-python3.14-collidoscope-0.6.5-dist \
  /nix/store/1fada5cd9496lbsqhwwd35fgiwx6gch3-pixel-code-2.2-webfont \
  /nix/store/q0hmisgyhlykrj46xkybv32bc4pv94va-python3.14-gftools-0.10.7 \
  /nix/store/59mkxgw3li58njf2bzakdc2pk7dpdnbf-python3.13-glyphsets-1.1.3 \
  /nix/store/lbrdyrvjh7ivb75gyj88jjrq1arcdkcs-python3.13-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/9iz1sy1ii37cnzg0bmb674zds69asss9-python3.14-gftools-0.10.7 \
  /nix/store/zdrz3xb0vb3fc2fz2cvrmmvp7jwxxmm8-python3.13-glyphslib-6.16.2-dist \
  /nix/store/j8yp0nbzxjwa49mi52760ypsmp9m98nb-python3.14-fontbakery-1.1.0-dist \
  /nix/store/vzmp7p92m2n647rl89w7zv08n0p4qypq-python3.13-glyphslib-6.16.2 \
  /nix/store/0sv5j9r2iqkbp9bpzsgxh84a1xyj5bdz-python3.14-fontbakery-1.1.0 \
  /nix/store/xzvzarwbrpx8apxahfirj5vkrrd6j0lq-smc-manjari-2.200 \
  /nix/store/dcp9l3j33c5lhc2hg5v4wc7kkzicfgdn-python3.14-glyphslib-6.16.2 \
  /nix/store/7vg3686z9fd6p7z78ghw79nrb26ww0iz-martian-mono-1.1.0-webfont \
  /nix/store/zg6vf6qgki1rmnr925mz4blpdq7pzhrc-python3.14-notobuilder-0-unstable-2026-09-24-dist \
  /nix/store/z78hjj3mkdn9gkzbsvci4z9wnxz870i3-python3.14-glyphsets-1.1.3-dist \
  /nix/store/daabi42ibcyc4lsrfvvaid2vjdkp14m9-python3.13-gftools-0.10.7 \
  /nix/store/9b8sraxmbk6l67x27048635g9j3rpr59-python3.14-collidoscope-0.6.5 \
  /nix/store/pfsys78hjv9gvanlv2sd37qjhbqyd15l-python3.13-glyphsets-1.1.3-dist \
  /nix/store/q155g88hs2y5yfcy1xhk4rjhz7nyjra6-jetbrains-mono-2.304 \
  /nix/store/zh6as6si6qzb081jsicb5yw09zc1zjf6-python3.13-gftools-0.10.7-dist \
  /nix/store/iwqzx4czfmyc8kf0wv5p887jd0ik5y1k-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/9kr4dyl5xib3gmndszpbn6byk5i91ig0-python3.14-fontmake-3.12.2-dist \
  /nix/store/i3z3pj0kwr5pkbxa0amr2dvcrgl80kxv-python3.13-fontmake-3.12.2-dist \
  /nix/store/i3a0jsyrivpfdhpnhlxg4drcavc4kxfv-python3.13-glyphtools-0.8.0 \
  /nix/store/zfs6d5cncff7a22l39qrph6b9bcvashz-python3.13-glyphtools-0.8.0-dist \
  /nix/store/vcj9fp2pp4bcn9ms2mqzs853w82z5bv7-python3.14-fontbakery-1.1.0 \
  /nix/store/jml4pml2hzqv68zq4jk4q2imi8c4s3vz-python3.13-fontbakery-1.1.0-dist \
  /nix/store/lp3wmkgphzmqysq1cr6ih742lavyzq1g-python3.14-glyphsets-1.1.3 \
  /nix/store/lwa7s5pfl172jy3h4wwljq5n54fz4lkg-python3.13-fontmake-3.12.2 \
  /nix/store/6d0w2ik0hn2irxi308b1h9pmbbg053gy-python3.14-gftools-0.10.7-dist \
  /nix/store/q6r4as8j0py5y0amaml4r089nk5qf6vh-python3.13-collidoscope-0.6.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- fontbakery
- fira-math
- jetbrains-mono
- gftools
- pixel-code
- martian-mono
- python313Packages.diffenator2
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.fontbakery
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.fontmake
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python313Packages.gftools
- python314Packages.fontmake
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python313Packages.notobuilder
- smc-chilanka
- smc-manjari
- python314Packages.fontbakery
- python314Packages.notobuilder

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- fontbakery
- fira-math
- gftools
- jetbrains-mono
- martian-mono
- pixel-code
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.fontmake
- python313Packages.diffenator2
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.gftools
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python314Packages.fontbakery
- python314Packages.fontmake
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.notobuilder
- smc-chilanka
- smc-manjari
- python313Packages.fontbakery
- python313Packages.notobuilder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- fira-math
- fontbakery
- gftools
- jetbrains-mono
- martian-mono
- pixel-code
- python313Packages.babelfont
- python313Packages.collidoscope
- python313Packages.diffenator2
- python313Packages.fontbakery
- python313Packages.fontmake
- python313Packages.gftools
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python313Packages.notobuilder
- python314Packages.babelfont
- python314Packages.collidoscope
- python314Packages.diffenator2
- python314Packages.fontbakery
- python314Packages.fontmake
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- python314Packages.notobuilder
- smc-chilanka
- smc-manjari
