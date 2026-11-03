From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oracledb: 26.0.1 -> 26.1.0
Date: Tue, 03 Nov 2026 07:42:17 +0000
Message-ID: <582028.c6598148100@nixpkgs.nixlore.dev>
In-Reply-To: <582028@nixpkgs.nixlore.dev>
References: <582028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582028#issuecomment-6598148100
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582028`
Commit: [`0168906d7d11688b795a692002e0dff507cd4471`](https://github.com/NixOS/nixpkgs/commit/0168906d7d11688b795a692002e0dff507cd4471) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0168906d7d11688b795a692002e0dff507cd4471..pull/582028/head))
Merge: [`17b816451e9f84a4990079ad47377a59f3502b9d`](https://github.com/NixOS/nixpkgs/commit/17b816451e9f84a4990079ad47377a59f3502b9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41592952047/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nk0ia36ixqb13krrsqb799rmibcdlpj0-glitchtip-6.2.6 \
  /nix/store/9njs9q299ffsshl5pn8m27dcs48lrrsh-python3.13-oracledb-26.1.0 \
  /nix/store/mfwki0w7hqkbmr8blp2nsrq9wnmsf5mn-python3.13-django-organizations-2.6.0-dist \
  /nix/store/j4yvg19rh7fnxn9i9piakx3qwmx4ainn-python3.14-oracledb-26.1.0 \
  /nix/store/8yb2rxvblpma7algyabqiybyj2ccg3a3-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/gyiwb4vgvicww4sjnq17i85bx1rkbjqg-python3.14-oracledb-26.1.0-dist \
  /nix/store/5fvrq5bfvs7vmfq4slynzfwyyfh3crzi-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/7rk7kq8hzzfxmlx5nrcs8w741mksk99s-python3.13-pyngo-2.5.0 \
  /nix/store/nvc8ffy3a5f8sj76w9m994f0wfxjyl45-python3.14-django-organizations-2.6.0 \
  /nix/store/k63drd4mhlny38dqs56zwlyip4fncjj9-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/l4bv4m3fmyrkqdgi969cg92226b5aa5s-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/wqksmqgrq3fc1rrxi91xbf2dfm8w8c2r-python3.14-django-stubs-5.2.9-dist \
  /nix/store/3zkway1d0wr6dr5g4wvglna0q3j5x8sd-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/z1vai4dzv4l8lxrqrp4qhvzw178ixvsp-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/7mcnxngp40n8v4iy9vq1vf56i9akfa30-python3.14-pyngo-2.5.0-dist \
  /nix/store/1j4x7kckhn01k1z51sipr9ap5cb9rvz8-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/b0vz53giq9a619lm2kcp9qs456z0iyy9-python3.13-django-organizations-2.6.0 \
  /nix/store/zr0hs4rplmj6qcpwlhfdwpm4filvlhha-python3.14-django-autoslug-1.9.9 \
  /nix/store/qlm0gcyfz7yh9gcy0bs3dsmykpg9x0ym-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/258lnkhv8jpwh0plzkdgawqy35njlfqj-python3.13-pyngo-2.5.0-dist \
  /nix/store/z71vii0g90w0z4vkp6bvifl53jj9zvww-python3.13-django-stubs-5.2.9-dist \
  /nix/store/c9zryyqhvaz6jahmqh9524nviz18k3yj-python3.13-django-stubs-5.2.9 \
  /nix/store/rsmnqfjd00iv2clna5j2qxrnfvprvw8g-python3.14-django-stubs-5.2.9 \
  /nix/store/4avbrnaacwrqyx2z03cbzn2s7k7iwlvq-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/4fx273wbvl0cvdn3spkwv1ba3b3bl63z-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/ymz1jjlhwkrysbfi3j3ah2aq4jacwhvy-sqlit-tui-1.6.5-dist \
  /nix/store/ai6h4n8xa559icp0vvm99r01ichs6ais-python3.14-pyngo-2.5.0 \
  /nix/store/lir55185kxw7wbd5h4qs8jlb628m27im-python3.13-oracledb-26.1.0-dist \
  /nix/store/042z6n01fl6z6kkqi69dqjk7xxsacnll-python3.14-django-organizations-2.6.0-dist \
  /nix/store/dx8nf0pr8a0myjw8c4p14njp29ymd6gf-python3.13-django-autoslug-1.9.9 \
  /nix/store/izbipxlaysvb54w57ns8m4bdzragl07j-sqlit-tui-1.6.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lj9pxghflnb8ya1m8hy9c9lf13qgafs3-python3.14-pyngo-2.5.0 \
  /nix/store/0vz104bz7kqpxyw78a9f5kxvhz31by82-glitchtip-6.2.6 \
  /nix/store/4sv869mlm5m028xb56wb6l1srwimni2x-python3.13-django-stubs-5.2.9 \
  /nix/store/pg87bvwvg7b9hkv8473gp1xmq9sz6qfr-sqlit-tui-1.6.5 \
  /nix/store/iag91srsf5g5fydrnlcxml6bzr3myrys-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/lbkbfw67frvd4m2pm35hcmpfh2f2f0nl-python3.13-pyngo-2.5.0-dist \
  /nix/store/bdk3d68vbc62f6is0jrr9ms2yzp46f7y-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/byb9s3zc5m4fwj4gn696cspcfzvhcyyn-sqlit-tui-1.6.5-dist \
  /nix/store/lcl90xxijwbji5k7f5f40x9qf0fxwrmv-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/3jc4q7mid5igfxr5j2qj1n9f6j7p7gxb-python3.14-django-stubs-5.2.9 \
  /nix/store/i8fibsdp3xm6r3zqyd8b2drh0g1xz6z8-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/rmdjaxaf50dlydn9b3d6vfvj2kmr6w44-python3.13-oracledb-26.1.0-dist \
  /nix/store/qcaqzn6psraslbnqvvv627jjki0fm6v9-python3.13-django-organizations-2.6.0 \
  /nix/store/wgs350skv7hx6qy2639rd44gyb7qh0nj-python3.13-django-stubs-5.2.9-dist \
  /nix/store/411128imjqgn85bkjjbfjb77iwy5yzk1-python3.14-pyngo-2.5.0-dist \
  /nix/store/g1sf53zzclwm9v6sl0b6dknx880adfbh-python3.14-django-autoslug-1.9.9 \
  /nix/store/fn342v6c643djas1cvn063mxm9a65wdh-python3.14-django-stubs-5.2.9-dist \
  /nix/store/5nab0cknls576klsvwpq4jxp8c68l48b-python3.13-pyngo-2.5.0 \
  /nix/store/dbaq9dzsrp2c6b50sjvs5mjkqnsaqwi9-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/l41zdg5qvri5v826mrd2h59d275jpmq9-python3.14-django-organizations-2.6.0 \
  /nix/store/ms5ailci7lxa0sik7w43rxbf0g1ffzl1-python3.14-oracledb-26.1.0 \
  /nix/store/z4l6y72lnaq85nddg5xl553ww790ravj-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/h7x2iqllsxjmicn0fyipy58yyqig82sl-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/w0x4wvjdg6hm0a6g6wh1bb7lkrhj8n55-python3.13-django-autoslug-1.9.9 \
  /nix/store/65w69fz0k03sbbi8211pk2r3jc1xrq8m-python3.14-oracledb-26.1.0-dist \
  /nix/store/9lxpl6ypkyzb06n8vkk2ip62v3xhjqff-python3.13-django-organizations-2.6.0-dist \
  /nix/store/jav91m46bff00qsw16a9f1g2b8dhabjy-python3.14-django-organizations-2.6.0-dist \
  /nix/store/4vm5rs3xlf70bz5n6fdiyqx4a7kr37y7-python3.13-oracledb-26.1.0 \
  /nix/store/hd3q4zffxm3gfzivsc89j7jlj7rdn5qz-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/5vb64kv9qglvyc2wj7k9hwffxn2icd90-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/8hz7mnmaz7lbm58f8361l789jxcp0b6r-python3.14-django-autoslug-1.9.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rz9785g3f7vh1716iyy3b4fi08g96sh5-python3.13-django-modeltranslation-0.20.6 \
  /nix/store/wm31qjbsnh4i0xsyaqyszvmvn6ays5dz-python3.13-django-stubs-5.2.9 \
  /nix/store/c2g6kc45va9s2z98mf3aif1ivmi0fvd7-python3.14-pyngo-2.5.0-dist \
  /nix/store/0nlr8670crbs1686vi1ps9i4rchyxn6b-python3.14-django-modeltranslation-0.20.6 \
  /nix/store/bihkl5absn7j2q20cg48snvfq8anfr4j-python3.13-django-autoslug-1.9.9 \
  /nix/store/wqn5g3jjcj2ia44jbxy7l4s0m050hax1-python3.14-django-modeltranslation-0.20.6-dist \
  /nix/store/mgsyb2lvq8wk8k16589wqhf017g3bj5i-python3.13-django-modeltranslation-0.20.6-dist \
  /nix/store/2lnam9mg66nxdjk4k4wk43ahqlqcf2zy-python3.14-django-organizations-2.6.0-dist \
  /nix/store/ycbqb9jq4hjg0y5b6ihij24xys2ab6vz-python3.14-djangorestframework-stubs-3.16.8 \
  /nix/store/nvdbdmf9am40a3wxgpajx2vfchw7c57d-python3.14-django-organizations-2.6.0 \
  /nix/store/8da4zxz31pxxa4lk6yrbk7svm7pf20fh-python3.13-pyngo-2.5.0 \
  /nix/store/p3asi1lgy8afp6g2fzpcad8rh9hz3a0d-python3.14-oracledb-26.1.0 \
  /nix/store/zh7g5vvw5nnb3xkisxbdincjqn9qk9fp-python3.13-djangorestframework-stubs-3.16.8-dist \
  /nix/store/gsn3bab22sn4rbazwlfmrxdz87nm56vc-python3.13-django-autoslug-1.9.9-dist \
  /nix/store/2rr7rrjrzi23wkfxlaz2lnkjxm530yy9-python3.14-django-autoslug-1.9.9 \
  /nix/store/y9pvlfwmzk1a2x64z9d9m06f1k2cyy59-python3.14-django-stubs-5.2.9-dist \
  /nix/store/ca4vd62j45dgvj425z5ihp5cfkdhf340-python3.13-django-organizations-2.6.0 \
  /nix/store/ivys9l2wr3y6fgjy6bfp578snf04mwlb-python3.14-oracledb-26.1.0-dist \
  /nix/store/dr3hjkgvyz4chrshjizyv00sxdd5s4b4-python3.13-oracledb-26.1.0-dist \
  /nix/store/rc0zgrkyyf6npq4aqia0262aphwh13yd-python3.13-pyngo-2.5.0-dist \
  /nix/store/l4b0301c4n6d27j7jbd2rh96wmmz07rr-python3.14-django-autoslug-1.9.9-dist \
  /nix/store/m66v2a7736zxy8rwzz811gj8z2l2a200-python3.14-django-stubs-5.2.9 \
  /nix/store/cwm2gx6wnc1np4m8vi16qv7wx9pg78qa-python3.13-oracledb-26.1.0 \
  /nix/store/awzsq75f6y5zmxx1dkac3h04sl1h42dp-python3.14-djangorestframework-stubs-3.16.8-dist \
  /nix/store/zgvqswrvn8mj8lix9zz1dmcb99mk0gwk-python3.14-pyngo-2.5.0 \
  /nix/store/5rnk9193dwprry42jblkyvaqklf3jmlf-python3.13-django-organizations-2.6.0-dist \
  /nix/store/xbcfgkv5bqdara18457lcqh76a08pcks-python3.13-djangorestframework-stubs-3.16.8 \
  /nix/store/0725jzbfm967m5ccf445fw5s3dvy94f6-python3.13-django-stubs-5.2.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.django-modeltranslation
- python313Packages.django-autoslug
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.oracledb
- python313Packages.pyngo
- python314Packages.django-autoslug
- python314Packages.django-modeltranslation
- python314Packages.django-organizations
- python314Packages.django-stubs
- python313Packages.django-organizations
- python314Packages.oracledb
- python314Packages.djangorestframework-stubs
- python314Packages.pyngo
- sqlit-tui
- glitchtip

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.django-modeltranslation
- python313Packages.django-autoslug
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.oracledb
- python313Packages.pyngo
- python313Packages.django-organizations
- python314Packages.django-autoslug
- python314Packages.django-organizations
- python314Packages.django-stubs
- python314Packages.djangorestframework-stubs
- python314Packages.oracledb
- python314Packages.django-modeltranslation
- python314Packages.pyngo
- sqlit-tui
- glitchtip

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sqlit-tui

  :white_check_mark: 14 packages built:

- python313Packages.django-autoslug
- python313Packages.django-modeltranslation
- python313Packages.django-organizations
- python313Packages.django-stubs
- python313Packages.djangorestframework-stubs
- python313Packages.oracledb
- python313Packages.pyngo
- python314Packages.django-autoslug
- python314Packages.django-modeltranslation
- python314Packages.django-organizations
- python314Packages.django-stubs
- python314Packages.djangorestframework-stubs
- python314Packages.oracledb
- python314Packages.pyngo
