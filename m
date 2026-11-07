From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-abstractions: 1.16.0 -> 1.17.0
Date: Sat, 07 Nov 2026 08:28:35 +0000
Message-ID: <584214.c6704496228@nixpkgs.nixlore.dev>
In-Reply-To: <584214@nixpkgs.nixlore.dev>
References: <584214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584214#issuecomment-6704496228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584214`
Commit: [`4c944e39dbc935df0d5d0f7cdb4e270b27527d84`](https://github.com/NixOS/nixpkgs/commit/4c944e39dbc935df0d5d0f7cdb4e270b27527d84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c944e39dbc935df0d5d0f7cdb4e270b27527d84..pull/584214/head))
Merge: [`1036bb2489edb7b0d01978971c3d7a5a98549c49`](https://github.com/NixOS/nixpkgs/commit/1036bb2489edb7b0d01978971c3d7a5a98549c49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351496718/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v699xf0wdfq85607rwjcnm04jnyhbywv-python3.14-msgraph-core-1.5.3 \
  /nix/store/yf2pwj95c5zizsbv2z4wmrrf62h2si7i-python3.14-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/iq2d3mfwajysvq8fl1vj18hb5rmagvm9-python3.14-microsoft-kiota-abstractions-1.17.0 \
  /nix/store/akgzgwi2mabd24y7kw6bqh2f52c237q5-python3.14-microsoft-kiota-abstractions-1.17.0-dist \
  /nix/store/ch5m4accxwqv72hhi3jncqx91lzqas3r-python3.13-msgraph-core-1.5.3 \
  /nix/store/lxga54l1k49hrylr1nc1ma72ra15dh4v-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/9paqssrp2ig1z5x0fdkxq74j64rcdsiv-python3.14-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/jclvl89810pannb1z9np3yw21s7gipfl-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/2p0x3pdjjhda1b7nhm0jz9ybg4fzk16b-python3.13-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/y5il8vjy5masrdi4ywh25ykk0x61ia0b-python3.14-parsedmarc-11.0.4 \
  /nix/store/i9zmrl1601rd16b5lxgfhy4kajvkl4fk-python3.14-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/fqw0vhk4bpjpakl6gpda6h2chfh7aqw1-python3.13-microsoft-kiota-abstractions-1.17.0 \
  /nix/store/3igq6is5v4ravi7bhv557kvqlqvvxsyc-python3.13-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/a1qa3xvrz7ksbc2l5377qai2mw3n6ff3-python3.14-mailsuite-2.3.2 \
  /nix/store/rynh428n3na3sdrnxf4iyscjcy8bpnid-python3.14-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/rys3b25kfszb8jrmiz83y548bbn1grbg-python3.13-microsoft-kiota-http-1.16.0-dist \
  /nix/store/k3avispla10lrkfrgkgpald0xwn1z1pi-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/9rck8l8lpm17v1q77f1vz2bymrigz8dg-python3.14-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/cvw9ka928s1f3njpjir0mn6c8szj1yvv-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/0j7lal7pdi1n8g1w1cd20phfi96cq8kl-python3.13-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/i3scji69sqk4r04mzrh9f94ww42f7irb-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/f3syifx99kfnlcks25kdfv4j5sxr22am-python3.13-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/bi4fcx38vz2mzc3a46h5zz234cp012g0-prowler-5.47.0 \
  /nix/store/q55x02y09hf7qxg8l4dgqw3ncgmrq26n-python3.14-mailsuite-2.3.2-dist \
  /nix/store/5xf2szdj8vc2avvhl62dnv95gdn41f78-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/12zxrh48jjxpwpcn2rlf16y989zyivs3-python3.13-mailsuite-2.3.2-dist \
  /nix/store/055j86hczvd3p6lahri7vlcpxq51a1lw-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/4cc1av6qp7lc27b4hjidj4xmxpik7qv4-python3.14-parsedmarc-11.0.4 \
  /nix/store/3ywy2i1rbh0h4zlgxhxcfglc723rwwlf-python3.14-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/8ifrswnb9qqwgwbdi5jxdq0nf13971vm-python3.14-microsoft-kiota-http-1.16.0-dist \
  /nix/store/11q2czb2qkqhz6swbgr835z39i63z3j8-python3.14-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/27gdv12dn2rkg9nkbfw7m42lrjl5mdad-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/0wckzn4winw21fzlayzdmdc3g2j1vab3-python3.13-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/yqmi5s9gx30bv1l2d9aj32y444axqc3j-python3.13-parsedmarc-11.0.4 \
  /nix/store/lkq7xl9bw4fmizrfi3rk34bzaflrr8j0-prowler-5.47.0-dist \
  /nix/store/alk6m68c7r0yk11b9fc6z6sb7yy32f0m-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/gplkqx4bdl4g0yaz5a8hd22hzfgpani9-python3.13-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/p6cd2nghjbask8rwgdz0hjnp3px77vs2-python3.14-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/rks8hinc71ixrnfy30xgk3avgazc4qyp-python3.13-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/zpfsilmzlhr44z0qy27ks14jv6vn4gg0-python3.14-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/dq68afakvrc1sdislp5dsdr4gvdixky1-python3.14-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/zhlkk2isiq3yrrahv6w9lz35grpxkvqa-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/ih1r2rl11m3gz2gbgkgvjpr98gfwspz9-python3.13-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/m5sc5kcmvql9mzcrnhh4wckax40x68h3-python3.14-microsoft-kiota-http-1.16.0 \
  /nix/store/1dxp5vxp0r3gsa0k86cqralihrhg11fm-python3.13-microsoft-kiota-abstractions-1.17.0-dist \
  /nix/store/l9i23lz8ay0vjygly29qxjqg23aihiww-scoutsuite-5.14.0-dist \
  /nix/store/3al4062yhlkca1rxkbn02pr9y9pv4yn7-python3.13-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/g7ga4fha9x2p2nwl2pzdwwgxa7b7d478-python3.13-mailsuite-2.3.2 \
  /nix/store/1mkp3ljj42xrfh3f9yp102qf18bycvpb-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/3a338w3fpchmvwddqbry9yyfgj6rkagq-python3.13-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/ppdzp303fngz8vm5dsnsvns3wm5bx6m1-python3.13-microsoft-kiota-http-1.16.0 \
  /nix/store/nghqkwi8042fpxb666kwjip5rmpa28fc-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/fvkzgp78wg0d56h8nj6mv9fns12rfb7w-scoutsuite-5.14.0 \
  /nix/store/2f5c3cq1qrihdhwifc2xk1hk5mqhkg99-authentik-2026.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k80894nrna52bqpj4b4n0d19fy28g21q-python3.13-parsedmarc-11.0.4 \
  /nix/store/255zd4bhc5j1qgfrqg5m7vrzwnnr5k4z-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/w8af3nvjydvv8q4gvn9xyr5jb63p7vbf-prowler-5.47.0 \
  /nix/store/inzwdwhvc729pg3jvwhs362y9m54xxkf-python3.14-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/wal39g5mhjczjydi3dmjiimvdp5pn9vs-prowler-5.47.0-dist \
  /nix/store/2kfscyvv4ny4wd39962fvppf51v0fym6-python3.13-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/1gc1ji2xskir4306zhdmq2zbpgfypd3h-python3.14-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/gsar3241vzwylzkn8azpmzi0pz91famy-python3.14-microsoft-kiota-abstractions-1.17.0 \
  /nix/store/rfvlizml0sgk1xx80mz50h8rv9fwhj24-python3.14-mailsuite-2.3.2-dist \
  /nix/store/6c3mi7cckfxadzzw06gd39hcinx0arjq-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/07456kkjsprj9pa9jyicww5f66qhny74-authentik-2026.5.6 \
  /nix/store/fw92fmrx8c7g3apcqigj5db746ijn01m-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/f6l5znkxc3scbb4bfif0zc3yjrkmrih9-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/ayd7i5s1xaqx7rx3mmh2winkr7zr9w0i-python3.13-microsoft-kiota-http-1.16.0 \
  /nix/store/r78gmjg8ss46cwlqh8lb1bwz7vkvqz1h-python3.14-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/k54mbzy73xj42l4l38q8lpn39vpqgdp2-python3.14-parsedmarc-11.0.4 \
  /nix/store/l6bzy6rlfgyba5066pqwgpai5b0lizg0-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/s1lizcyk2yy104rfpp53g7ppagblipm6-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/pl9qf63naabry4k34laysckri9x9687a-python3.14-microsoft-kiota-http-1.16.0-dist \
  /nix/store/1zrc60kh2vbhwggm91625fkhkqdvdy7m-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/higarz9i0jczalm1gwqaympyrynj5asr-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/gsd8my79y0cxaf78f13iaf238jmzij4h-python3.14-microsoft-kiota-http-1.16.0 \
  /nix/store/cpfvsjihfc38zjdnf0q09w3hfqlar597-python3.13-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/5i6gfkgghd87iw0xccnsj755cz3mnzwb-python3.13-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/3ggdg2pbrnbvnkv5n4j91d4z4i708372-python3.13-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/bbsm5k6zba045zi7n0p5av5qkzsihqw1-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/f84sjsk3xv3hlc67671gclqxla8nwiwb-scoutsuite-5.14.0 \
  /nix/store/2c4iih3v3r65mjsyxz2f0kjm8ryh21xd-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/q9f0pr8m3v87q69m94nyrhyipw3wq70q-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/s1fngfa9z7jkg4rs1aq08laifqgq05jw-python3.13-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/b7k3nh6f045j5sv4wn1pbg76blbzadab-python3.14-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/20qfx5kldrgaygffi9k5c3kz6bhjccfr-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/vh3pl9h02ibj8dmiz9a3h96pdlv32k88-python3.14-mailsuite-2.3.2 \
  /nix/store/y7hwjppxry2d1z807z5dk2g2r0918nqa-python3.14-parsedmarc-11.0.4 \
  /nix/store/6qlv3vn8l36v6xsks40ky6d99ckxqsh2-python3.14-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/2gzqi4lkhh3mlq9wdfd03xlxsy85y40m-python3.14-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/0c02jvnjdzjynhb91j0ms6cb9z45bmb0-python3.14-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/kqhfjpyd78k2nxvprk2q86qbqzx4na0m-python3.13-microsoft-kiota-abstractions-1.17.0 \
  /nix/store/h1hyki6i4nx7acj401n1056nylr2688g-python3.14-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/vs17fj8sy7sx2va774bsm9338hkcdm39-python3.14-msgraph-core-1.5.3 \
  /nix/store/95rm7kd0xrs7in733ncmw8lr56m08y0v-scoutsuite-5.14.0-dist \
  /nix/store/86qa1nza65vcqpndhhccj81d82s1cij5-python3.14-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/8r07i9rriafwh7khrrkfnxbf8ikfdqwg-python3.13-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/1pwxzjylw7vjh4w6lkhkwgshj0kn4ya8-python3.13-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/zdbrbf1amijapq80l417gjk22rvz0l78-python3.13-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/vq5nzg7w17rzsg7blcxvb2iwadxdwiqr-python3.13-mailsuite-2.3.2 \
  /nix/store/1w1rjbrrb58hiqzdzqkrvz8fy14jxllp-python3.13-msgraph-core-1.5.3 \
  /nix/store/80rh18j70jvvl32g8pdfs6b1bm0c31bl-python3.13-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/b71irr043f31a76w6wr437jhkf7gvidr-python3.13-microsoft-kiota-http-1.16.0-dist \
  /nix/store/5wc8lqdacxlcxi7h3cplhy4g96dya0f2-python3.13-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/0awimwzizmx3i9hiiidvlqzi1xcp8wzk-python3.13-microsoft-kiota-abstractions-1.17.0-dist \
  /nix/store/n5f19knrbk2y761jfy68gxwc72rcpgnc-python3.13-mailsuite-2.3.2-dist \
  /nix/store/gvisyl506rf5wd89fnhvhwiw4vy1qdx0-python3.14-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/ain1dy4893n18l5cip6nggyvrflx82sc-python3.14-microsoft-kiota-abstractions-1.17.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lc7fy5fwadxr2affvc0jnldghl9wssvb-python3.14-parsedmarc-11.0.4 \
  /nix/store/15pfmj5sw3hh42dvab4gbm3jn6b0hz2x-python3.13-msgraph-core-1.5.3 \
  /nix/store/b8inb1ws4a8m6yzjknc5nrh0cn6sxkbb-python3.13-microsoft-kiota-http-1.16.0 \
  /nix/store/7n59a8i2h0s2i1xwwz395wy5aci0qhv3-python3.14-microsoft-kiota-http-1.16.0-dist \
  /nix/store/ffb2zjg75csx0iz287m4858z2pzhyaq1-scoutsuite-5.14.0 \
  /nix/store/k6wl411jmjzvibpri21fnn8vvi60y3pv-python3.14-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/m06nsfy8prfij4c6h4lly0iax4kpk9c9-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/wcm0177bvy79gk7v0vcjrwy7hw0fn8jw-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/56z5075355ad8l7xrdhyjrkv6y9wnbhd-python3.14-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/2gryd0jnijw708wgifx1whlzakyijqzd-python3.13-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/3a0a48rcx37291win1aj4f5hsra09rc1-python3.13-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/43md5y03z7f4lw6k7aal2dfqmm0zk5l1-python3.14-parsedmarc-11.0.4 \
  /nix/store/5455y03g5n6ld9n1h92mhgyffia6k03i-prowler-5.47.0-dist \
  /nix/store/6xsr5aanaqi2nmvrpmsmkry6a7micw26-prowler-5.47.0 \
  /nix/store/zx1f4ip8c2jv48yklkldx1flhygxf5x5-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/xizcblkxhjnhcqbw5plz4smyyrv0hci1-python3.14-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/2ppsvh1c1sdlf1fmlg92w503wiz45a6c-python3.13-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/c085z44n0zs0q23r71xy7v2f4ij5mwhl-python3.13-microsoft-kiota-abstractions-1.17.0 \
  /nix/store/b6cnzkzzip4zwy7vcwf1smvgx36zbrz8-python3.14-mailsuite-2.3.2-dist \
  /nix/store/9lrgwjsggc3kqyhps2685wwry2w6xks9-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/srmqngsdkr6ffmxy7nc4gd8a2srxjvnx-python3.13-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/klh33z87fbga6fvc77azylnq9m3flrw2-scoutsuite-5.14.0-dist \
  /nix/store/yc3373y5ay8j9vivzqzr1wd4lqqhn4ls-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/fwp9561zmxs61ascqh3wf5bi9x2i3bjw-python3.14-microsoft-kiota-abstractions-1.17.0 \
  /nix/store/cska4wxvjgkqhrl700f48002rb5gm6mq-python3.13-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/jmb8gj2jm2mdw15hnm2csikh8z4wzmci-python3.13-mailsuite-2.3.2-dist \
  /nix/store/hnpyjwl750ql2sn2f2yhs14b5lajin0b-python3.14-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/vdi0ikzhmr2k505nilhz3zn3in366r0z-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/rv7q8k07a11mdfxy85czjwn2ipxr213n-python3.13-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/3iwhjmnzzzkq54z0gamrf12jzgv7qpip-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/vfd3ap0iz6ss0134f2vnb9b456s6mmbx-python3.13-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/30jcm9bh6y41whq36sf1l2w0jx0rdcps-python3.13-parsedmarc-11.0.4 \
  /nix/store/032k3sqy9f6pgygslz4vkgyg0s3b23f3-python3.13-microsoft-kiota-http-1.16.0-dist \
  /nix/store/bckqspwzblkamnnzn96v67l6pl5r199d-python3.14-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/d10g0k9hmv15q69wshjrxc4k0rmlrlsm-python3.13-mailsuite-2.3.2 \
  /nix/store/5g1s9p9dh78incvq1ibpmf5344ba3c2z-python3.14-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/b7x3s9khnzmd3iqkz0is8z1611iwk5nf-python3.14-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/xfhc5fhkg0dqbhwryjim5pp8mf22av7f-python3.14-mailsuite-2.3.2 \
  /nix/store/s0vpxfpj9iic7fw0wim8dhhps2n1dc6j-python3.14-microsoft-kiota-abstractions-1.17.0-dist \
  /nix/store/lvhw1ir1kc4rf966bsviqj73nbjqfaln-python3.14-msgraph-core-1.5.3 \
  /nix/store/67kx08l7hdj578p0vr208r0qx2vp0pk7-python3.14-microsoft-kiota-http-1.16.0 \
  /nix/store/v1cjbh8m0fkakh4znis3z41zfjirxd8g-python3.14-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/j91wg3z0q9fhz0bf4xapvckadsj32sd7-python3.13-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/i077vfvsyrswq97k55dy8aahyhnklpkf-python3.14-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/60ric9dlk9hmlf5zldjfmzx0vrl17bgl-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/5xr7yfckhslb0mwn6n9pzygycjyakqfc-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/cf6gvg2hiypv57d3g684paf0wi18rndn-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/kwr5i5mrv26bsfbwyvyr9jfk0i7q5mc0-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/rr8pmrlpq0n65rai5gv2bxhjxn34916l-python3.13-microsoft-kiota-abstractions-1.17.0-dist \
  /nix/store/nv5lq5x11kv3mngsbmcknfpbzzhcwbl8-python3.14-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/isjdh1avnm238sxcrwpbzxw61ml9r1k7-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/ya2lna2r2n43blsprkv2hzk4zys5skmc-python3.13-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/llh93zpyj6r52qlr92zzgahcbs2b4kwx-python3.13-microsoft-kiota-serialization-json-1.16.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-abstractions
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.microsoft-kiota-http
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.microsoft-kiota-serialization-json
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-abstractions
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.microsoft-kiota-serialization-json
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
- authentik
- prowler

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-abstractions
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.microsoft-kiota-http
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.microsoft-kiota-serialization-json
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-abstractions
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.microsoft-kiota-serialization-json
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
- prowler
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 25 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-abstractions
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.microsoft-kiota-http
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.microsoft-kiota-serialization-json
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-abstractions
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.microsoft-kiota-serialization-json
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
