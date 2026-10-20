From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.21.4 -> 2.21.5
Date: Tue, 20 Oct 2026 11:51:41 +0000
Message-ID: <573713.c6290207204@nixpkgs.nixlore.dev>
In-Reply-To: <573713@nixpkgs.nixlore.dev>
References: <573713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573713#issuecomment-6290207204
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573713`
Commit: [`09e1ab21f27b6c3b4d4d31dfa3e585e340808772`](https://github.com/NixOS/nixpkgs/commit/09e1ab21f27b6c3b4d4d31dfa3e585e340808772) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09e1ab21f27b6c3b4d4d31dfa3e585e340808772..pull/573713/head))
Merge: [`e819b257382762951255120a8778b9a24ef6dd45`](https://github.com/NixOS/nixpkgs/commit/e819b257382762951255120a8778b9a24ef6dd45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39415214986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/clshndli8z6yjmn8m1gcgan5saxnhgjk-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/aldx3j1hnlxy271vanx4zyxd7qcix696-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/hszf3km8d2fyqsd6nymjjjnrrw7p6gx1-python3.13-ansible-compat-26.10.0 \
  /nix/store/6kdwv3mmpy3h98cy6y2zc8j6d123p1c2-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/dx4bzjn7g1g59zp24v869q11ic1ix3xq-python3.14-dynaconf-3.2.13 \
  /nix/store/r3y8qbl3211wqavijdr400nxzzcd338k-python3.13-pyinfra-3.9.2 \
  /nix/store/2d94v393k1yblm257yxbb5jj5jfc6azn-python3.14-molecule-26.8.0-dist \
  /nix/store/l3bscd615i1q8n0ihzdpg3if4j8gcj55-python3.14-pyinfra-3.9.2-dist \
  /nix/store/64jfjdxzw2r4749s0qm1vrdjjzsabywz-tft-cli-0.0.38 \
  /nix/store/7zw2xx1gjvamvpgcxw30pp0gpmr890km-python3.14-ansible-core-2.21.5-dist \
  /nix/store/s4vhg5fvkym40g4cp2aw02l8dgfsj4h6-python3.14-ansible-core-2.21.5-dist \
  /nix/store/xmid2cg9lxyjj6gg74f0gv1ahw2plqwf-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/kf365s6al5a7y7yalgh7m4wsy52260jz-python3.13-pytest-ansible-26.6.0 \
  /nix/store/pfvgbhg1fsgzjpdykhj3rfsdwqnb28j9-python3.14-pyinfra-3.9.2-dist \
  /nix/store/lwb7yhnb268s7lxl482s2ks3bnikyaz7-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/fz6jwzc8wyysc0rcnkcxwc2w8mn8dbiq-python3.13-molecule-26.8.0-dist \
  /nix/store/isfmbw1ik1qdxab1ykjfpw5ih3f32gif-python3.14-ansible-runner-2.4.3 \
  /nix/store/059wsvhmfnsc045vrmvpvdpdn7xmbjyi-scap-security-guide-0.1.82 \
  /nix/store/2kwp2r0qdc7zw4w3fsqlkpvxj7mq3ql7-python3.14-pyinfra-3.9.2 \
  /nix/store/k0n3bajvxibp7gjs5q1k9z4vq6ghd0xx-python3.13-ansible-vault-4.1.0 \
  /nix/store/cdxvnbnnvqny94l5bkzv683q3993c3d0-python3.13-dynaconf-3.2.13-dist \
  /nix/store/dgk03qcrb6f0iqamxjh298pg1crph0ns-ansible-navigator-26.9.0-dist \
  /nix/store/wbbbrvr0m5q4kd7d4rpxwd114k91n490-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/zq270qsq629p1hgxq72rzn60yxxwg43a-python3.13-pyinfra-3.9.2-dist \
  /nix/store/1lpx16l3dcm5xk2ld2ga1l633b4z24f1-python3.13-ansible-runner-2.4.3 \
  /nix/store/84lhw42g5hy9h2xhzavp4h88vj9a2vnh-ansible-doctor-8.4.3 \
  /nix/store/pk83vfj21ypr0fp690m6zqnpjxg9wdpm-tft-cli-0.0.38-dist \
  /nix/store/8mxl1nj9h4hw8i6whwb4zdhivy80kpmw-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/v0xf26ka350jmg2b1x56zvn2lhx1zvhi-python3.14-ansible-vault-4.1.0 \
  /nix/store/s1av51nn3sbj87cby91k6jdj4xv68k4w-python3.14-ansible-core-2.21.5 \
  /nix/store/kyaximfdz8za3w4wpakngyhvvzdisagf-python3.14-molecule-26.8.0 \
  /nix/store/i081x85hzbc27z620xg60kj7nrnq7n9x-python3.14-ansible-kernel-1.0.0 \
  /nix/store/7bwk3q9y7cqmxbz05kcmdk40jrkd1x8b-python3.14-pyinfra-3.9.2 \
  /nix/store/081vdn5jp8g6z9g1jixabmxxr6fd98mz-ansible-lint-25.8.2 \
  /nix/store/a7v78gkd4y178ap6pjzpfzjva9x4fmdk-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/w5z98rvh83iyrrcn00rzzrbqvvfl14w6-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/zyfingnhpk98xdi7p6kinjksvsi8rzwy-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/kxxfzjgyky9rfwmnqbkxz3w415aizjqd-python3.14-molecule-26.8.0 \
  /nix/store/vvpnihg754v3dz1f24a514mbnaspbj5b-python3.13-ansible-core-2.21.5-dist \
  /nix/store/xx5pn54m3403hmcj892s1747kpq870sn-python3.14-pytest-ansible-26.6.0 \
  /nix/store/c6cgyn9ylnz0rb305vhfqfpi2g2w2fym-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/q96gzlkwgcrjq1qpz67d81b2ajpnvk1j-python3.14-ansible-core-2.21.5 \
  /nix/store/jyg6alfkdg65zw79ah2vbx98pvw0gm76-python3.13-ansible-kernel-1.0.0 \
  /nix/store/whff5vh9bpkdf5c85y0jnw6902133k3x-ansible-lint-25.8.2-dist \
  /nix/store/gfzsvg7k954h175gldh6vq4irggh9s9k-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/r7r4gna6ydafmk29512h8cs74aq3awyr-python3.14-dynaconf-3.2.13-dist \
  /nix/store/ypx9wyysjni56hfdcbpfhm243cc32h21-python3.14-molecule-26.8.0-dist \
  /nix/store/hijvfmjg6nd70j5jlhdy33za53vgjhxx-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/vas5p5ad2nny9y8sii1jsqdnnr944rmn-python3.13-ansible-core-2.21.5 \
  /nix/store/q8kn8vqrkd5879xs98rk3l114znjhmga-python3.13-dynaconf-3.2.13 \
  /nix/store/cfm3bfxxxljv0k5gw4g4dpis60m3rz2c-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/f1w13rbgbgzwahpv5i3mi6d4idlf3vr4-python3.14-ansible-compat-26.10.0 \
  /nix/store/isrsrg1y18n6v39ljrm7k72948rnrd2b-ansible-navigator-26.9.0 \
  /nix/store/vi5ncgsnl5fcmffx8p0jy47p1kq9prya-ansible-doctor-8.4.3-dist \
  /nix/store/7j1mxqg4hzyfqv4afyn0n87jwfwdpzfz-python3.13-molecule-26.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vzs3fgz1h45zzrvj9i0ma3bi6jlg8xy-python3.13-ansible-runner-2.4.3 \
  /nix/store/67kcppn91s63c6i044gywiyjna74war3-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/qklrm07m14z00m8z31dn67ihrdrywnza-python3.14-ansible-vault-4.1.0 \
  /nix/store/54gp5hycvf5h9dmhzibl7a97naiqlhdl-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/l5851zzzy21gnkhxqlb229rfz7a2id3h-python3.13-ansible-core-2.21.5-dist \
  /nix/store/r7miwwg3ddcxkkh8jlrfw9hwpsy0ssgy-scap-security-guide-0.1.82 \
  /nix/store/0ac240ka5j8gsg0wpb0865y00d2wq93x-ansible-navigator-26.9.0-dist \
  /nix/store/3sq6gywbam1cgd8i66nmbdbybl5949ls-python3.14-ansible-compat-26.10.0 \
  /nix/store/xbdlvd6gihjhkdhgwhs0xkz56an3v6mc-python3.14-ansible-runner-2.4.3 \
  /nix/store/xfgc7a8h64c7y6kvin49rfw9hpxhcbz6-python3.14-ansible-core-2.21.5 \
  /nix/store/yr3p3sasc0m4935kcxcqrpmbvbj98k9s-python3.13-pytest-ansible-26.6.0 \
  /nix/store/0jkla5m60n9ds799c55bdqrxj7jixzkx-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/19pdpp4fb2p9pnnh6s27g2ay7bgw087p-python3.14-ansible-core-2.21.5-dist \
  /nix/store/qmqzy3jkkrpsqlxfwv4varn2rgrpciym-python3.14-molecule-26.8.0-dist \
  /nix/store/5q45v51ag0vgm7dg27q5bkpl3wrc3lqy-python3.14-pyinfra-3.9.2 \
  /nix/store/k5l50d24w49zs3mww12i9m48qw8w0ddz-python3.14-ansible-kernel-1.0.0 \
  /nix/store/2y78l4h161r1l4af88gkcqwwmsgcjwk3-python3.14-ansible-core-2.21.5 \
  /nix/store/2zixp1liwb3hdk9iza5jqj0lpxk3z8aa-python3.14-molecule-26.8.0-dist \
  /nix/store/0lil7n7q73hszh5n7xz5amasqz9x22w0-python3.14-molecule-26.8.0 \
  /nix/store/h7v0cm8vi08q98xswnpd4mvj5flpv0y4-python3.14-pytest-ansible-26.6.0 \
  /nix/store/ak5sxljm6i6i0i0qhn93wi1ccphsk54d-ansible-navigator-26.9.0 \
  /nix/store/vl1d5vv4rr79gx1bsvjmgfif81lr1pvw-python3.13-ansible-core-2.21.5 \
  /nix/store/hzg05gcqawlqhhxs4s4w25r4xwjzs3a1-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/92g2g68a4fb87wgr0sdvd4symr12g064-python3.13-ansible-vault-4.1.0 \
  /nix/store/8vr5w50vsp56mzgh6m7h07410p7cxszs-python3.13-pyinfra-3.9.2 \
  /nix/store/0pvrwhy12hxbssfy9bc6zs18g3h7f4k1-python3.13-molecule-26.8.0-dist \
  /nix/store/1bvqb9g5df958jy493mf7752iv1gckxm-ansible-lint-25.8.2-dist \
  /nix/store/kryyfglmgw5cg0lh8ljarfs47vpwa0a4-python3.13-dynaconf-3.2.13 \
  /nix/store/yj0wpb0ghp39hkhakm8wxv8hkz53mb2x-python3.13-dynaconf-3.2.13-dist \
  /nix/store/wpaxg48i980iwph2x2547z74x8hly7mq-python3.13-molecule-26.8.0 \
  /nix/store/9iyxayrsm2lzrj67pppdw0107da7m3nk-python3.13-pyinfra-3.9.2-dist \
  /nix/store/y12plfd4bj3il5wcsqisdn7s18zzwdl3-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/g20mswar0my2jdg1r38hhm8jmzzfslg3-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/1wpl6vzpbqjkkz4hy8xynssy564s46ad-tft-cli-0.0.38 \
  /nix/store/bxkiwp0f8pwjq9adyh8ww0q2kzs5gdg2-python3.13-ansible-compat-26.10.0 \
  /nix/store/g5qz8wdkwis9jjw2l7fz07yalhnxvd20-python3.14-pyinfra-3.9.2 \
  /nix/store/yyjn0sz77y6yrsha63a5lgb6kqwfk636-python3.14-pyinfra-3.9.2-dist \
  /nix/store/h5f1n3qyh2jx1k154d0kvz21zjxb8f4y-ansible-doctor-8.4.3-dist \
  /nix/store/i4kj2jzz03fz8as2r6n5d437hw8lximk-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/fkzv9xd72cckba3ldnxp6bi971nvix58-python3.14-dynaconf-3.2.13 \
  /nix/store/d99i83gjrw6s8k86ygfi64x8qbl81sb2-ansible-lint-25.8.2 \
  /nix/store/84m8dhh6c72xgjkwpcgvxy6ybhwg939h-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/blsjhrcq9a5m7mlhkrpb4dn8qmi2xsz6-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/wd9nxw5v82vsjq5sf01s7sxhm6h65hn3-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/7m7yjqypz0s3ylkgpv2hhjrjf0vnjjsl-python3.14-ansible-core-2.21.5-dist \
  /nix/store/0l4393ijmlw7mwg6509hl89kvfwmbwq7-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/nzd7bj3c3kmzrql4q60jgh91qgzs7ln6-python3.13-ansible-kernel-1.0.0 \
  /nix/store/nvbs521fhc4ywrx1fmdbljp391n1jy11-python3.14-pyinfra-3.9.2-dist \
  /nix/store/ixkmhmh7cz39d3p4hf1nvz3byanfpybc-python3.14-molecule-26.8.0 \
  /nix/store/1fgwc7wmh287dhqymkr6mh5j7c0izx7p-python3.14-dynaconf-3.2.13-dist \
  /nix/store/frj25csag57x5aanki2dy39fgsx80jn5-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/p2casgzjxdc0gkhnmii3yzak60gisxx8-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/jc5gp3rpy01p2w5fjr7mqwqm3yl96mdw-ansible-doctor-8.4.3 \
  /nix/store/cp8djb99mhm3f5z39gykp4k7lim9aqgh-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/8wzv5ddgpr8mi2pwavx09szyr2b0ijln-tft-cli-0.0.38-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svgqy5jbch547il8aw9nmnbm25015y66-python3.14-molecule-26.8.0 \
  /nix/store/n8w5rsrb4084y5qvk7phk3wb6n93j9wm-tft-cli-0.0.38 \
  /nix/store/pjmjw94rlwgcv69kzd5dzf8gv5jiiams-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/pssjr7xqfqjjx2girc4zk6ys460j2lib-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/ibbarsk7d60vxwnpw5f5iqjs5lsbvijr-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/ddb59hbgqbbpbpyi4354mri840zxlinq-python3.13-pyinfra-3.9.2 \
  /nix/store/c9rpjccyz3vsb7na9j2djkaj6jllrgvs-python3.14-ansible-core-2.21.5 \
  /nix/store/96xwmdmakdjrvsnvb4gnalmx6k8phrgs-python3.14-dynaconf-3.2.13-dist \
  /nix/store/a7jdds8x9xr0swc7gcclg4zj22p2pp0z-python3.13-dynaconf-3.2.13-dist \
  /nix/store/bbl8l6yd3gvy7sik8cz90z0qnmsh7x6s-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/l8f504w27zzyd1xa9dhh7yk1f5m80jr9-ansible-lint-25.8.2 \
  /nix/store/789wy4lvgms0jwg52820jh8scvjixqf9-python3.13-ansible-kernel-1.0.0 \
  /nix/store/7yhqa2v41y6by2z44zgqf3xg1w4ncxr5-python3.14-molecule-26.8.0-dist \
  /nix/store/7il788lp4m9d7ca1gydac0091akyvalx-python3.14-pyinfra-3.9.2 \
  /nix/store/x5dw98z565b27ry7dsybd8pxwxkilxiw-python3.13-ansible-runner-2.4.3 \
  /nix/store/w1wxwj173mm454mnqh5r1ffljc69hk3i-python3.14-pyinfra-3.9.2-dist \
  /nix/store/nknds05d000qzv6lgsyzkc8d4nrcmxl4-python3.14-dynaconf-3.2.13 \
  /nix/store/vph9fgmsn60lmm6b00mr9paf2c613a41-python3.14-ansible-runner-2.4.3 \
  /nix/store/f4l8af4pg7qd6366xi8lhw14gsd6zzyl-python3.14-molecule-26.8.0-dist \
  /nix/store/yhi8rdswr80xgv0rw8wcsxq3p7vqaiy0-python3.14-pyinfra-3.9.2 \
  /nix/store/wirms1ikdic7d95lpy9wmn8ra9ji3jih-python3.13-molecule-26.8.0-dist \
  /nix/store/bsz63868bdf4m9fmni570sh3xnkqxnqz-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/mbwy90w3rg9pa8mw4r0i1fjzpff2nwg7-python3.14-ansible-kernel-1.0.0 \
  /nix/store/aycxl3w0iqgjhsgwgcgpcpj9bwrzmi8h-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/hfazcsj7yqlqzmnfw9racmcbnhi5lb17-ansible-navigator-26.9.0 \
  /nix/store/k86qmb2vf8a1gvj2wcx68vq404mcm2di-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/8r12w295h2jrasrazdh45d4qi87hd1sx-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/0zsgiza36yjd3bsjyz413lqi6cmjwnnr-python3.13-pyinfra-3.9.2-dist \
  /nix/store/hp0g8aayspf1lclrsvv18yb00zj53vdf-tft-cli-0.0.38-dist \
  /nix/store/zaxzq6g29ghm8rxvk5v0m0g4ayqfh5za-python3.13-ansible-core-2.21.5-dist \
  /nix/store/ca08j3a6cglpnyn0iyk14d1cfnsd3nkq-python3.14-molecule-26.8.0 \
  /nix/store/rqas0qzmpa73qicyis7wd0bcf61wjq7k-python3.14-ansible-vault-4.1.0 \
  /nix/store/i59hq5mfbzjrikwinb64clcc7frhhhgp-python3.13-ansible-vault-4.1.0 \
  /nix/store/bb4w8qa02fbx6raly7jkiykh2nybvryx-python3.13-molecule-26.8.0 \
  /nix/store/d1vs8cy6x26l7cklfrb5cp2hzcdbl379-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/wsn3qn9nh6hbd53yazngimiak1bhfwg5-ansible-doctor-8.4.3 \
  /nix/store/2gvx3zkxrik1ymivfn0nd69f7c1ynajv-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/jx1n7szc79blh1mcr1byw69bxkmvly29-python3.14-pyinfra-3.9.2-dist \
  /nix/store/a0hx2bcr4r4zdndiy30kyzmpdn8i8rd6-python3.13-ansible-compat-26.10.0 \
  /nix/store/863rv79cynhzaq260lls59kq2hk1n28m-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/y28p209jy3ih0hdcb889r8rhiwnbcc2x-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/lbd5rg1a7qwqwahd9sq6llqa4fahxmfd-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/4dmrk8wwm538x6dzjabmfckprpkbwar0-ansible-lint-25.8.2-dist \
  /nix/store/8pysk1m2rk4bcnr9z37fazrqxxpi1f1f-python3.14-ansible-compat-26.10.0 \
  /nix/store/9brjpcs9kc3bazbyly38n2glbscvmj9l-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/wrdv9l770c51xqbda7qkwbwbjp7lch3g-ansible-navigator-26.9.0-dist \
  /nix/store/37x2shlhpyk3g1skbbg78cs0lxqs418a-python3.14-ansible-core-2.21.5 \
  /nix/store/pxr1ny0nq2wrrckrlm9wmrhjr4shd2zb-python3.13-ansible-core-2.21.5 \
  /nix/store/nadgxmi6gkqlp2kvczcnjnkg7yqym9xx-python3.13-pytest-ansible-26.6.0 \
  /nix/store/ja327gf666j3qngwwyld2v3a81ad3asq-python3.14-ansible-core-2.21.5-dist \
  /nix/store/z34bnmdfwdslgfqlyjcr2zyfm2hr6ci0-ansible-doctor-8.4.3-dist \
  /nix/store/r4hiwlf37mam2fgmh9v1s95bv8awax9s-python3.14-pytest-ansible-26.6.0 \
  /nix/store/jk6sqdc3qvacb6rxwa8l0pvii29h00ab-python3.13-dynaconf-3.2.13 \
  /nix/store/9jbvjc3h26wg6810xydrlngvldpgml5s-python3.14-ansible-core-2.21.5-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 28 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible-compat
- python314Packages.ansible-core
- ansible-navigator
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ansible-kernel
- tft-cli
- python313Packages.ansible-kernel
- scap-security-guide

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 28 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- pyinfra
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible-compat
- python314Packages.ansible-core
- ansible-navigator
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- scap-security-guide
- tft-cli
- python313Packages.ansible-kernel
- python314Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 27 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- molecule
- pyinfra
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- tft-cli
