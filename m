From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.mypy-boto3-*: updates
Date: Sat, 08 Aug 2026 07:26:43 +0000
Message-ID: <550411.c5225121873@nixpkgs.nixlore.dev>
In-Reply-To: <550411@nixpkgs.nixlore.dev>
References: <550411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550411#issuecomment-5225121873
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550411`
Commit: [`74105ebdbc1856e9efbd7f2209c26459ef69e21d`](https://github.com/NixOS/nixpkgs/commit/74105ebdbc1856e9efbd7f2209c26459ef69e21d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74105ebdbc1856e9efbd7f2209c26459ef69e21d..pull/550411/head))
Merge: [`9d03f99914a9887c096cd67fac3158ba23fcbbd3`](https://github.com/NixOS/nixpkgs/commit/9d03f99914a9887c096cd67fac3158ba23fcbbd3)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31245916003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zx8p40kimy6j2bg51i6rh2hqjvfdgksx-python3.14-mypy-boto3-amplify-1.43.67 \
  /nix/store/2lq605nm8g60rbvlf43kap1ik9hgg49d-python3.14-mypy-boto3-healthlake-1.43.67 \
  /nix/store/avfrz4pv24pgr8i0lmm21x99pzcab08l-python3.14-mypy-boto3-mediatailor-1.43.67 \
  /nix/store/q1kb5w7fyjgwjzskjs9zlbif771brsw7-python3.14-mypy-boto3-healthlake-1.43.67-dist \
  /nix/store/gbqbsi69y2mqfg6nasy2m6z16qrxzkpg-python3.14-mypy-boto3-mediatailor-1.43.67-dist \
  /nix/store/z4qjjxd8pziyq44kkgapa4m1cm827vrx-python3.14-mypy-boto3-connect-1.43.67 \
  /nix/store/bfv2zly5nh3srxmng76yb0901xlla37y-python3.13-mypy-boto3-mediapackagev2-1.43.67 \
  /nix/store/ci7kkvybxjiifina8a2hmdq265rf81g9-python3.14-boto3-stubs-1.43.67 \
  /nix/store/j9gajc1b0bmr3kcc1sblik56705k94zj-python3.13-mypy-boto3-connect-1.43.67 \
  /nix/store/mk145rl369fh48lsl8ih8vd11l24h4la-python3.14-mypy-boto3-ec2-1.43.67-dist \
  /nix/store/xwxfp0jgafyfpc4cy75dywxfk640r9p5-python3.14-boto3-stubs-1.43.67-dist \
  /nix/store/fp8slgr1734xp0y9dy7pxwi6zlh1r8q0-python3.13-mypy-boto3-healthlake-1.43.67-dist \
  /nix/store/qlf0rklsmmnwmlfdxlwsb6c3nd98dk8y-python3.14-mypy-boto3-mediapackagev2-1.43.67 \
  /nix/store/z0cvil2pdn87qv01ry7gc3f7rvwdwn0v-python3.14-mypy-boto3-ec2-1.43.67 \
  /nix/store/x59ndiays8p6xib3rffqkhx5mrwiwsm8-python3.14-mypy-boto3-mediapackagev2-1.43.67-dist \
  /nix/store/5j0p6a81za8xbzl1a6dlgqdkrkq68f04-python3.14-mypy-boto3-sagemaker-1.43.67-dist \
  /nix/store/897mnjfw5n6b07pkfhq6k7nrnlmsx1ri-python3.13-boto3-stubs-1.43.67-dist \
  /nix/store/ibfwxfaj5w0n2n22i2l70i1mw9ym2z7g-python3.13-mypy-boto3-healthlake-1.43.67 \
  /nix/store/zlrqllrsxpzg2cghjfx276iyqgcsw646-python3.13-mypy-boto3-connect-1.43.67-dist \
  /nix/store/i41jrfkbrc37dwghryzhdqcs3j1vpkv1-python3.14-mypy-boto3-amplify-1.43.67-dist \
  /nix/store/6qfmqmm5ldr4mhv73iirwsg22kfg28rc-python3.13-mypy-boto3-sagemaker-1.43.67 \
  /nix/store/ndj2knfxfrd8k534kvbyl4x53z58cy4r-python3.13-boto3-stubs-1.43.67 \
  /nix/store/sg2miq0a4ymxj78lawgnlypc38fsblhm-python3.13-mypy-boto3-mediapackagev2-1.43.67-dist \
  /nix/store/pywrg0kbacajx41h0w6zp7nzvr771iag-python3.14-mypy-boto3-connect-1.43.67-dist \
  /nix/store/3fs42h50wlzdd6jq722biwk9gcfwmw4w-python3.13-mypy-boto3-amplify-1.43.67-dist \
  /nix/store/288ps63id0xqwawh0vlpd8brmj5cbqnd-python3.14-mypy-boto3-sagemaker-1.43.67 \
  /nix/store/220iv5mg7iqhgvc4y8bb03dcvxki3y9g-python3.13-mypy-boto3-amplify-1.43.67 \
  /nix/store/xw4i0yfnycjf1j3ng5hzmc9lvjzrdk6r-python3.13-mypy-boto3-mediatailor-1.43.67 \
  /nix/store/grj3iya91244wiir7nqh25nf1ailpn2r-python3.13-mypy-boto3-ec2-1.43.67-dist \
  /nix/store/p3rlyplz0q0v5gzzpsshgf1vx43xjzjk-python3.13-mypy-boto3-ec2-1.43.67 \
  /nix/store/25a6d6m49m353r8vk5sq5vz5mhd115gf-python3.13-mypy-boto3-sagemaker-1.43.67-dist \
  /nix/store/ljsjgja4swj625nyr95lijz9bapp79nz-python3.13-mypy-boto3-mediatailor-1.43.67-dist \
  /nix/store/k6h5js64n0m8v43lqsxnrxp65ilfisqp-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/prsn458a2fjpnv7jpcg9vfnch01vvws4-python3.14-mypy-boto3-mediapackagev2-1.43.67-dist \
  /nix/store/dklmc186pkj24kvfc81ij20qxk97cpz3-python3.13-boto3-stubs-1.43.67-dist \
  /nix/store/yphci9vrv02gayjz6bcm6az9qkdxi7cx-python3.14-boto3-stubs-1.43.67-dist \
  /nix/store/srr72ikzlcynqdd0b9jrcjp8hj1x1j7d-python3.13-mypy-boto3-mediatailor-1.43.67-dist \
  /nix/store/c1c38c7xzh3qq901wz3myzmh77hx9rq7-python3.13-mypy-boto3-sagemaker-1.43.67 \
  /nix/store/a0v80biy11y5vgdldrrwgdgb5mg05yhv-config-nix-unit \
  /nix/store/35j2696zwxv6l6zg51i2miaccjk5v7l6-python3.13-mypy-boto3-mediapackagev2-1.43.67-dist \
  /nix/store/sazalvgv1xhzfs4sfkmps8njia3pna7s-python3.13-mypy-boto3-healthlake-1.43.67 \
  /nix/store/g3r833m7kgdn5nzd41815cp355pyxlyw-python3.13-mypy-boto3-ec2-1.43.67 \
  /nix/store/8m8zr5ki1plqy5cs8x7a1350hsv4y75a-python3.13-mypy-boto3-ec2-1.43.67-dist \
  /nix/store/7wbx9wj5m1k3sk6z4ink5wcw4gggi9zi-python3.14-mypy-boto3-connect-1.43.67-dist \
  /nix/store/74xmg066g4rd18az37g1mgn3b44xcrz9-python3.14-mypy-boto3-sagemaker-1.43.67 \
  /nix/store/qi5ffhp7h97znddrs2mphjk5xcjmgxz9-python3.13-mypy-boto3-amplify-1.43.67-dist \
  /nix/store/mb4djzisv0sziaq6150v2c514ciczsiz-python3.14-mypy-boto3-healthlake-1.43.67-dist \
  /nix/store/bkcwminc5szn1j9q1gz56mhfhzws8sqr-python3.13-mypy-boto3-amplify-1.43.67 \
  /nix/store/rdc7igjci5nrkp3j861smlym40jgv33m-python3.14-mypy-boto3-amplify-1.43.67-dist \
  /nix/store/94zzm3hlg6l1lrdmmsjha61b8v51vyzf-python3.13-mypy-boto3-mediapackagev2-1.43.67 \
  /nix/store/c60wdbmxrri785aj5srdlkcn59i4ik3f-python3.14-mypy-boto3-connect-1.43.67 \
  /nix/store/qrjydpzhqbbkgwk61ja1jc5r2y8q9b0s-python3.13-mypy-boto3-sagemaker-1.43.67-dist \
  /nix/store/d2xv2qy1s3dxyp7pihk1g3p8ilk4rw8p-python3.14-mypy-boto3-amplify-1.43.67 \
  /nix/store/56ycym07bvjqb6pqqczqrhd79n4vii4n-python3.14-mypy-boto3-ec2-1.43.67-dist \
  /nix/store/indfjg4h0zk8hxign349kx46rckfagj0-python3.13-mypy-boto3-mediatailor-1.43.67 \
  /nix/store/m2yq5l05xp228fld466bq53v112m3fxd-python3.14-mypy-boto3-healthlake-1.43.67 \
  /nix/store/mmidjl4lh3j9cv2czia3a77bzkg8clmx-python3.14-mypy-boto3-ec2-1.43.67 \
  /nix/store/jbq6492cg2vdnpvzh6cdlz1wqswdp427-python3.13-mypy-boto3-healthlake-1.43.67-dist \
  /nix/store/4lr0vcz5rrmk36047kq61jdn8s4mz9lp-python3.14-mypy-boto3-mediapackagev2-1.43.67 \
  /nix/store/xlswkhplaw7ic78mb4asyagfdmqi9wan-python3.13-boto3-stubs-1.43.67 \
  /nix/store/fsv1h1hdaapp2988f0irq5xpqs0x8g74-python3.14-mypy-boto3-mediatailor-1.43.67 \
  /nix/store/gvmr05zslbws7qib3s7wb5lism2f4gj9-python3.14-mypy-boto3-mediatailor-1.43.67-dist \
  /nix/store/gr6pi6j3bjh33iaij22pagkjjir47fqa-python3.13-mypy-boto3-connect-1.43.67-dist \
  /nix/store/pf8gyqlrpg72b3x6q22bxw1fd9ay5phh-python3.13-mypy-boto3-connect-1.43.67 \
  /nix/store/9si33m62wmvniycvr2dvjv73d02c06f0-python3.14-boto3-stubs-1.43.67 \
  /nix/store/k807ys38xabx4dq7q0ndgpfw0mxnm9y9-python3.14-mypy-boto3-sagemaker-1.43.67-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j25zrg3pczn0spl9j2l03zmai3mn0mz4-python3.14-mypy-boto3-ec2-1.43.67-dist \
  /nix/store/frff18rkl9ynqw1d4w69vjz5axs51ghd-python3.13-mypy-boto3-mediatailor-1.43.67-dist \
  /nix/store/dw2934hp1x2ka81vad5zfapp5fa01rxb-python3.13-mypy-boto3-sagemaker-1.43.67 \
  /nix/store/gd1zs4jfjpb7zlmns6393630ar2cdazd-python3.14-mypy-boto3-mediapackagev2-1.43.67 \
  /nix/store/cc7ylbi7zjw05xd998i9m83lqa1nc962-python3.14-mypy-boto3-mediatailor-1.43.67 \
  /nix/store/prk7a1c6snp0xksrc13gqacay2naigfg-python3.14-boto3-stubs-1.43.67-dist \
  /nix/store/9qyigz9y3wg688zhj9c7dwf1r4mgvah3-python3.14-mypy-boto3-amplify-1.43.67-dist \
  /nix/store/rv0ql2bbdm4ghiivvasngkj9s7alybb1-python3.13-boto3-stubs-1.43.67-dist \
  /nix/store/6h48vl5rdrxfxwy7y3adcrqy6ajs2r7a-python3.13-mypy-boto3-healthlake-1.43.67-dist \
  /nix/store/adp4k5ccfjkq3yzaww9c8pnshx5gyyrb-python3.14-mypy-boto3-mediatailor-1.43.67-dist \
  /nix/store/r9zlmldk3qdg9cmrbvi3svyig6n2qwj5-python3.14-mypy-boto3-sagemaker-1.43.67-dist \
  /nix/store/fkkrxcjai5x68zy4gn3v44w4v88vvc50-python3.14-mypy-boto3-ec2-1.43.67 \
  /nix/store/60rnvaxnad9sllcwy7nf461h7pnlw5ls-python3.14-mypy-boto3-mediapackagev2-1.43.67-dist \
  /nix/store/3ijbqiknwm1h27i27q11c9sx3bpzdq9a-python3.13-mypy-boto3-amplify-1.43.67-dist \
  /nix/store/yzrq6jwn69zlmbf0mhddwbgvpfyw9ddr-python3.13-mypy-boto3-ec2-1.43.67 \
  /nix/store/1khn6yrl7qlgxrkvyydfhmxcnd62fi37-config-nix-unit \
  /nix/store/f2jv7fzy8fy5x3hih0qckj6jxzqq9kdr-python3.13-mypy-boto3-connect-1.43.67-dist \
  /nix/store/9mpjaghvd0bwih7qpbn499bj3i6d7qvb-python3.13-boto3-stubs-1.43.67 \
  /nix/store/wbzn19ks2vfhgby2x29brrjfphhfh4wg-python3.14-mypy-boto3-healthlake-1.43.67 \
  /nix/store/7zgdnqr5cqxr3nf70zfra5iyz40zcvzm-python3.14-mypy-boto3-healthlake-1.43.67-dist \
  /nix/store/y3gcpr7vqii8dwq9q1mf8p8yd0l2dfzq-python3.13-mypy-boto3-ec2-1.43.67-dist \
  /nix/store/ijq08pvg9ig63wk1575yhbqwr0bra96i-aws-sam-cli-1.163.0-dist \
  /nix/store/znx5209fcz58jmcpwcmw5mfzmndwzqlv-python3.13-mypy-boto3-mediapackagev2-1.43.67 \
  /nix/store/45lpn4waw13jlbwygjw719ikng33c4g5-python3.13-mypy-boto3-mediapackagev2-1.43.67-dist \
  /nix/store/r9i6760ch2h6a7janjz9cm9ckw3rf6wj-python3.14-mypy-boto3-amplify-1.43.67 \
  /nix/store/69cwrcb62my8hfdjgv4sc61wv04prn88-python3.14-mypy-boto3-connect-1.43.67-dist \
  /nix/store/4d40mvd0mv8cy9fpr11qb0x8ivwl1312-python3.14-mypy-boto3-sagemaker-1.43.67 \
  /nix/store/7l0ky8bdxi2smsj9nf5rca6rlfdkhqwf-python3.13-mypy-boto3-connect-1.43.67 \
  /nix/store/lny6piizg7h10129lizzqqdsdsbv4w2z-python3.13-mypy-boto3-sagemaker-1.43.67-dist \
  /nix/store/dfykbrlj6n0514fsp0hczlc4narafmzz-aws-sam-cli-1.163.0 \
  /nix/store/1vi8pjjdbz1qw7dc22sxmck0h7kkiz8v-python3.13-mypy-boto3-healthlake-1.43.67 \
  /nix/store/1566dw33zjylvhfarwpx3wsk1c7hbq2l-python3.13-mypy-boto3-mediatailor-1.43.67 \
  /nix/store/y471nby8fz2l6dzl2iq4irpzazp4829h-python3.14-boto3-stubs-1.43.67 \
  /nix/store/skv0p5sm31rs1awpdmczsv880vg7s28b-python3.13-mypy-boto3-amplify-1.43.67 \
  /nix/store/6rja5xd1bam94cajfhc2l2g2k7l4crzn-python3.14-mypy-boto3-connect-1.43.67
```
---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- aws-sam-cli
:white_check_mark: 17 packages built:

- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-amplify
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-healthlake
- python313Packages.mypy-boto3-mediapackagev2
- python313Packages.mypy-boto3-mediatailor
- python313Packages.mypy-boto3-sagemaker
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-amplify
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-ec2
- python314Packages.mypy-boto3-healthlake
- python314Packages.mypy-boto3-mediapackagev2
- python314Packages.mypy-boto3-mediatailor
- python314Packages.mypy-boto3-sagemaker
- tests.config-nix-unit

---
### `aarch64-linux`
:x: 1 package failed to build:

- aws-sam-cli
:white_check_mark: 17 packages built:

- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-amplify
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-healthlake
- python313Packages.mypy-boto3-mediapackagev2
- python313Packages.mypy-boto3-mediatailor
- python313Packages.mypy-boto3-sagemaker
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-amplify
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-ec2
- python314Packages.mypy-boto3-healthlake
- python314Packages.mypy-boto3-mediapackagev2
- python314Packages.mypy-boto3-mediatailor
- python314Packages.mypy-boto3-sagemaker
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 18 packages built:

- aws-sam-cli
- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-amplify
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-ec2
- python313Packages.mypy-boto3-healthlake
- python313Packages.mypy-boto3-mediapackagev2
- python313Packages.mypy-boto3-mediatailor
- python313Packages.mypy-boto3-sagemaker
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-amplify
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-ec2
- python314Packages.mypy-boto3-healthlake
- python314Packages.mypy-boto3-mediapackagev2
- python314Packages.mypy-boto3-mediatailor
- python314Packages.mypy-boto3-sagemaker
- tests.config-nix-unit
