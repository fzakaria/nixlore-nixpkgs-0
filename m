From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxisf: 0.2.14 -> 0.2.15
Date: Tue, 03 Nov 2026 07:05:14 +0000
Message-ID: <581223.c6597570128@nixpkgs.nixlore.dev>
In-Reply-To: <581223@nixpkgs.nixlore.dev>
References: <581223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581223#issuecomment-6597570128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581223`
Commit: [`a25b97528c3d79b22cce8f744755bf108356cd37`](https://github.com/NixOS/nixpkgs/commit/a25b97528c3d79b22cce8f744755bf108356cd37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a25b97528c3d79b22cce8f744755bf108356cd37..pull/581223/head))
Merge: [`f526ef195fc1c969d9390bc3a31f199d3e6be369`](https://github.com/NixOS/nixpkgs/commit/f526ef195fc1c969d9390bc3a31f199d3e6be369)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41584425398/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/agrhc46pdlp5f11yycbd62fqrxy5vg02-indi-3rdparty-indi-playerone-2.2.5 \
  /nix/store/ljnj66kfzbhj9khapgqhglsb1q9rh8dg-indi-full-2.2.5 \
  /nix/store/lh0jqhl2f0s28382qn727lp1p8ivib49-indi-3rdparty-indi-ocs-2.2.5 \
  /nix/store/x8wns2gxy4zhqsin1k2mzjnx81wwsir7-indi-3rdparty-indi-starbook-2.2.5 \
  /nix/store/7h9pzvb73bl24zprpdja7w5cq2c205ga-indi-3rdparty-indi-celestronaux-2.2.5 \
  /nix/store/c4vqj2qzh2an776pci40a8184w0ykkc7-indi-3rdparty-indi-svbony-2.2.5 \
  /nix/store/zlx8cwxl5py96050b5p6x2138vvb9xmx-indi-3rdparty-indi-aok-2.2.5 \
  /nix/store/yf05wl67zajcqrnb8gin9jrn69dcyd47-indi-full-nonfree-2.2.5 \
  /nix/store/gy58z8g1kyc04p822m2r31hx3cq4zazn-indi-3rdparty-indi-sx-2.2.5 \
  /nix/store/l5nsd041f2xbdbzs4mv3bssvy2a18pxn-indi-3rdparty-indi-maxdomeii-2.2.5 \
  /nix/store/ssg5bc9h2i99hnpsyc12dr8sl4zm5m74-indi-3rdparty-indi-nut-2.2.5 \
  /nix/store/9zhn57sdbkn5nysc2dzm28gjfl76ibqg-indi-3rdparty-indi-fli-2.2.5 \
  /nix/store/sq8w1ghcyy7n5ihxs946cg6s7bnzq4b6-indilib-2.2.5 \
  /nix/store/d39qjdpdgbgr7yrr9yrpvmnrkp1b0vx6-indi-3rdparty-indi-gpsnmea-2.2.5 \
  /nix/store/2g8s9wrwcqf6wmk8d2npz9c8al0wbfas-indi-3rdparty-indi-gphoto-2.2.5 \
  /nix/store/bh06zxddkrzy0d055cb1nlyyigdyndha-indi-3rdparty-indi-gpio-2.2.5 \
  /nix/store/d559di589gjmvgfk14fh0xfh8cg2b2f9-indi-3rdparty-indi-asi-2.2.5 \
  /nix/store/w2rpvglc1mqvhwq9m6jz2gmxjdra0pf8-indi-3rdparty-indi-orion-ssg3-2.2.5 \
  /nix/store/qqyvs5z0gqxh8jqxkb1fz9sf29pd3rfa-indi-3rdparty-indi-bresserexos2-2.2.5 \
  /nix/store/lvri6ay08bj7y998ld9398yk86d2c7hp-indi-3rdparty-indi-aagcloudwatcher-ng-2.2.5 \
  /nix/store/icmf2l5w6f56wqij6wd6fxbw8khhs0m0-indi-3rdparty-indi-dsi-2.2.5 \
  /nix/store/fx47f49cn3jiilkfpc8i6z53lzxrnm7d-indi-3rdparty-indi-weewx-json-2.2.5 \
  /nix/store/q8kvp1cqs2y2jc6qdfjzirmvx8wb7syx-indi-3rdparty-indi-limesdr-2.2.5 \
  /nix/store/1v65qckpkci35435mpd5wvayfgh5lysd-indi-3rdparty-indi-qsi-2.2.5 \
  /nix/store/k4p32s5rlsavxmgbyvvqcz885vq8ncnd-libxisf-0.2.15 \
  /nix/store/9mfdrrvdqhzwwzg2r69nc2yrrf7kpad3-indi-3rdparty-indi-duino-2.2.5 \
  /nix/store/m8qixic4cbn83f86y7jjpf6pj4ipfza3-stellarium-26.3 \
  /nix/store/76nf1q7d38f7k0773c0iz96ml5dnhci3-indi-3rdparty-indi-rtklib-2.2.5 \
  /nix/store/i2migml68r975bf3771bv959nc5x3a0a-indi-3rdparty-indi-rolloffino-2.2.5 \
  /nix/store/g6zjkk9f5397qsndapg0gszrmvjdlf7j-indi-3rdparty-indi-sbig-2.2.5 \
  /nix/store/z3g3wszy59njpcm5bkbchpg7fk0rr400-indi-3rdparty-indi-pentax-2.2.5 \
  /nix/store/ad2vwlwyn4dzyx5bcwrwv08n2p8casp3-kstars-3.8.5 \
  /nix/store/yb9yid79z87rj3agcr69vi24crbvy94d-indi-3rdparty-indi-beefocus-2.2.5 \
  /nix/store/wb77gh7hgs0mj21nn2vxfyx3dsvhxrx5-indi-3rdparty-indi-gpsd-2.2.5 \
  /nix/store/98blrwcqcw3g64ihviabwrjb9028sn4w-indi-3rdparty-indi-qhy-2.2.5 \
  /nix/store/jmw84dmfsaikz0i7d3yrp0y3f7jqjq3k-indi-3rdparty-indi-nightscape-2.2.5 \
  /nix/store/z1jvbrh9i7jamsxy2s99r29fcqwqdyhn-indi-3rdparty-indi-apogee-2.2.5 \
  /nix/store/q6hm5gf6r120p7y337jj41gcm8qzcpas-indi-3rdparty-indi-astarbox-2.2.5 \
  /nix/store/3km0jlcp5bxghb7xn6pjkhlpfqrk8hc0-indi-3rdparty-indi-mi-2.2.5 \
  /nix/store/hk674jais8l88bwjzlapff17p43gb1vd-indi-3rdparty-indi-armadillo-platypus-2.2.5 \
  /nix/store/zyizlnnql8258h6fia1aq1w180p8h8w2-indi-3rdparty-indi-toupbase-2.2.5 \
  /nix/store/6r4awz05184aj1wk1frcv13myxr626qm-indi-3rdparty-indi-astroasis-2.2.5 \
  /nix/store/vwd7pq35m2l44wxss55dirjnnm0h9d28-indi-3rdparty-indi-gige-2.2.5 \
  /nix/store/x1ngxwa1czl0rgg4bpkxvnwc6gsw920r-indi-3rdparty-indi-fishcamp-2.2.5 \
  /nix/store/l29gxxgyn0cbrff0i10z6lp7dkvvrl31-indi-3rdparty-indi-ffmv-2.2.5 \
  /nix/store/3hiwiq98kjr3h61nl54jwzpcnwbxvggh-indi-with-drivers-2.2.5 \
  /nix/store/qiyd5m26ich0l7d09mx9la1shcaqjrg5-indi-3rdparty-indi-shelyak-2.2.5 \
  /nix/store/rw35ak003vrxs6x3nvvi3p03ahhdpqs1-siril-1.4.4 \
  /nix/store/nn05is71mly4y76hg1jq4crm075adh48-indi-3rdparty-indi-inovaplx-2.2.5 \
  /nix/store/ia7j1x5yw3bw337iywraiwk5a2dahbag-indi-3rdparty-indi-avalonud-2.2.5 \
  /nix/store/viy4vk0aqljh02aq4ycm3s6hcql536nr-indi-3rdparty-indi-mgen-2.2.5 \
  /nix/store/701967ij9dvqzy2fnp3lgq8ww1w2l0xg-indi-3rdparty-indi-nexdome-2.2.5 \
  /nix/store/cbjfrdq8xrx1jwxbskfwyh02nfv7kqn1-indi-3rdparty-indi-starbook-ten-2.2.5 \
  /nix/store/bs6bc692za0jwck5z529s4vzi2xzs86w-indi-3rdparty-indi-eqmod-2.2.5 \
  /nix/store/nd01bh4i0835c681kxvwbdji0kfc7gfc-indi-3rdparty-indi-atik-2.2.5 \
  /nix/store/mbkfbwgjm4jzybaa7ybiby06x65px7wi-indi-3rdparty-indi-avalon-2.2.5 \
  /nix/store/vsw50yldw8q179bzk49cd5vjyrcbp4gb-indi-3rdparty-indi-webcam-2.2.5 \
  /nix/store/rjwld5xrpfiv7ml5gmyw27ycl509n4wk-indi-3rdparty-indi-talon6-2.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlfj77rwp2bsybwfbyx1wig1iplv0qaq-indi-3rdparty-indi-gpsd-2.2.5 \
  /nix/store/xckhlxagfs8arc7qb6dcwyqm1zpg048m-indi-3rdparty-indi-starbook-2.2.5 \
  /nix/store/rjas92h9p8k3m8r984a92mn5bmgj3ikc-indi-3rdparty-indi-gphoto-2.2.5 \
  /nix/store/q1mkzsig4cv3hmph16r64z3qn1y03i69-indi-3rdparty-indi-duino-2.2.5 \
  /nix/store/8nz301fd1nq9i99gxz9cq1idlk7gkqhx-indi-3rdparty-indi-nightscape-2.2.5 \
  /nix/store/x8168fg44nx64fykbr25v6vzc2lv5324-indi-3rdparty-indi-avalonud-2.2.5 \
  /nix/store/rc1va9ljv9z22wkj90vi7i25yhqz1r89-indi-3rdparty-indi-ffmv-2.2.5 \
  /nix/store/mhm8wlpf0w7xq22b83q43bxsm1ybzayj-indi-3rdparty-indi-toupbase-2.2.5 \
  /nix/store/hvv173mq99rsibr39xpqic2gjdfy5yxg-indi-full-nonfree-2.2.5 \
  /nix/store/nglk3kk6r7fxl8hy1rgb5pdhmi79wzwz-indi-3rdparty-indi-gige-2.2.5 \
  /nix/store/v2cwfh57nar3m29pnsjqygl3jgrxdsn9-indi-3rdparty-indi-playerone-2.2.5 \
  /nix/store/sk8b9ifmcq6hnzdgglcikykxjgmfmwgi-indi-3rdparty-indi-svbony-2.2.5 \
  /nix/store/46z1x6cwqnan9vh521j747q1jsqfg2s9-indi-3rdparty-indi-eqmod-2.2.5 \
  /nix/store/9vax2v6zjsklkfa48800g023kks4psg3-indi-3rdparty-indi-gpsnmea-2.2.5 \
  /nix/store/6xjq92i5rxflnvp8mbwzxigd9niqcsv7-indi-3rdparty-indi-weewx-json-2.2.5 \
  /nix/store/vqk4j58rh9jbxrj4329as7cq1142bj4b-indi-3rdparty-indi-nut-2.2.5 \
  /nix/store/7m7qzbi5238vkgm01mllb029w7nqmdcr-indi-3rdparty-indi-qsi-2.2.5 \
  /nix/store/k59irmqp3mdnnlrglkb3px09qwx4h83h-stellarium-26.3 \
  /nix/store/z8yp8g9bpsddc10xn2vsqv8rlqzrp6w0-indi-3rdparty-indi-gpio-2.2.5 \
  /nix/store/my5djwqyshxx3c54ijavwfwbxa0xlmgk-indi-3rdparty-indi-celestronaux-2.2.5 \
  /nix/store/sd3yx8i7q0nhirdbdz7s6j5771yrdjjl-siril-1.4.4 \
  /nix/store/xwh919chimva7w2kzwkniz0vq0acyczk-indi-3rdparty-indi-talon6-2.2.5 \
  /nix/store/qsk6m4vi8prpcxgl3vqlsgdvr2yxhdrb-indi-3rdparty-indi-apogee-2.2.5 \
  /nix/store/1jkps5c9z0vv3xp1cxwihiqbwfybgsv9-indi-3rdparty-indi-asi-2.2.5 \
  /nix/store/8fwv0mrcc5qggssydlv6lbfqh1s14r5m-indi-3rdparty-indi-beefocus-2.2.5 \
  /nix/store/ramlsjqfqc6nbsiwkz3vdf3dr5vd387f-indi-3rdparty-indi-fli-2.2.5 \
  /nix/store/v71nl6fcakcqkqhvlp2ralkkzfisd7rr-indi-3rdparty-indi-astarbox-2.2.5 \
  /nix/store/40j6ax2vy2scq6g7p04mkcxifym9p21d-indi-3rdparty-indi-starbook-ten-2.2.5 \
  /nix/store/628s2pg22nzid5cribd3sx28mj2a3kfq-indilib-2.2.5 \
  /nix/store/w8fg5yifkdhsxmric13pfka83pd6ycdv-kstars-3.8.5 \
  /nix/store/kh3nrxz2lj6la4zdjih1jz154ahb1s48-indi-3rdparty-indi-avalon-2.2.5 \
  /nix/store/ar5j01qn1fx0x8na14qyz3m7y0h527h1-indi-3rdparty-indi-mgen-2.2.5 \
  /nix/store/3k5cpcajsm3ajkscx4hsydq96mvndyb4-indi-3rdparty-indi-qhy-2.2.5 \
  /nix/store/vj6lysyvgadsfcdmz1654ksk9bbpqdc5-indi-3rdparty-indi-aagcloudwatcher-ng-2.2.5 \
  /nix/store/cfyxrkf2y5k1q64hgip6ajwa4nhnp7w5-indi-3rdparty-indi-atik-2.2.5 \
  /nix/store/dsy8h783lacwiwbp8rxl53yz1hp9z4mc-indi-3rdparty-indi-webcam-2.2.5 \
  /nix/store/yra13q2gaqdk8v06a6qj3hj25d729l57-indi-3rdparty-indi-fishcamp-2.2.5 \
  /nix/store/mfp2bwn0s9v8l502r7wa15ldy1kwczg2-indi-3rdparty-indi-sbig-2.2.5 \
  /nix/store/x32l8ff8wrc41zah7niayz20d0piaagz-indi-3rdparty-indi-bresserexos2-2.2.5 \
  /nix/store/sz1ds9w7ccwk8db40chfcjagv69y3l35-indi-3rdparty-indi-nexdome-2.2.5 \
  /nix/store/yzll1gxh2brn9cda7p9gw1wfghm251hw-indi-3rdparty-indi-armadillo-platypus-2.2.5 \
  /nix/store/sxk09xfc76c2mzrz95ih2jjz98hqnxyy-indi-3rdparty-indi-maxdomeii-2.2.5 \
  /nix/store/cvfnr3zla3pxq4091val6n05r1psiwjx-indi-3rdparty-indi-sx-2.2.5 \
  /nix/store/imsddgaag9vcn8n7pppgsqg73v7iq5qk-indi-with-drivers-2.2.5 \
  /nix/store/q2l1hh6py945czja496gwfl151v6yls6-indi-3rdparty-indi-mi-2.2.5 \
  /nix/store/wa0y2bnv9wmxq0xzr7wlsk8m0n1jmdac-indi-full-2.2.5 \
  /nix/store/zqwr7dskdh8q8sl4vjijyid8ilddlrm9-indi-3rdparty-indi-dsi-2.2.5 \
  /nix/store/8y5ngs8bcz052i5lg1237y4rlyymfggm-indi-3rdparty-indi-orion-ssg3-2.2.5 \
  /nix/store/1f575rshv8nwa5bz4dv10hxr7lg5bmhs-indi-3rdparty-indi-rtklib-2.2.5 \
  /nix/store/l13kh9j7wqscgj5f5ld2c5ipjfgs9i7l-indi-3rdparty-indi-ocs-2.2.5 \
  /nix/store/j3mkygniwphri2njx4igdhzii6smhaiq-indi-3rdparty-indi-aok-2.2.5 \
  /nix/store/aav7xh1rcy1in8dwjsvin7srdgn8av9k-indi-3rdparty-indi-rolloffino-2.2.5 \
  /nix/store/4w2zf2x4wq3231bis29q1xj649151c85-indi-3rdparty-indi-shelyak-2.2.5 \
  /nix/store/h2yky17vpffq075rzsflvx8xbh50kva7-libxisf-0.2.15 \
  /nix/store/6jzr2m37kphnzkxvqxpi4xgg3bf62wdw-indi-3rdparty-indi-inovaplx-2.2.5 \
  /nix/store/82xnvnjh217699mfdkig8ycj3gn0j4js-indi-3rdparty-indi-limesdr-2.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 58 packages built:

- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-gige
- indi-with-drivers
- indilib
- indi-full
- libxisf
- indi-full-nonfree
- siril
- stellarium
- kstars

---
### `aarch64-linux`

  :white_check_mark: 56 packages built:

- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-weewx-json
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-gige
- indi-with-drivers
- indilib
- indi-full
- libxisf
- indi-full-nonfree
- siril
- stellarium
- kstars
