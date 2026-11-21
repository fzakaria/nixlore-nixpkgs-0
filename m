From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: 0.42.1 -> 0.43.0
Date: Sat, 21 Nov 2026 00:24:42 +0000
Message-ID: <590261.c7054073193@nixpkgs.nixlore.dev>
In-Reply-To: <590261@nixpkgs.nixlore.dev>
References: <590261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590261#issuecomment-7054073193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590261`
Commit: [`e57dd745a3610cd8d4db738be6a334c65d09b2e3`](https://github.com/NixOS/nixpkgs/commit/e57dd745a3610cd8d4db738be6a334c65d09b2e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e57dd745a3610cd8d4db738be6a334c65d09b2e3..pull/590261/head))
Merge: [`d55750aa6f9ea223194b015c7e792729de49c75e`](https://github.com/NixOS/nixpkgs/commit/d55750aa6f9ea223194b015c7e792729de49c75e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44833848253/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz59lfvy10i6vlbf097x5sm1vr3ziyzw-python3.14-argos-translate-files-1.4.4 \
  /nix/store/4l6h6qc2lfizgz9jmclidrpj67g6w3bb-python3.14-peacasso-0.0.19a0 \
  /nix/store/r7b4xfw8g6s883zr18nsvrm2bzssdq0j-python3.13-docling-jobkit-3.9.1-dist \
  /nix/store/8i5h8rzl6jvhv7gchcldrikr2ks78lf5-python3.14-heretic-llm-2.1.0 \
  /nix/store/rl630mnymf3976dlc98vdc4671zy86zh-python3.14-translatehtml-1.5.3 \
  /nix/store/4r6hv61acqfhj6iacbwap8v5dsnjvfma-python3.13-argostranslate-1.11.0-dist \
  /nix/store/x11yyyi1287sw53p74m5swj87c665w8x-python3.14-libretranslate-1.9.6 \
  /nix/store/f1awnmbjgpdfw2r3rprj3glm4nrcczx8-python3.14-cltk-2.0.4-dist \
  /nix/store/q5fgxjygck993fwqxs458wbrnjpa781v-python3.13-docling-serve-1.38.2-dist \
  /nix/store/yn60n70pi3sbqafgl2gb4g76m1ny6hmi-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/alq4p6sny2np2q37fkrw0vv7nrjxpli9-python3.14-libretranslate-1.9.6 \
  /nix/store/ydbvagddbgphiaq5fashmpwcqb30kd03-python3.13-argostranslate-1.11.0 \
  /nix/store/jz04jd2cf24bv595yjw3xjvd86q5nqp3-python3.14-libretranslate-1.9.6-dist \
  /nix/store/f52hh45ninch5x2083i87y9jra9mjswa-python3.14-heretic-llm-2.1.0-dist \
  /nix/store/qxw3ahwf1a3ygljbnmyzhkcyj7iyvs09-python3.13-cltk-2.0.4-dist \
  /nix/store/x3zbskir4yqriiilznqxxkmix39q4akl-python3.14-heretic-llm-2.1.0-dist \
  /nix/store/0cbm9g5vmjkn1msaxsl1321i8dv0zw7b-python3.13-stanza-1.15.1 \
  /nix/store/xxrzfwi4c3xzwfz93qfv8mjmwp02alpq-python3.13-libretranslate-1.9.6 \
  /nix/store/r9qjdrjc4d1zw32kpq7vpi8yca4f8l01-python3.14-mlx-lm-0.32.2-dist \
  /nix/store/d4vh3zn0is2ldhj16qfbx4sv1j29sj8v-python3.13-stanza-1.15.1-dist \
  /nix/store/xv8dg5fdy8hj5fv20z4pmp1y3dq073gp-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/zrs87lx2ahb710qq9ya3388nrqz1rpiy-python3.13-peft-0.18.1 \
  /nix/store/4q7sccgji0ffjyx79q9dsikqr8sl9z48-python3.14-argostranslate-1.11.0 \
  /nix/store/rk4x2n8zg4h7srff0v53kvc4p3w9pskp-python3.13-peacasso-0.0.19a0 \
  /nix/store/6qydsvnw98llbsxlrdamzn743xz3mz31-python3.14-lm-eval-0.4.13 \
  /nix/store/m9rikprk9k1aijfv4rdylxgyzqb8h8xy-python3.14-peacasso-0.0.19a0-dist \
  /nix/store/jqg8vl5ln94l7sflknrail0l143m0rcj-python3.14-argostranslate-1.11.0-dist \
  /nix/store/p4czw4ncj6rb55j4vvqmksj6bcbs9yig-python3.13-translatehtml-1.5.3 \
  /nix/store/f3kwxfc310jxlh4y68pfamhvmlcrwv1i-python3.13-docling-serve-1.38.2 \
  /nix/store/5ym4mrp6xii17vsdm1bc6zivk3d2ndq1-python3.13-mlx-lm-0.32.2 \
  /nix/store/sscxvk4cm4r3jk5a449s2n301p6gk4w6-python3.13-libretranslate-1.9.6-dist \
  /nix/store/31wwxlfp40r0l082kzks07h44rq0rxbm-python3.14-translatehtml-1.5.3-dist \
  /nix/store/sclfchv7aml89n0h2k8qyc0x83d1zjs1-python3.14-libretranslate-1.9.6-dist \
  /nix/store/jcdw8kq6qfp4llr2lgfa69wx8nv042b4-python3.13-unsloth-zoo-2026.11.4 \
  /nix/store/dvzimfxq0hjvkjdcs4w5sgwy0pcj2p3b-python3.14-docling-serve-1.38.2-dist \
  /nix/store/6wk16azxm7b3jd1x00ki370xqz73rkn9-python3.14-docling-jobkit-3.9.1 \
  /nix/store/ad8bkr75mjldpl596zhw6m7hrya0basz-python3.13-lm-eval-0.4.13-dist \
  /nix/store/b46qxixglblgqrvx63xr0h4z0f8z2mkd-python3.14-docling-serve-1.38.2 \
  /nix/store/ypchg1461l24zxaizdzwv3i8invp2f1d-python3.14-peft-0.18.1 \
  /nix/store/4advjxl6yz5bq7pz6lfmxdxiblgbjf43-python3.13-unsloth-2026.11.4 \
  /nix/store/dh0yhnn3scd07q7mskz31lzrqi7l2gzd-python3.13-diffusers-0.43.0-dist \
  /nix/store/avpvp2pxgw2aahkrc70l670zaihk1mma-python3.14-unsloth-2026.11.4 \
  /nix/store/h62hi7ifxnma1i2kjcl6fpmdifpyp0zv-python3.14-peft-0.18.1-dist \
  /nix/store/fscg1zzg8hz7l5gnc1mmfnlj36yarp2p-python3.14-stanza-1.15.1-dist \
  /nix/store/zhg5d2l12nfb5s280sxhhhqg8hlsfkxm-python3.14-mlx-lm-0.32.2 \
  /nix/store/g4svh7ssdw8b8n3pcfp3aw4khy4grixf-python3.13-peft-0.18.1-dist \
  /nix/store/dh133hp76h77ywix1f21rksfj7bsrir9-python3.14-lm-eval-0.4.13-dist \
  /nix/store/5155bdnbaxwfk600ws08vqy37h75shvk-python3.13-unsloth-zoo-2026.11.4-dist \
  /nix/store/j331vnhachhfxpqhhqxd7kdrlaxxjv4z-python3.14-docling-serve-1.38.2-dist \
  /nix/store/hrw1cnsfvdnpmafc05jz52ka7d236icb-python3.13-unsloth-2026.11.4-dist \
  /nix/store/1p4ang0cg14rj7wkbvp3nnz3hib2jmxd-python3.14-unsloth-zoo-2026.11.4 \
  /nix/store/063divfqc9yw3wwg7i3h2nqccsqsmj5b-python3.14-heretic-llm-2.1.0 \
  /nix/store/6m8am4k95flngh6m51iy9123lgfa2bd9-python3.14-diffusers-0.43.0-dist \
  /nix/store/cij1yfq7larbzifmsxx08xyv0phh2q11-python3.13-docling-jobkit-3.9.1 \
  /nix/store/l2ix2m37x9miv2d4114zylqc3fddgn2y-python3.13-peacasso-0.0.19a0-dist \
  /nix/store/5w68gpnkg30h5xikhj6zygdh1a5lx2ni-python3.13-argos-translate-files-1.4.4 \
  /nix/store/8py9dmy3lrzkk87mq8dp1b7kr0gpfpdc-python3.13-cltk-2.0.4 \
  /nix/store/cpvdnif4lx1mc1q60jbgpl3b9g1xa8ly-python3.14-cltk-2.0.4 \
  /nix/store/yd3ff1mq2c474fscpl5hcpkwc7c47v19-python3.13-heretic-llm-2.1.0-dist \
  /nix/store/6rpcrxymxga1i33hay96qw6pl1rsic8p-python3.13-diffusers-0.43.0 \
  /nix/store/99qlwvzwl8hzr9b7qgb8cw9jpkg6zydx-python3.14-unsloth-2026.11.4-dist \
  /nix/store/yhg6abd5sagxlx50kzs2inngw1ak2lan-python3.14-stanza-1.15.1 \
  /nix/store/niz0l824byklgahnz46j8v232wdqmv9f-python3.14-diffusers-0.43.0 \
  /nix/store/v4bfwsmq0a6flqq2lny6sfay0xhlji2s-python3.13-heretic-llm-2.1.0 \
  /nix/store/k2qqlf6s9b1ysrm6s1142xqb8a1ql86c-python3.14-docling-serve-1.38.2 \
  /nix/store/mfza0jdjm25qj9bj4m05qwik35gdpa60-python3.13-mlx-lm-0.32.2-dist \
  /nix/store/v5arw6kx57f7bdcfff3w9pa8npzgywd9-python3.13-lm-eval-0.4.13 \
  /nix/store/z7nx13hnl9w5lrgfxmhgggv7csymzf5z-python3.13-translatehtml-1.5.3-dist \
  /nix/store/63s3hlyl3czb30wa9fpf94dx14qyy2gw-python3.14-unsloth-zoo-2026.11.4-dist \
  /nix/store/qy7c36kpcl3wbbiqakw3wv609rjdgn2y-python3.14-docling-jobkit-3.9.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zhdqv6g8sgrbwf3n65b6p22ps3v07yv-python3.14-diffusers-0.43.0 \
  /nix/store/hrvij5i0wm46amnlbr46flpa2yb10kc5-python3.14-libretranslate-1.9.6 \
  /nix/store/l1whb1mnd75n14g6d81hcfigc1byfkgr-python3.13-argostranslate-1.11.0-dist \
  /nix/store/8gj7gdz229jkbsypid8c51cy5lagxr2a-python3.13-argostranslate-1.11.0 \
  /nix/store/imi1kdd6a4n45r4zxr512ph0rz3wjbmi-python3.14-peacasso-0.0.19a0-dist \
  /nix/store/xqh0556imva5r893qmpcnn6c8n9nbjd0-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/kg2a4mcx7g65h6i0kj06nj4rb323ipjn-python3.14-libretranslate-1.9.6 \
  /nix/store/dcdrypkl236iwh2iby4hgg9pybg0290n-python3.14-heretic-llm-2.1.0-dist \
  /nix/store/r3c9zg8xvpaizl1svvrmp3ppcd178g3j-python3.13-mlx-lm-0.32.2-dist \
  /nix/store/3x7ivgkg27ayj9xdncfr7x5wa9yy67rj-python3.13-argos-translate-files-1.4.4 \
  /nix/store/1laq6d9klv8l2hwv9z482g5jg8p5g1p7-python3.13-heretic-llm-2.1.0 \
  /nix/store/rrkh0wggsrm3h79x4aqj915dsln4rn50-python3.13-diffusers-0.43.0 \
  /nix/store/jay7bpf8wl70nzmnrcm5jdbrrh1dr73j-python3.14-mlx-lm-0.32.2-dist \
  /nix/store/imvcqnq4ydys6966g5ayg8wqfkk5mwmp-python3.14-stanza-1.15.1 \
  /nix/store/6ip28kk9gabww3l46vkvzana2mbd7k7n-python3.14-mlx-lm-0.32.2 \
  /nix/store/0saqhsm6v56f95d0sgk6n7a28swkf7r6-python3.14-stanza-1.15.1-dist \
  /nix/store/zl8vfya8pbw15irj6fgbqw33jxck7zf5-python3.13-translatehtml-1.5.3 \
  /nix/store/r0a1ygjqz01prmxw6g187r4g0pdawv36-python3.14-argostranslate-1.11.0 \
  /nix/store/dqsfaa59qvyfj4vc8b5wmk79hy2nfd07-python3.14-libretranslate-1.9.6-dist \
  /nix/store/s19rndgs2by2k3p6hgbpf4lwkn8myi7s-python3.13-peacasso-0.0.19a0 \
  /nix/store/k0hzglzva1bgcrvpl7hlnqlr80md6zjf-python3.14-peft-0.18.1-dist \
  /nix/store/igdhyfjh78l0cffs57yfr2x3vrc1awyh-python3.14-heretic-llm-2.1.0 \
  /nix/store/k4qfrm3bc4rpyfw7xn1fr5bgym9948k1-python3.13-lm-eval-0.4.13 \
  /nix/store/a8zqh1fv35pzr4la3vfdkadwsv2zgz2z-python3.13-mlx-lm-0.32.2 \
  /nix/store/imci60ik1kh7p4r32bfpdb6xq6wjx395-python3.14-heretic-llm-2.1.0-dist \
  /nix/store/bbf6fwbl0wk6xf07qfz1h1344isj3zv9-python3.14-heretic-llm-2.1.0 \
  /nix/store/wagfz5m9npq70y1ybvfvfk7cvmlq9m0g-python3.14-lm-eval-0.4.13-dist \
  /nix/store/hr4xzhxrxbr1v8h9pyrmf8lpv2rp8gzx-python3.13-peft-0.18.1 \
  /nix/store/xw7h97mkrhj49jm3ga68cx2pd4zlh5x3-python3.13-libretranslate-1.9.6 \
  /nix/store/ivyh54cpfpn1pypka93rvpv02i42q87m-python3.13-translatehtml-1.5.3-dist \
  /nix/store/4sp5zf5fc7rf68l9b9hnb1b9f8ifn5hx-python3.13-peft-0.18.1-dist \
  /nix/store/w47wwzskkvh3n9brbxn4kd57snw6ma6l-python3.13-lm-eval-0.4.13-dist \
  /nix/store/g5dl7b6p0qkdb2dsxhl4cx6h1c7bdq3f-python3.14-peacasso-0.0.19a0 \
  /nix/store/547diq0ihjhz4nszlzkh3cdgdh2j5b64-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/n3cdxazmd0havx1m4rvjqp8b0qa3dp33-python3.14-translatehtml-1.5.3-dist \
  /nix/store/fw6rs216zn46vbh8d72fw1bsfz36q274-python3.14-cltk-2.0.4-dist \
  /nix/store/h9rxz8s94d2wacm29vmhimgk4ckx0jyg-python3.13-stanza-1.15.1-dist \
  /nix/store/470hawm7hpgyyw6gwblbm9vqnz2q8vr0-python3.14-lm-eval-0.4.13 \
  /nix/store/rhf5vib38xf9133nhrr9nl3xpqg3j7jf-python3.14-diffusers-0.43.0-dist \
  /nix/store/wg9k1yfrmh2gxbscwc28ggj3pnlld2qy-python3.14-argos-translate-files-1.4.4 \
  /nix/store/s4mb671bxgw7mivjwh3ikhwbvvhpvrw4-python3.13-cltk-2.0.4 \
  /nix/store/pd1nafbd3hmpa3x1x1drp41q31g90c4a-python3.14-cltk-2.0.4 \
  /nix/store/ha4094nmrc01npjdkizccpg2adcdjxgn-python3.14-libretranslate-1.9.6-dist \
  /nix/store/hkg2595xal4mxpssgmrm5f5bsl14vg9p-python3.14-translatehtml-1.5.3 \
  /nix/store/jm3xb15m9y69dcr6fb60n2lgkj448rp6-python3.13-heretic-llm-2.1.0-dist \
  /nix/store/4zrpy2ifms6705jwrp5p0iqiqim5d18a-python3.13-diffusers-0.43.0-dist \
  /nix/store/qi6ljhhyf7a8vag7ldd2r84srq1apxll-python3.14-argostranslate-1.11.0-dist \
  /nix/store/f45l598fsrhmq4vs7akmidfgk3rgpr4v-python3.13-peacasso-0.0.19a0-dist \
  /nix/store/axv7fh3cffgycla9lrvdqlwvz4nhdk89-python3.13-stanza-1.15.1 \
  /nix/store/8jmgi4f7y76821vfpwjv3agz1zjxrwdk-python3.14-peft-0.18.1 \
  /nix/store/krmgc7whgcq1i6gjcc5dargxbjzkh449-python3.13-libretranslate-1.9.6-dist \
  /nix/store/mk9r28139p2svbj6fsjc8hrn74zahh92-python3.13-cltk-2.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qrxnjicf3r2wld0nmdgrwfk97kasanss-python3.13-translatehtml-1.5.3 \
  /nix/store/8ph3yhhaql0bngngq1ndq6na01yfcdnh-python3.14-translatehtml-1.5.3-dist \
  /nix/store/ynlvldawa03siwkj35zml3rx5ydzv8n0-python3.14-cltk-2.0.4 \
  /nix/store/xxhgc9dyc9rp87pz3xj4xjnmv74xby74-python3.14-translatehtml-1.5.3 \
  /nix/store/yrvkd6smq07f139fkqbq7vk3n3xn8fgg-python3.14-libretranslate-1.9.6 \
  /nix/store/0h2cq4gs1k859zr0lk6zy8piff4sk90v-python3.14-heretic-llm-2.1.0 \
  /nix/store/jir1cqc0d2gdvlbdvcrgjip9bakpf2xb-python3.13-cltk-2.0.4-dist \
  /nix/store/35j2plg06v7qzw3vpqj8z7rwvzfsdm1c-python3.13-heretic-llm-2.1.0-dist \
  /nix/store/ald7maj6s4nq677qg1329dh2bckz2hqi-python3.13-libretranslate-1.9.6 \
  /nix/store/8kk6q7qq8a7vamd2wkfmfpn3ylslq296-python3.13-argos-translate-files-1.4.4-dist \
  /nix/store/2cl8h0shxjq4h0fhw3a4np387s740h92-python3.14-stanza-1.15.1-dist \
  /nix/store/hkd21x92ys3j94axrsi342sqznjpky5d-python3.13-translatehtml-1.5.3-dist \
  /nix/store/48x7a11dypb2czbc2g1jvdaqlnfwps4a-python3.13-diffusers-0.43.0-dist \
  /nix/store/3xjd4w7c0jjyiq3a9kkxs5jd4gmk2f4d-python3.14-heretic-llm-2.1.0 \
  /nix/store/p8h7afncqigih49bzcf4y3azyi8vfpxz-python3.14-peacasso-0.0.19a0 \
  /nix/store/1apkr9x6p35ykjq4c8pam6834ssylb4p-python3.14-diffusers-0.43.0-dist \
  /nix/store/4g5lig5lvn9inw8hzz3bpj9m1vnnfqmf-python3.14-heretic-llm-2.1.0-dist \
  /nix/store/my6z9gz710nd3z8vqq3z40fh1r60cxvf-python3.14-argostranslate-1.11.0-dist \
  /nix/store/bwisbb48xrv1hh1mfminmarl6f1d365p-python3.13-heretic-llm-2.1.0 \
  /nix/store/kv6i68qrs6k9kwhks7c0jimk6qn16xnd-python3.13-stanza-1.15.1-dist \
  /nix/store/0rpwq3hdyqa2pax253smx6zjh2dfl47c-python3.14-lm-eval-0.4.13-dist \
  /nix/store/3wfwrhf7cqwnrh7a2mj8xz7qz5mp0vii-python3.13-libretranslate-1.9.6-dist \
  /nix/store/nq94a1r1zawj7ch32csk1ji1m1kk6cgc-python3.14-rembg-2.0.86 \
  /nix/store/5bg1bjizrd6zy7dv90zs64rvv7h7xshx-python3.13-peft-0.18.1 \
  /nix/store/nrjgn442mal1fxivk834c30g055p3wl7-python3.14-cltk-2.0.4-dist \
  /nix/store/c35k1yq6lzglj8q87rfsafdrvyk4z9yw-python3.14-docling-jobkit-3.9.1-dist \
  /nix/store/1dv94zkh1ly6893xwg0a822vrbipl29h-python3.13-peacasso-0.0.19a0 \
  /nix/store/dj15464x57v4gmdz97dp5zg0calyj23i-python3.14-rembg-2.0.86-dist \
  /nix/store/fxr0q62f8nv736jrn97jm49g591zizx7-python3.14-libretranslate-1.9.6 \
  /nix/store/p5hk9b82arljvzjsg7vm992zynxf1dz8-python3.14-argos-translate-files-1.4.4 \
  /nix/store/qisx2a251sl24b8lk903v8zwbsb9g9kq-python3.13-peft-0.18.1-dist \
  /nix/store/1hhynbx2j31zy9955apn1m6bs51mlg9j-python3.14-libretranslate-1.9.6-dist \
  /nix/store/1v1kj8fiwlk7ic00ay6gwq9g3f3wcz9d-python3.13-lm-eval-0.4.13-dist \
  /nix/store/nd4bpyk1bbmzgc0smxqg8vjm74irs2w7-python3.14-diffusers-0.43.0 \
  /nix/store/nw2lx7d61gkf48bk4353aii9sq9h0fjl-python3.13-stanza-1.15.1 \
  /nix/store/fmbl1c8ssd8458bh1ca7fslmq6gihfsl-ramalama-0.26.0-dist \
  /nix/store/ay5mx1r9lpmb8ks01k18a3612i6751a8-python3.14-heretic-llm-2.1.0-dist \
  /nix/store/21jqvlrf5184rm8ip8yhpqqnzf97g716-python3.14-mlx-lm-0.32.2-dist \
  /nix/store/82r52pxc5y7p5pkgj63kjsmdaffjklx8-ramalama-0.26.0 \
  /nix/store/fk88gfw2wb8cjb3bbb2sibhghwwfckjy-python3.13-cltk-2.0.4 \
  /nix/store/xlv34a6bjmf21fzpgplgzj40jyndl51f-python3.14-stanza-1.15.1 \
  /nix/store/7m2zrf4s3srvdx13f0j4plrkscf3ycpf-python3.13-lm-eval-0.4.13 \
  /nix/store/4n6gxrvppnybzpzc5a4bj55djwclpiji-python3.14-peft-0.18.1 \
  /nix/store/cj1v9m5g94jzipqkq2aq8shp8dgxgc8s-python3.14-libretranslate-1.9.6-dist \
  /nix/store/sqhvc3kz73bzwkqp35597lf5bj6i699p-python3.13-mlx-lm-0.32.2 \
  /nix/store/4c9a9d9h10n4p9xq0jwajmrix6729a4s-python3.14-peacasso-0.0.19a0-dist \
  /nix/store/xc2a3mvvp3z9p0fd0vig06xc34np7yr9-python3.13-argos-translate-files-1.4.4 \
  /nix/store/qw7rv054rmn40gjy7gxa8yjn4mfigdxx-python3.13-peacasso-0.0.19a0-dist \
  /nix/store/mmzrbbf5dqxmlhs6avp96arvmggzwwmz-python3.14-argos-translate-files-1.4.4-dist \
  /nix/store/xj69pxmcbfhnrnlg1mlkc73hb005hn5k-python3.13-mlx-lm-0.32.2-dist \
  /nix/store/agkl6z5qzjl9hnwqxn07v255bld3fc8i-python3.13-docling-jobkit-3.9.1-dist \
  /nix/store/rmvnrnbirs439lk3wbn0pdscrvp11lqx-python3.14-argostranslate-1.11.0 \
  /nix/store/vm85rjrzjgbzm4s7085897m8fpknyp17-python3.13-argostranslate-1.11.0-dist \
  /nix/store/bdqjni2a4z9rrng0gb55k8p9xphwn6dx-python3.14-peft-0.18.1-dist \
  /nix/store/6y8vbckidpfslhx0whcnvzwwbm1vzj6f-python3.14-mlx-lm-0.32.2 \
  /nix/store/1q08aazyjgsjmrbxs9gw5d4ajjbxdchf-python3.13-docling-jobkit-3.9.1 \
  /nix/store/cgfmzyb66l8p1ljqhys2b6xmidw95x3i-python3.13-diffusers-0.43.0 \
  /nix/store/czggsgfcq41xk8ynfvsaq83gbak8hvii-python3.14-docling-jobkit-3.9.1 \
  /nix/store/p4ckn9bpyz26py6k2rgjrii0z3193fw0-python3.13-argostranslate-1.11.0 \
  /nix/store/0717b5682q0ydi5xj6iai1pnfgp9rakv-python3.14-lm-eval-0.4.13
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- obliteratus
- rembg

  :white_check_mark: 35 packages built:

- heretic
- libretranslate
- docling-serve
- python313Packages.argostranslate
- python313Packages.diffusers
- python313Packages.argos-translate-files
- python313Packages.cltk
- python313Packages.heretic-llm
- python313Packages.libretranslate
- python313Packages.lm-eval
- python313Packages.mlx-lm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.docling-jobkit
- python314Packages.argos-translate-files
- python313Packages.docling-serve
- python314Packages.diffusers
- python314Packages.docling-jobkit
- python314Packages.cltk
- python314Packages.heretic-llm
- python314Packages.argostranslate
- python314Packages.docling-serve
- python314Packages.lm-eval
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.mlx-lm
- python314Packages.libretranslate
- python314Packages.unsloth-zoo
- python314Packages.unsloth

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- docling-serve
- python314Packages.docling-jobkit
- python313Packages.docling-jobkit
- python314Packages.docling-serve
- python313Packages.docling-serve
- rembg

  :white_check_mark: 26 packages built:

- heretic
- libretranslate
- python313Packages.argostranslate
- python313Packages.diffusers
- python313Packages.cltk
- python313Packages.argos-translate-files
- python313Packages.heretic-llm
- python313Packages.libretranslate
- python313Packages.lm-eval
- python313Packages.mlx-lm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.stanza
- python313Packages.translatehtml
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.diffusers
- python314Packages.libretranslate
- python314Packages.lm-eval
- python314Packages.mlx-lm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.heretic-llm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 30 packages built:

- heretic
- libretranslate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.diffusers
- python313Packages.docling-jobkit
- python313Packages.heretic-llm
- python313Packages.libretranslate
- python313Packages.lm-eval
- python313Packages.mlx-lm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.stanza
- python313Packages.translatehtml
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.diffusers
- python314Packages.docling-jobkit
- python314Packages.heretic-llm
- python314Packages.libretranslate
- python314Packages.lm-eval
- python314Packages.mlx-lm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.stanza
- python314Packages.translatehtml
- ramalama
- rembg
