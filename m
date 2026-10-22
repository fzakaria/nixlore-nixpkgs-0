From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zigpy: 2.2.0 -> 2.3.0
Date: Thu, 22 Oct 2026 18:45:58 +0000
Message-ID: <562505.c6348580102@nixpkgs.nixlore.dev>
In-Reply-To: <562505@nixpkgs.nixlore.dev>
References: <562505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562505#issuecomment-6348580102
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562505`
Commit: [`8c1fba3a4e31c416808fd30c5b9c96740d4eeb00`](https://github.com/NixOS/nixpkgs/commit/8c1fba3a4e31c416808fd30c5b9c96740d4eeb00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c1fba3a4e31c416808fd30c5b9c96740d4eeb00..pull/562505/head))
Merge: [`9bd8e1336cd44ff118aa9d12bbb3aab5bb8d490c`](https://github.com/NixOS/nixpkgs/commit/9bd8e1336cd44ff118aa9d12bbb3aab5bb8d490c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39833167817/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kbqs40jfvjvaj32aa72b81qi7ymjz1b7-homeassistant-test-homeassistant_hardware-2026.10.2 \
  /nix/store/3rw95a12i4c42p5kg3a6svdwxi6675ix-homeassistant-test-homeassistant_connect_zbt2-2026.10.2 \
  /nix/store/rqb88gkjjm3knd4qanwpw3xnlysqdjji-python3.13-zha-2.3.1 \
  /nix/store/yw0j70sw3zrj50l3mmzd1kqcd704s50a-python3.14-zigpy-zigate-0.14.0-dist \
  /nix/store/cz9cs964r3ln259mg346jrgnq1p1vq26-python3.13-zigpy-zboss-2.0.5 \
  /nix/store/wvpfg7iym1rhd3rjw9m11narkmx7s4x2-python3.13-zigpy-2.3.0-dist \
  /nix/store/nb7jhww2hv9avzgpbyxr0g21sw2ckf59-python3.13-zigpy-xbee-0.22.0-dist \
  /nix/store/xs6ywm19armn4f56l4fk8bc8cl5m7mxd-python3.14-zigpy-cc-0.5.2 \
  /nix/store/0ja7p8lic7hvp04jp77wynyhklhv28c2-python3.14-zigpy-znp-1.1.1-dist \
  /nix/store/mlhmfrz90a4aaggz5wljwidj2azr4hy7-homeassistant-test-mqtt-2026.10.2 \
  /nix/store/9xllp57b4b5fbw0b5pdh185y1f3gry5j-homeassistant-test-esphome-2026.10.2 \
  /nix/store/pal6m0inp1bh4dcy82shrfdpyc3akx51-homeassistant-test-homeassistant_green-2026.10.2 \
  /nix/store/8c22rjnca8v7f7ddqf4h16kxcn8cgzxq-python3.14-zigpy-zboss-2.0.5-dist \
  /nix/store/2vdfr56189yxpx4wb3h20i6crxw98vmi-python3.13-zigpy-znp-1.1.1-dist \
  /nix/store/n64i373xa3ja2lpplf9y5s1yhg91lday-python3.14-zigpy-cc-0.5.2-dist \
  /nix/store/ailicwbcvqgavphlfr49c2rmpz3b14n4-homeassistant-test-homeassistant_sky_connect-2026.10.2 \
  /nix/store/9s7p8a8qz7agz0iznnvx42990smgy8kz-homeassistant-test-zha-2026.10.2 \
  /nix/store/c9jj9mijg891x6lvvpn7lpm0fp0mgmjk-zigpy-cli-2.0.0-dist \
  /nix/store/w5i92bli0x0ph27lh0ln30kblcdmmj45-homeassistant-test-zwave_js-2026.10.2 \
  /nix/store/d78qxvps4h1454v3hy279f9h0ka6bq5k-python3.13-zigpy-deconz-1.0.0-dist \
  /nix/store/1caxl3ckwcayd12wgckp4fc6x6532pl0-python3.14-zigpy-zboss-2.0.5 \
  /nix/store/6k662xh18f353p43h80lqnrax554dm6z-python3.14-zigpy-ziggurat-1.1.1-dist \
  /nix/store/vphg20jmyvirj8hwjf17skvp6d3pa9xw-python3.14-zha-quirks-2.3.0-dist \
  /nix/store/20npm1gj2kll2xbbjrmph13zylq3krzz-python3.13-zigpy-zigate-0.14.0-dist \
  /nix/store/ppk17cqzkxr2z0djs6j617rb1b5x8y85-homeassistant-test-backup-2026.10.2 \
  /nix/store/8sadn79fkknzis800ksyf1gczm7vc827-python3.14-zigpy-deconz-1.0.0 \
  /nix/store/366q2yi4i74xmbw858cgqyyysq2w3198-python3.14-zigpy-znp-1.1.1 \
  /nix/store/473i7jh58kjz4i7bm0ca1w6149z4kdyl-python3.14-bellows-1.1.0-dist \
  /nix/store/5i41vlfq4b5mjgg4vmzd08wppq57qb8i-homeassistant-test-homeassistant_yellow-2026.10.2 \
  /nix/store/g4wn0px5sbjc1xb5nbw3h6h1fx6cpcbq-homeassistant-test-http-2026.10.2 \
  /nix/store/f8f09j2kcjdc9439zpdz601kmk8lqgfn-homeassistant-test-otbr-2026.10.2 \
  /nix/store/9ygb8rfq9zspprhlpjdqw21krh081ws5-python3.13-zigpy-zigate-0.14.0 \
  /nix/store/zrxbjlixczy54j0s8iw9nflspm12qfqh-python3.14-universal-silabs-flasher-1.1.0 \
  /nix/store/gfg7b822x8hc3hpkjgzsg40z7d57vna6-homeassistant-test-raspberry_pi-2026.10.2 \
  /nix/store/ndfpvx9vbnzb2cvn22y1fwz4j84z0d9a-python3.14-zigpy-ziggurat-1.1.1 \
  /nix/store/q08gd30yhiqg5rdz5pv4zh93nf1dhxph-python3.14-zigpy-xbee-0.22.0 \
  /nix/store/3xb53rjs99nfkgv216fhdz7gdn13r0bl-python3.14-zigpy-2.3.0-dist \
  /nix/store/p8m2hzs63rds9c254m2f1dpqgss8rsdv-python3.13-zigpy-ziggurat-1.1.1-dist \
  /nix/store/0ixyhmf99mkrdrrn9sr4qcws2zdbg1gd-python3.14-zha-quirks-2.3.0 \
  /nix/store/kbyv5psqq2hcb8flva1w66lmx244vrj1-python3.14-universal-silabs-flasher-1.1.0-dist \
  /nix/store/s1zgykyy76cpm3jxca21rrr7pchk026m-zigpy-cli-2.0.0 \
  /nix/store/vvcs1yxnzq4vl146lzh939nc99m571wy-python3.13-universal-silabs-flasher-1.1.0 \
  /nix/store/b0821w3r4hjsks4y4vkmkihzxpbkv8b7-python3.13-zigpy-cc-0.5.2 \
  /nix/store/bp4adja60df3qr6jddpwhr4vk4rl405k-homeassistant-test-analytics-2026.10.2 \
  /nix/store/fsgd6wzy1w61ikklbqi32r4da1nh25j7-python3.14-zigpy-2.3.0 \
  /nix/store/6kj7v1cwz5a2ppvazxxsafs8kmbmllbl-python3.13-zigpy-znp-1.1.1 \
  /nix/store/ikrmx2pk4nk9b66y3jd02wk6yglbynv3-homeassistant-test-onboarding-2026.10.2 \
  /nix/store/xp457sr6nb8v9qisaswxya1i8lwn617w-python3.14-bellows-1.1.0 \
  /nix/store/v0zdfq606lzlxxfa3fql2zzar3lxn1s7-python3.13-zha-quirks-2.3.0-dist \
  /nix/store/y07irfs7n7rm89gxsa791lydrv8sy3nr-python3.13-zigpy-ziggurat-1.1.1 \
  /nix/store/qfkplhdf57z7apz40395w8q8d2kcnhlw-python3.14-zigpy-xbee-0.22.0-dist \
  /nix/store/rvldhn7jdhhgb6fz1hz2d5izviiyws55-python3.14-AlexxIT-xiaomi_gateway3-4.3.0 \
  /nix/store/kiwcpzvdzyprxs6ny16nk6ji09b888a7-homeassistant-test-matter-2026.10.2 \
  /nix/store/3acmqn84wzcd1sicxcjv334cbxcs7bh8-python3.13-zigpy-deconz-1.0.0 \
  /nix/store/0629q3xkj3nhkskgrvymq8rnbf4kd6jg-homeassistant-test-hassio-2026.10.2 \
  /nix/store/qwa625rg0cql2akp374cdjvl9k57aav8-python3.13-bellows-1.1.0 \
  /nix/store/mah2c7yvabhxanq06b78z6z4pfk3lpcz-python3.13-zigpy-cc-0.5.2-dist \
  /nix/store/2gc078ia975c9anxwbk623yycsarqrp0-python3.14-zha-2.3.1-dist \
  /nix/store/kciz9jyy6zb68g7xbkkmfa6bdmwn8jdv-python3.14-zigpy-zigate-0.14.0 \
  /nix/store/7pk2kf154zixlkcjdbxxapqp43d5p6kq-python3.13-zha-2.3.1-dist \
  /nix/store/3r73r64mjbayd0l78q2s21bnylvycp2h-python3.13-zigpy-xbee-0.22.0 \
  /nix/store/34s14ffkmgsjipwddjsvf7ji25zpdmdf-python3.14-zigpy-deconz-1.0.0-dist \
  /nix/store/jdag4azbf3x05yc91rikz6mj3hpps05j-python3.13-zigpy-2.3.0 \
  /nix/store/8s19422lci51699j95wama2gxa0nb61b-python3.13-zigpy-zboss-2.0.5-dist \
  /nix/store/xjgw30y5pgkl99kvj8lc7f144vscsp1q-python3.14-zha-2.3.1 \
  /nix/store/65icfifddhd54kzqbv1i1w19jzbbsylh-python3.13-zha-quirks-2.3.0 \
  /nix/store/smzskiw6xj54p54iay7q6s13ip02i9nr-python3.13-bellows-1.1.0-dist \
  /nix/store/bs11mx2rvwa3yw97a9vz62p8a7nh6jk1-python3.13-universal-silabs-flasher-1.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9dn9bnmxfvn2cc4ha9c10078s4xgb9s-python3.14-universal-silabs-flasher-1.1.0-dist \
  /nix/store/nypzkm5hbvsm2jlxywgcsr2g9gij5vss-python3.13-zha-quirks-2.3.0 \
  /nix/store/1cmjsr5kfdlcxdpydj9zi80j0nf9bakn-python3.14-zigpy-xbee-0.22.0-dist \
  /nix/store/m5qz5gb461m4qywyn66qnxsdra7pw619-homeassistant-test-otbr-2026.10.2 \
  /nix/store/fw6y2v0bkbl8r6zh3fhybspbka1wymsg-python3.13-zigpy-zboss-2.0.5-dist \
  /nix/store/6rwgsaqdr4is7rs0j15z9bsk57n52i7h-python3.14-zigpy-2.3.0-dist \
  /nix/store/m8ixp03xvc3kka88p5y091cjnjj7frrl-python3.14-zigpy-zigate-0.14.0-dist \
  /nix/store/l30pf85pxmc7i7pbjhkxypkfyrf9w47d-python3.13-zigpy-deconz-1.0.0-dist \
  /nix/store/ifcfvrxphaj7fvrs2h68ljvgxypgkb4n-python3.14-zigpy-cc-0.5.2-dist \
  /nix/store/24xqagiwfjl9ngjv08z4kwvjvcqdryaf-python3.13-zigpy-ziggurat-1.1.1 \
  /nix/store/23kv0b81bp9i73hxlwzmqyf2clgxdx6i-python3.14-zigpy-znp-1.1.1 \
  /nix/store/g09245vakb9nw5wpdlq6csixnlycj2rd-python3.13-zigpy-xbee-0.22.0-dist \
  /nix/store/wasl8k77m10w6czfc54lyw9i2kh5yybg-homeassistant-test-mqtt-2026.10.2 \
  /nix/store/ca67251z36d7sshi36d1dxiv38s74kry-homeassistant-test-onboarding-2026.10.2 \
  /nix/store/jlmjl5y9d30rkxw44kfclbvvrqkvwxsc-python3.14-zha-2.3.1-dist \
  /nix/store/v5qb5sripm855jwrwj2pinq6245yskkd-python3.14-AlexxIT-xiaomi_gateway3-4.3.0 \
  /nix/store/2nk4y2hgwy2cjv1wfkycyiwfx3gzsa60-python3.13-bellows-1.1.0-dist \
  /nix/store/0d2znc9xy4zvskx4m9ya8msxfir0khaf-python3.13-bellows-1.1.0 \
  /nix/store/sqjdvw68556rypb4z989si75qpkgmhmv-homeassistant-test-hassio-2026.10.2 \
  /nix/store/ri4rwyiis0qj9hza8szs2gqn3dbglayg-python3.13-zigpy-znp-1.1.1-dist \
  /nix/store/5gvl4mf3ab3023akxjxqww1rrbhi6fbj-python3.14-bellows-1.1.0-dist \
  /nix/store/mxb0jd8g436abdqhgkqqjz4k5c4xkly6-python3.13-zigpy-ziggurat-1.1.1-dist \
  /nix/store/axpqb9p165qibq74xasnnq5s4y2nh558-homeassistant-test-homeassistant_green-2026.10.2 \
  /nix/store/w16gwcjgawqadkvyfqiwmzbsw1dasg9z-python3.13-zigpy-deconz-1.0.0 \
  /nix/store/dlv6hcjy5zgxqnrv06dajmkc0q4sccy5-homeassistant-test-http-2026.10.2 \
  /nix/store/z470psl4g9dxkmnmm0fbi5nwl2cmal6d-zigpy-cli-2.0.0-dist \
  /nix/store/2rfr83y6qh4alz62jfdm9kjyan0ickdc-python3.13-zigpy-cc-0.5.2-dist \
  /nix/store/9h3pchlldh76skv705n6kzckgpcb0cvr-homeassistant-test-analytics-2026.10.2 \
  /nix/store/9ajsq8jb4g6qs0yf9v9d3kvsx542d7iw-zigpy-cli-2.0.0 \
  /nix/store/pkk18p2n69q2yganpf0jvy74ysdsjaih-python3.13-zigpy-zigate-0.14.0 \
  /nix/store/hnaisb909652rm9vyhs62i3kna68183p-python3.13-zigpy-xbee-0.22.0 \
  /nix/store/lj9if4x8na271pr5s4lkg27icczwmqjn-python3.14-zigpy-znp-1.1.1-dist \
  /nix/store/zclz7dy65j1mdggn515kdwfiqgp1nqym-python3.14-zigpy-xbee-0.22.0 \
  /nix/store/vq52792m2y7indr8bnp3iv5xq0rfkxv8-python3.13-zigpy-2.3.0 \
  /nix/store/zkvixcmasygx2klfs73j7y1nirvmwrcx-homeassistant-test-raspberry_pi-2026.10.2 \
  /nix/store/hpx0i4bjzvfrl8cwlfqm6xisnqjdgw68-homeassistant-test-homeassistant_sky_connect-2026.10.2 \
  /nix/store/qdy1k09w8zzw3559sy2v55r3cmxcb571-homeassistant-test-zha-2026.10.2 \
  /nix/store/r2n1q690bx61m002wgrz4i9201angdlg-homeassistant-test-zwave_js-2026.10.2 \
  /nix/store/i98ckbk28gjyskp0i8wnc5wl18wwjqiz-python3.13-zigpy-zigate-0.14.0-dist \
  /nix/store/bbad8c4032wg1rfzwv6r7ziviaj2ypj8-python3.14-zigpy-zboss-2.0.5-dist \
  /nix/store/iq60hz29nk76vsv854bylrj4534yk0gi-python3.13-universal-silabs-flasher-1.1.0-dist \
  /nix/store/8acx1aclfr42zfs57dpgphm70a8kcv5s-python3.13-zha-2.3.1-dist \
  /nix/store/as2d92q4is7cncj2amian4k7y08lyhkj-python3.13-zigpy-zboss-2.0.5 \
  /nix/store/1jym99xwrlgaxh9c4y85bwkvq3njx8a8-python3.14-zigpy-2.3.0 \
  /nix/store/cwsfm05vp8kxycy8lg98z188rlxbcyz5-python3.14-zigpy-zboss-2.0.5 \
  /nix/store/zwk32a82zda67g7lnky0rg873pg7fl0i-homeassistant-test-esphome-2026.10.2 \
  /nix/store/sniw5cv6d5qam4shaj7ml7da0sfbwglw-python3.14-zigpy-deconz-1.0.0-dist \
  /nix/store/k6cdhy0p1xd170xcbmyzvhbslh7jyyal-homeassistant-test-homeassistant_yellow-2026.10.2 \
  /nix/store/ji68h4232s1v674yhgmphsid9m79hla4-python3.14-zha-quirks-2.3.0-dist \
  /nix/store/38v9y1cclii3d93czr8y1g923zxd2a45-python3.14-universal-silabs-flasher-1.1.0 \
  /nix/store/61y7g7i1l6dk9135lah4zsnv7q45ygqr-python3.13-zigpy-2.3.0-dist \
  /nix/store/sakc76jd3qick6kq0y45a7r2jxiaqzgs-python3.14-zigpy-zigate-0.14.0 \
  /nix/store/cjs96r78ys1fk3g8w01lnm6cj2pmx9h3-homeassistant-test-matter-2026.10.2 \
  /nix/store/7n008x02ckikhdhhnpk3b00fc1rd12bz-python3.13-universal-silabs-flasher-1.1.0 \
  /nix/store/22fy1lzbklxcx97rdarcybgd5mvbiqyz-python3.14-zigpy-ziggurat-1.1.1-dist \
  /nix/store/cwgf19qglpvbphl4zk3xnakvc1lqq3s5-python3.14-zha-quirks-2.3.0 \
  /nix/store/rl67mwjzwwzfybxsds440nn8wpl8rva0-python3.13-zha-quirks-2.3.0-dist \
  /nix/store/0bawfl7iv7034ccldg6gzw4h1lkfyfwd-python3.14-bellows-1.1.0 \
  /nix/store/76ksff1sa79bv9vilkk1qrcvx8il4cxr-python3.14-zigpy-cc-0.5.2 \
  /nix/store/qff6xhdnl7kc1k45wqiapdkw74gbp0g4-python3.13-zha-2.3.1 \
  /nix/store/s441kqhnibfab9k22g3irq8x8ldwx85x-python3.14-zha-2.3.1 \
  /nix/store/3hh0n9cn96z3y8bjpz3kc7q14i2c3jrk-python3.14-zigpy-ziggurat-1.1.1 \
  /nix/store/rl0khif05czm5jh874kyzpqbn4d0vg8b-homeassistant-test-homeassistant_hardware-2026.10.2 \
  /nix/store/bwi74yi72268w7gl3nw2vdyy6qarwv26-python3.14-zigpy-deconz-1.0.0 \
  /nix/store/wfijxklwmvgyfd1zh3ndf525d0rfkad0-homeassistant-test-homeassistant_connect_zbt2-2026.10.2 \
  /nix/store/bfk0si4y1jgjjlwb12y5qf9hh9w6hfpn-python3.13-zigpy-znp-1.1.1 \
  /nix/store/ak5ylm1j5xlg6w0wp77pcnw83w2bsk4d-python3.13-zigpy-cc-0.5.2 \
  /nix/store/92pa80fqyzq9a830pbpnvfrsf8cxidfp-homeassistant-test-backup-2026.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 43 packages built:

- python313Packages.bellows
- home-assistant-custom-components.xiaomi_gateway3
- python313Packages.zha
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-deconz
- python313Packages.zigpy-xbee
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zigate
- python313Packages.zigpy-ziggurat
- python313Packages.zigpy-znp
- python314Packages.bellows
- python313Packages.zha-quirks
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-deconz
- python314Packages.zigpy-xbee
- python314Packages.zigpy-zboss
- python314Packages.zigpy-zigate
- python314Packages.zigpy-ziggurat
- python314Packages.zigpy-znp
- python313Packages.universal-silabs-flasher
- python314Packages.universal-silabs-flasher
- tests.home-assistant-components.esphome
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.analytics
- tests.home-assistant-components.backup
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.otbr
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js
- tests.home-assistant-components.matter
- tests.home-assistant-components.http
- zigpy-cli

---
### `aarch64-linux`

  :white_check_mark: 43 packages built:

- python313Packages.bellows
- home-assistant-custom-components.xiaomi_gateway3
- python313Packages.zha
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-deconz
- python313Packages.zigpy-xbee
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zigate
- python313Packages.zigpy-ziggurat
- python313Packages.zigpy-znp
- python314Packages.bellows
- python313Packages.zha-quirks
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-deconz
- python314Packages.zigpy-xbee
- python314Packages.zigpy-zboss
- python314Packages.zigpy-zigate
- python314Packages.zigpy-ziggurat
- python314Packages.zigpy-znp
- python313Packages.universal-silabs-flasher
- python314Packages.universal-silabs-flasher
- tests.home-assistant-components.analytics
- tests.home-assistant-components.hassio
- tests.home-assistant-components.backup
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.esphome
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.otbr
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js
- tests.home-assistant-components.matter
- tests.home-assistant-components.http
- zigpy-cli

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
