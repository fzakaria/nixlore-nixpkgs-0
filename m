From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scp: 0.16.1 -> 0.16.2
Date: Fri, 30 Oct 2026 22:18:51 +0000
Message-ID: <543431.c6534693054@nixpkgs.nixlore.dev>
In-Reply-To: <543431@nixpkgs.nixlore.dev>
References: <543431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543431#issuecomment-6534693054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 543431`
Commit: [`d5d0558755af883fb94b097729fa2f24cdaf15e4`](https://github.com/NixOS/nixpkgs/commit/d5d0558755af883fb94b097729fa2f24cdaf15e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5d0558755af883fb94b097729fa2f24cdaf15e4..pull/543431/head))
Merge: [`e598243d0d2833b202089f6e1b887e6184887942`](https://github.com/NixOS/nixpkgs/commit/e598243d0d2833b202089f6e1b887e6184887942)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41134331540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vrjq6biy03s4hb1dnb23jvln2gp0acr8-python3.14-ttp-0.10.1-dist \
  /nix/store/s80z7s1m73s64m93s0nnhvw2fmkarz13-tft-cli-0.0.38 \
  /nix/store/mv577kpqgjy04br0ibsricafsz9lhpb8-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/7126i9d9m2imskds04qb4qwzshjyw8ip-python3.14-pytest-ansible-26.6.0 \
  /nix/store/7aprivbxbm0k35ah1rf75ymd3sx0l6zq-python3.13-napalm-5.1.0 \
  /nix/store/3v9dcqsw7sgxl2qdijghp7f13b5f2p0n-python3.14-napalm-procurve-0.7.0 \
  /nix/store/jnks720b2safyl8cplmfpkh6qa5x06fa-python3.14-napalm-5.1.0 \
  /nix/store/894mdk48k3mxjif98pczc6fm5460pwhc-python3.14-ansible-core-2.21.5 \
  /nix/store/psvpia58g115h7g0bx1lccvrw1pb9rcy-python3.14-ansible-14.4.0-dist \
  /nix/store/nnm20px61hll43chfdd88279kmmp0qas-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/67m7x96pz828ji388i1as18ysil022x4-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/ii45maxh7gfnzzpc4307gjih7dxyjah1-python3.14-ansible-compat-26.10.0 \
  /nix/store/sas4dhzsa543i2saw18j7pnxhpk683q1-tft-cli-0.0.38-dist \
  /nix/store/z6fygixidwbns93wj14b8r8ffa2rrsqd-python3.14-molecule-26.8.0-dist \
  /nix/store/7fb66n9nrxygmf0rs34pyq5062f2pwmx-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/fv7i11chhcc9isz1f8ff79r2lvqrl0pn-python3.13-ansible-14.4.0-dist \
  /nix/store/z217nsqzpw0xs2y11m9js6jvxin3j50j-python3.14-junos-eznc-2.7.6 \
  /nix/store/8kp2xy13knx1w6bz20xfqrqzsxg5pxx1-python3.14-dynaconf-3.2.13-dist \
  /nix/store/dp6j3a1v62h6nibwllmz3pvh9bgkmwfb-python3.13-napalm-ros-1.2.6 \
  /nix/store/m4hnsjpp49hqm0fv5qfm0vqrh8s7pfb4-python3.13-pyinfra-3.9.2 \
  /nix/store/7jz2m3vf0jy19mzin7wcnb9xaif1sv53-python3.13-junos-eznc-2.7.6 \
  /nix/store/ryw0gxzv9vrrszqn84yiy8zlrfs1r747-ansible-lint-25.8.2-dist \
  /nix/store/w2nydhqv3x9spdzj311jhw2n25cbf3z3-python3.14-pyinfra-3.9.2 \
  /nix/store/2ir14gqvflzifw007ngyflqi7byj1dmf-python3.14-pyinfra-3.9.2-dist \
  /nix/store/l8yxdcy06qzi3va89xjigs6d81cbjnjk-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/rrjniacfj7ga5hlivr815id3i6sibr3a-python3.14-molecule-26.8.0-dist \
  /nix/store/14hcl83zjy4z2svhb8zxc4szd4bbqv4b-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/w5c3asm066wbdgc97nrfv0k73miaj9ad-python3.14-ansible-core-2.21.5-dist \
  /nix/store/10dlkp80rwa2qb3vqiv2fm4i05r77nbj-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/7h2zc9zldisarh7afgzzzra1n4wc7qm5-python3.13-pytest-ansible-26.6.0 \
  /nix/store/0jnpr1sybx1k2avz4s3ynvnm82zs56ij-python3.13-ansible-kernel-1.0.0 \
  /nix/store/69hsbkwg2c5nh8l0snyxqkp1z2xv2jan-python3.13-dynaconf-3.2.13-dist \
  /nix/store/m651ph0yvhfy8amzlsvpg7395g98hffm-python3.14-scp-0.16.2 \
  /nix/store/qam5njc1x0rndyaabm793ispvq3nza8g-python3.14-ansible-core-2.21.5-dist \
  /nix/store/1c6pcf46h2yqrwiwbvjrwri0d46ghr5k-python3.14-ttp-0.10.1 \
  /nix/store/cg46haxzc3glph56aaj2yb4r4zs8ak18-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/qci79gq7hy5x63x9185br574yj3xf7nq-python3.14-napalm-5.1.0 \
  /nix/store/qyask4cbzykjjnqfanxha5p0agz6gw7d-python3.14-pyinfra-3.9.2 \
  /nix/store/6fd4jrz19k8aijpx3ih5izwxvd96rchl-python3.14-napalm-5.1.0-dist \
  /nix/store/cn9jcz6zfsamh4cshrwxlfp9i88d1kjm-ansible-doctor-8.4.3-dist \
  /nix/store/hyifqrvm23kmjk8s253y6d4jnd57rrzl-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/h753852ifiacyg5bx8s1qac2ddcn8li0-python3.13-scp-0.16.2-dist \
  /nix/store/wi5r0gf6sim6q6kvhanzqj4sfbd6yiq3-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/5inbis0p5j7z8pp176gmk0qfjxc1pljh-python3.14-ansible-runner-2.4.3 \
  /nix/store/hh25bsf2q2awlxkxzjc92cpl4zpyiwjg-ansible-lint-25.8.2 \
  /nix/store/ab2k6gbi4zzj9a49m6xfn5q9m1sprvqw-python3.14-netbox-facts-0.1.1 \
  /nix/store/10h46mmra5ivkscz52p6jww8ns9xq9nr-python3.13-ansible-core-2.21.5 \
  /nix/store/mlyz72fi5v7hwzklia9b5wdmxqyg3jrj-python3.13-junos-eznc-2.7.6-dist \
  /nix/store/919hl4pm24zz0faiv8pz5aq0834b0v5c-bbot-3.0.2 \
  /nix/store/dldbs5i2307lk5lch67x3v0pdvqrxjnp-python3.14-netmiko-4.7.0-dist \
  /nix/store/l0sdyrv836npzsgrpf2f1m3rm2lj6sn3-python3.13-dynaconf-3.2.13 \
  /nix/store/avsb3fxnwqvl34c9qrj9rsdz8rylp86a-python3.13-ttp-0.10.1 \
  /nix/store/2r7isyazlr59wq9ymdkbg0r18krcjw9q-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/qpcrnpyvzx8aw261lha7305h3rlk9ryz-python3.13-ansible-14.4.0 \
  /nix/store/qg7mdxxz17m39fwdv7wip3iq4a1vsjgj-python3.13-ttp-0.10.1-dist \
  /nix/store/yadwzi0iij4zl1588hkjiqrlv0a0y1lg-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/6vd56fqcm0j6y0kzwc31rnwak2pb9p1m-python3.14-molecule-26.8.0 \
  /nix/store/d4lwrs98df6vwmzy2fv27a2wc9nf6cml-python3.14-netmiko-4.7.0 \
  /nix/store/sdxxk11q3s1w2j91j99s7y1bhrxi14fv-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/d2f23gji2xbfw2adf3k9hzbwwxbhj2n7-python3.13-ansible-vault-4.1.0 \
  /nix/store/0a4lq2ry9mhq45isvshfzxd1fn7pcla9-python3.14-molecule-26.8.0 \
  /nix/store/hfi4dpxchna317vckyl4lvwvl3p5pa7i-python3.14-junos-eznc-2.7.6-dist \
  /nix/store/dimxxfib14lz93v0ikaqxv1rsd4hmr6q-ansible-doctor-8.4.3 \
  /nix/store/dpzd08d30ilhcnyka6k3nvvhwxca1rk3-python3.14-ansible-14.4.0 \
  /nix/store/sir95fs837a8rblix0fx2msp37v1kj2j-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/ffpw73l4za7ka6714z21fpdvi22c1il4-python3.13-molecule-26.8.0-dist \
  /nix/store/fbmws7rbxr19fzcjjdnsa7vhys9wwa5z-python3.13-netmiko-4.7.0-dist \
  /nix/store/07bmhqn2x0w9z9xipxbkmw86fw0yvsnk-python3.14-scp-0.16.2-dist \
  /nix/store/41223c06h9mm7705na67a6ah1pjv84jl-ansible-navigator-26.10.0 \
  /nix/store/3bs6fzwbihkdnhdb21bm191mpl36rsw7-python3.13-napalm-5.1.0-dist \
  /nix/store/cywp02zzi7kw6khn0f57lkglr6ircv0q-python3.14-robotframework-sshlibrary-3.8.0-dist \
  /nix/store/20xsc9y7n29pcar4ayswpshv2fnsj9ki-python3.13-robotframework-sshlibrary-3.8.0 \
  /nix/store/zlbs354dnn4p7cfi4sx8hx8z661i0yd5-python3.13-molecule-26.8.0 \
  /nix/store/f09663n6fi9jnnvzz43bby4ji4azhjfc-python3.14-netutils-1.19.2-dist \
  /nix/store/zq1zpvi3qh0mzypan8d2w09mm2ffpd74-python3.14-pyinfra-3.9.2-dist \
  /nix/store/ycpvfva6rbsg10m1jm4ddfxpshqradap-python3.14-napalm-5.1.0-dist \
  /nix/store/6vjgcg4mf9gm8qmxwvcb7g1ks91vx82c-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/kjhpb9r89ri0xbxi7ynai5jhvgh112hw-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/vsh6vbrf7yrh8ixjc99096n17vjh1jga-python3.13-robotframework-sshlibrary-3.8.0-dist \
  /nix/store/23fjviz5zmazsd9yjm47dg4xqn8adalk-python3.13-ansible-compat-26.10.0 \
  /nix/store/ygb472772gq8ad28xnhy2rmmbnnppwk8-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/b0myqfqqs2i9f1x0lmid2d078cadfj3y-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/mfsr62q5v3pqj3a00yabfbksbay5510v-python3.13-pyinfra-3.9.2-dist \
  /nix/store/k5jyn10siymcvy8il3x31r77mr3hn2a8-peering-manager-1.10.4 \
  /nix/store/9g3nnx8kbhjzwq39f599h3q6vwl487la-scap-security-guide-0.1.82 \
  /nix/store/97ncpa7ar0vbp8wqvjp327xn0bakzvv6-python3.13-ansible-core-2.21.5-dist \
  /nix/store/gadmm7dwgynxv4rn9nz9sjfm9cbz9lcx-python3.14-ansible-vault-4.1.0 \
  /nix/store/3rp2pw710sv6ngq4fdpqggb4ri7zixxb-bbot-3.0.2-dist \
  /nix/store/8w08cf2g8zrl7y9jlgi76asd97mcnqad-python3.14-dynaconf-3.2.13 \
  /nix/store/dwlanq22jz8n1cdl5hrcbmpjgm00bylf-python3.14-ansible-kernel-1.0.0 \
  /nix/store/2npq6c85rka66b7a5ph2lzpswpr0cnzz-python3.13-netutils-1.19.2 \
  /nix/store/j7m73way3xizpsc5biw480srlygv3nyk-python3.13-netutils-1.19.2-dist \
  /nix/store/c90r8hgy67yflmz8ihi3maly4hyvbnj5-python3.13-ansible-runner-2.4.3 \
  /nix/store/afk3n5ad9xjgicaxcazfnv58saahrj7w-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/h646ycd4kgskqwajdawx42vzg98ligwk-python3.14-netutils-1.19.2 \
  /nix/store/4x646sdlla50yqbdsz08d03w1q5s4ncg-python3.14-napalm-ros-1.2.6 \
  /nix/store/3icjf55xlpwr8jp94qp6gakv44y2ksfv-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/32yjni5hvj7bcn1fzyq41sibkjyr3djj-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/l98707dgxbv2k1s3mjqd6kvzfv7nxcmr-python3.13-napalm-procurve-0.7.0 \
  /nix/store/9w9v0vb5bwkb5z8222a1inp1skk0c9av-python3.13-scp-0.16.2 \
  /nix/store/xz8clfs2d6xy07rjhqfj8m352azjb8dm-python3.14-ttp-0.10.1 \
  /nix/store/s9fk3bhm4nc8fajbwj7jyhg11l7rih6l-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/fh8mcp81z1jpivzg3hlvjy6zdl9qaydq-python3.14-robotframework-sshlibrary-3.8.0 \
  /nix/store/67w5xw3y4r7nqbjwn124wfryp17ix1jv-python3.14-ansible-core-2.21.5 \
  /nix/store/l0hviiq9rybb83rwc5730yd1a5nks6rd-python3.13-netmiko-4.7.0 \
  /nix/store/6bpav8lyw1y26y99fx94qd79qz3nznx6-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/vgjnmf76rdsp494wd75bp7kk6f6nq9ka-python3.14-ttp-0.10.1-dist \
  /nix/store/iqwdjlwabqkcmi5plvgqahjvd8r858l2-ansible-navigator-26.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xpp9lxqpfbhhzhapanasqdivyvbv8h4-python3.14-napalm-5.1.0-dist \
  /nix/store/crdg4xj9f0pz91vd97p1g6x734cxiy43-python3.14-ttp-0.10.1-dist \
  /nix/store/ngpvpqmbz2hhj5hp1y8hrk16hi0d7d0f-python3.14-ttp-0.10.1 \
  /nix/store/pp22c4bn2fh422igardy9xwj27ka01fa-python3.13-scp-0.16.2-dist \
  /nix/store/yv5lnrz2wdpijl6jfrkpkkcxwyjhw2yl-python3.13-pytest-ansible-26.6.0 \
  /nix/store/xl25draqqv1y2wygqgjf1kqhm8i40y28-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/5rshzm8r58klfqyhsjyqg4c0kwz64lnl-python3.14-netmiko-4.7.0 \
  /nix/store/v9jb59zhdclq0ydnp2ig19bvqny6g5z3-python3.13-robotframework-sshlibrary-3.8.0 \
  /nix/store/x14jcmpak7fmv8754vk42jscn8nq6cqd-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/75v9gr54nvgkr9m4cfk7bkb0hjw91z8p-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/lp8wkgycvjjck97dq66l8ryp30vbdyzh-python3.14-napalm-5.1.0 \
  /nix/store/1fjvwq6ag0rirf28v82yqyblqp93pvd8-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/shllpjczv866wckxa6aviqybv0gpk4mn-tft-cli-0.0.38 \
  /nix/store/dag9ydqwrychv7xmxzq6qbyrd6h6k54a-python3.14-scp-0.16.2-dist \
  /nix/store/hx5mgv3xliqng391n72l4brdy3gjwfv2-python3.13-junos-eznc-2.7.6-dist \
  /nix/store/h48zymhzni11l7bmby999jb2l9jzbjvs-python3.14-ansible-core-2.21.5 \
  /nix/store/51vimwyqiicpdp765ng8w5gl7bxnpcqa-python3.13-dynaconf-3.2.13-dist \
  /nix/store/my94vabslx652bnd4c4fk9v2nyg84i17-bbot-3.0.2-dist \
  /nix/store/5hi6crsyply1y4sf031886sx0rjgzz5c-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/w47v27j4jqhk80p3820zy371aazyr3kp-python3.14-napalm-5.1.0 \
  /nix/store/jylhsfgw3305yw5zk4kzsfvgmr1p94yf-python3.13-scp-0.16.2 \
  /nix/store/4rds4r29fiv8b9pbiy3gpchiabpr75w5-python3.13-ansible-14.4.0 \
  /nix/store/10lfihk9anmgxf58dkrjj16r70di32mm-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/vp2c7aszjdy1g0anfwydc3nzdii7wjpq-python3.14-ansible-core-2.21.5-dist \
  /nix/store/85q4pjqyxj0i1mzshpsf6vli17a0c7r6-ansible-doctor-8.4.3-dist \
  /nix/store/a7zhd66m8116nqpyr418wrwdks32k8v0-python3.14-ttp-0.10.1 \
  /nix/store/1cnmm5qqyzsgx6j4j7dr4n90rbf16kf9-python3.13-napalm-procurve-0.7.0 \
  /nix/store/hq2bf0i9w11w3miczlj9a96i18cl0asd-python3.14-napalm-5.1.0-dist \
  /nix/store/n4xgql18j4hacwivfzyzfdj9yfymypjc-python3.13-ansible-kernel-1.0.0 \
  /nix/store/12sba0h8r83zrwv95qnqaqa3h46ycwwr-python3.13-molecule-26.8.0-dist \
  /nix/store/djqjpv4cicydn7iabz958kfmlz4kc6rv-python3.14-molecule-26.8.0 \
  /nix/store/qbhgfxxqngxscz6lqwvxj620gl63slyv-python3.14-robotframework-sshlibrary-3.8.0-dist \
  /nix/store/nvk3kd9cza7lkd0m9xrafjd1w144cqcs-python3.14-ansible-compat-26.10.0 \
  /nix/store/xdpd4nf8i90gpmg1wangqfvis1fgwgkc-python3.14-pyinfra-3.9.2 \
  /nix/store/gvjavdhvw5ds1hmr6j3vfmbgriybbj1c-python3.14-ansible-core-2.21.5 \
  /nix/store/x7q6560qacz2jfi4bpsf65a9wx3qmbc9-python3.14-junos-eznc-2.7.6-dist \
  /nix/store/pw6a11chbsyrfp6lk74m36zxf5sa9x70-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/bsjvn6i0fdpnypgpq6aipb9194l87k8d-python3.14-netutils-1.19.2-dist \
  /nix/store/0kdjkwp1zyc89jpnm412cg1vv35mxibb-python3.13-netutils-1.19.2 \
  /nix/store/f93x6yx8lcykx89xwyzmw07sqdac3506-ansible-navigator-26.10.0-dist \
  /nix/store/15snmab6idxj0rldqkbwwyx2ndbmkjy6-python3.14-molecule-26.8.0-dist \
  /nix/store/qr2nxkv5xkfql32d2siazkhkcwk9k0h4-python3.13-netutils-1.19.2-dist \
  /nix/store/2rnbq7m5ipyz22l1lh5siddjnpd0ks61-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/06hxsvv4031ka1jlxmgljbac11sjjpn0-ansible-doctor-8.4.3 \
  /nix/store/49vv5bgdlvjnlad8ch8l81nm645341pd-python3.13-molecule-26.8.0 \
  /nix/store/3kcbp6m7dsg7xqs1ihjv0x9m4qvhspaa-python3.13-napalm-ros-1.2.6 \
  /nix/store/d34pxdv16bp4ps8razivmdqclwpp6wfd-ansible-lint-25.8.2-dist \
  /nix/store/wm1x48ywd6wy7i7mb5bij1x74j80n0vw-python3.14-ansible-14.4.0-dist \
  /nix/store/swmiqb60y1axdf4s25jwlg54zn3fsjq6-python3.14-ansible-core-2.21.5-dist \
  /nix/store/10qjk9yzl76k24n0q4m7c0lh4f1mcvxi-python3.13-netmiko-4.7.0-dist \
  /nix/store/lq32avscg9wld8vldrrqc2m25bydsd4q-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/mxcdhl091hh2291j98j12qrcrh2s7mvr-python3.13-pyinfra-3.9.2 \
  /nix/store/0zj5c93qk5vqi1f5p027b2m5bgr52xk4-python3.14-napalm-ros-1.2.6 \
  /nix/store/55h226yg882qm8j3alajbqj0y7szmh2j-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/r3pja4k1ji4lpk4mcm84vz6v0zmrpg9b-tft-cli-0.0.38-dist \
  /nix/store/bnzkf3mj3q3pf6q90qpnyzwwvs1q5jj7-bbot-3.0.2 \
  /nix/store/6a17f0k4b5yj9sl8c3laqld01vr5gfvn-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/vs9fvvzql0gxrc13fvih89m0d6qispcw-python3.14-ansible-14.4.0 \
  /nix/store/cm3i8rq69p86ckfzf5ay7cgkf4d4zayn-python3.14-ansible-kernel-1.0.0 \
  /nix/store/cmdz8pxq45xbj5jj5ki44w1dlryfj7wv-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/js1bnbf8bpw0dlhdg9b4bqa3jsxl1d6v-python3.14-dynaconf-3.2.13 \
  /nix/store/64gl18l038ypajbgkywi7mw36nlmd53w-python3.13-napalm-5.1.0 \
  /nix/store/zkmdwjzq68gm8yg1llqxwwzj4kihx8a2-python3.14-netutils-1.19.2 \
  /nix/store/hh92n7imzj5advzidjgxaww2yxq9ajn1-python3.13-ansible-vault-4.1.0 \
  /nix/store/b096zbx28gzxmi3p76xhm2hz35kjnn0p-ansible-lint-25.8.2 \
  /nix/store/rkhbgrz43g5gcbdp1byhdh4syxvknfi0-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/m8xrqg6lrhfxaajkdivgiggd8dvzrrcj-python3.14-netmiko-4.7.0-dist \
  /nix/store/1bmb51g7yy30zyrk0sr2a6yfc9v29bbd-python3.13-dynaconf-3.2.13 \
  /nix/store/1081cblkzhl89c4fjdix13b1z5d0gdhs-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/12vbg6v778g8mbj169r409maxga94hav-python3.14-ansible-vault-4.1.0 \
  /nix/store/hk7qmgkwwx7l9cb5l84fxhl88aqgskdb-python3.14-ansible-runner-2.4.3 \
  /nix/store/c5hz417858ccs8k9k07vhwhg1b1fr3pj-python3.14-pytest-ansible-26.6.0 \
  /nix/store/5b9cydknxq1lsswpkrym371pl83ks78f-python3.13-junos-eznc-2.7.6 \
  /nix/store/52dpq6qfd54180fvpn0xy3gl14q5h68d-python3.13-ttp-0.10.1 \
  /nix/store/bnixknapm1sx0vc102hazi1sbw9m569p-python3.14-ttp-0.10.1-dist \
  /nix/store/6b7gyy2m87iqvcxywjkzkxnic21z40dw-python3.14-scp-0.16.2 \
  /nix/store/dzdxwz4dv9w1kf0ydg56cln705y2y1b8-python3.13-ansible-compat-26.10.0 \
  /nix/store/sslhfnj6zkmlz0a80m7220p6jrazm9li-scap-security-guide-0.1.82 \
  /nix/store/0cbbgjfjq7zq5q1nnzll42gpsql7asrs-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/ppkvmcx5shn5h7x9wk6hg39lsf0379qm-python3.14-netbox-facts-0.1.1 \
  /nix/store/97pvpf0dvj39wczr31vm7i3m0wq2w7zi-peering-manager-1.10.4 \
  /nix/store/l11rbvifyam98m1pc32h6ml4w5p093d5-python3.14-junos-eznc-2.7.6 \
  /nix/store/rpr46mwn7alb1cf89fcbh2s0jxzivisj-python3.14-pyinfra-3.9.2-dist \
  /nix/store/bdyiv3ybkyqjfqzq5z2wcizjwyf52js7-python3.13-ttp-0.10.1-dist \
  /nix/store/abjnwixfjwkf1mvc03j9pykbw79gv3rs-python3.14-molecule-26.8.0 \
  /nix/store/njpzdjw687n4l2x41k2qdp1v7g48qcnj-ansible-navigator-26.10.0 \
  /nix/store/j3y1kqkdy42lm3cd2gqncnbag4zh7af5-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/sg17naybb8cwj0hqzlg7l6mbva44ml1n-python3.13-netmiko-4.7.0 \
  /nix/store/z2p6mjizfyvs4rz9hv9rzq1ljvf079ra-python3.13-robotframework-sshlibrary-3.8.0-dist \
  /nix/store/dlkll0ighsfvrxn6radg2zjvfg5wdhn1-python3.13-pyinfra-3.9.2-dist \
  /nix/store/md7327i9g1wr2wxpbirhsbj2vv5mcfny-python3.14-napalm-procurve-0.7.0 \
  /nix/store/q9wwr2xckm19yrnjlym597kdr8snbli4-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/akl84pls4xc56r79bpfwclhc1k88jw6p-python3.14-dynaconf-3.2.13-dist \
  /nix/store/z5kfxf19n3xvry76wyxx3z0ziisavf7q-python3.13-napalm-5.1.0-dist \
  /nix/store/630n581kx8spvby6y5x7ms97z1j6qqdw-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/m7grwy2w5pa6id8vyvvrzg34la74qi96-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/knd7y4qyyggz7bjnynh8qc5cpi42phjd-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/8dq9ms2fql0zj8ws3j15dkfdnr02r5wx-python3.14-molecule-26.8.0-dist \
  /nix/store/84h0n2lgd3wzwnldd9k6w91bz378c6ng-python3.14-pyinfra-3.9.2-dist \
  /nix/store/1rs38n6raq0k5b6r9j4n5pj7cw0rsjkh-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/iq5k7yqm8cjp101kv3j4xwpbmib5zwxy-python3.13-ansible-core-2.21.5-dist \
  /nix/store/nwjwgf967nvfz922232prvja2yxn9ff3-python3.13-ansible-core-2.21.5 \
  /nix/store/83gzjjz0h4s0mcgfacydxlmvryl3wnbi-python3.14-robotframework-sshlibrary-3.8.0 \
  /nix/store/pswqh2mv6yypwzkj3id0q1zvcirhjqw9-python3.13-ansible-runner-2.4.3 \
  /nix/store/myniav45p9vnmv5gx1hdxqiab03kfbjl-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/fd269f3vrfbnw591c874prvknbcmdmab-python3.14-pyinfra-3.9.2 \
  /nix/store/i7z2d6nkbmd264mk0l2ir5ry41mp6f4x-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/y5dpv6ajp48s47xx7zp08pji5zvrmmk4-python3.13-ansible-14.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dskxg78zliwkac8azqbk342kg2fmqwlc-python3.14-molecule-26.8.0 \
  /nix/store/vnjbiknpsdxdbdj4cx2drm18aybmi9x8-tft-cli-0.0.38 \
  /nix/store/yay59hz6p9sal0nr2rgxf0mqv1vv1xvv-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/hhlcmrmg77ycv0vbx39a0myhbgk09qqd-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/m47cg9xcrvh09fcfmxx1srfis1dpgpz5-python3.14-junos-eznc-2.7.6-dist \
  /nix/store/scb4myxwbqrqrsyl8gnlp4chkqgxnjmb-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/chl1hcrphrrx2hih19zjspwlsj2c7s8z-python3.14-napalm-5.1.0 \
  /nix/store/m9lxv7nd6988639b4vdwwlrbar3pxk5q-python3.13-netmiko-4.7.0 \
  /nix/store/7p9a3yd1f6x47v5n3lqdg8q0zdad2baj-python3.14-ansible-14.4.0-dist \
  /nix/store/hkn3cx7ibp8skqpbnldkj3rfaihbyhnf-python3.14-ansible-core-2.21.5 \
  /nix/store/kg1hbwz0g8r7p73vqhhrbvww1sz5mzad-python3.14-dynaconf-3.2.13-dist \
  /nix/store/fqbp0w34h60rqrix4310sbc0mj02pkkc-python3.13-dynaconf-3.2.13-dist \
  /nix/store/gczbdssmn1ii492i4d6gclyy5cpayv3l-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/d5dva6sfk1a15ajg58x78pi5h2a7vj48-ansible-lint-25.8.2 \
  /nix/store/jwphhhp3xs71hvqs2jf89m4rsqk8kxzc-python3.14-napalm-procurve-0.7.0 \
  /nix/store/j99fvjc316v95m64v7s15dd37wvif3ni-python3.14-napalm-5.1.0 \
  /nix/store/gnil2p2ig6q7x71kasx4w6fm4vdbvfnq-python3.13-ansible-kernel-1.0.0 \
  /nix/store/9qmdwfmlk9gp5d74kyc4kbh691ax0y4x-python3.14-molecule-26.8.0-dist \
  /nix/store/y8a7axplkakf45gg8jy0sfvfbfmh1hdf-python3.14-netutils-1.19.2-dist \
  /nix/store/71j8fgi5f0p6j99h1c1yk872d8mr52i1-python3.14-robotframework-sshlibrary-3.8.0-dist \
  /nix/store/ifhdp5jf7smgrdy9w2rn1xd6kzfgvbdi-python3.13-netutils-1.19.2-dist \
  /nix/store/44ryfzly3ylb4y79gbmrr9bzcwg4122m-python3.13-ansible-runner-2.4.3 \
  /nix/store/1paw8nilykv61zsnjsm48xj7i9p3zh8v-python3.13-scp-0.16.2-dist \
  /nix/store/y55p58m2vch6xfrb7hpw1pndzvxjyv8y-python3.14-dynaconf-3.2.13 \
  /nix/store/szzwha3bxaq1gw3ndbpkcrq1k60p2634-python3.14-ttp-0.10.1-dist \
  /nix/store/r60z3gnk4z953vykkihm3h96j9z7m4vd-python3.13-junos-eznc-2.7.6 \
  /nix/store/08i0hr91n7lvjmlps3lz6y0k52npff3p-python3.14-ansible-runner-2.4.3 \
  /nix/store/nwpriq97v84093mm84ah1mnkq5blqqpk-python3.14-molecule-26.8.0-dist \
  /nix/store/s2x8gkbmwgpi3f7ilyg2dyryb562a5ds-python3.14-netmiko-4.7.0 \
  /nix/store/s9dn17n26q88vcr5jifhjhbqd2abj194-python3.13-molecule-26.8.0-dist \
  /nix/store/zwl7i387b9i4vvs9492ambc3i91al6c3-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/9k6xy5y9p2469aasdgar4d0pmhj5cf1n-python3.14-ansible-kernel-1.0.0 \
  /nix/store/9ia26gb6xv5apdak8xw4z7bbqmsnkgq6-python3.13-napalm-5.1.0 \
  /nix/store/5k4nq8dfawlkcrkp0hcfx6n95ap9r1fa-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/4pv5lyfvbqlpb107zfbnkkmc3h6pxlx1-ansible-navigator-26.10.0 \
  /nix/store/1yilh3j0sk080wqzn32ln0b1b0qisb7z-python3.13-robotframework-sshlibrary-3.8.0 \
  /nix/store/3rj1nn6rn3m9djgin4jmlq991n8c4ll0-python3.13-ttp-0.10.1-dist \
  /nix/store/mpici0c06yyzgyjmd6rxgdg45k9da2ng-python3.13-napalm-procurve-0.7.0 \
  /nix/store/3nbaqbcdkg9g0li1sac7661k80y5m2x4-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/smlaw0768nngyaj0yry370348n8lgzzl-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/1ajlz493rjw2p3dr58ph2n3ysccz8s3a-bbot-3.0.2-dist \
  /nix/store/n3ymp764zkh5yp8casnbin4h9mmjxdxw-python3.13-netutils-1.19.2 \
  /nix/store/7c5v4yi67ssyix1idvyaa5j2m093amg8-tft-cli-0.0.38-dist \
  /nix/store/665glm3qcgx6p0rldcd488iv1y1yqpp5-python3.13-netmiko-4.7.0-dist \
  /nix/store/0lvvfi615z4r99c96zm1c7sbsnh5w0w4-python3.13-ttp-0.10.1 \
  /nix/store/fn772ipk56q45h68b4ynk80bicrbm60c-python3.13-ansible-core-2.21.5-dist \
  /nix/store/ymj4y9my5z774c1xhwb8b5542c15vdgl-python3.14-molecule-26.8.0 \
  /nix/store/dbq4qpbc654ib179srbg10qiybkgrb22-python3.14-scp-0.16.2 \
  /nix/store/i15cm5650i7v9q5v8pc9ahqgqjlspkh1-python3.14-ansible-vault-4.1.0 \
  /nix/store/dc0c9rl825y7w7mpm0zgwan94r7gcbrb-python3.14-napalm-5.1.0-dist \
  /nix/store/8id4rfk5hawsppsb4pwn86kngsrrzvjg-python3.13-ansible-vault-4.1.0 \
  /nix/store/kw88zs7z84p9qgwxqsc2827vw2rhnrqn-python3.13-molecule-26.8.0 \
  /nix/store/nv5g7whzzc03hmhababafkp0m9agypch-python3.13-scp-0.16.2 \
  /nix/store/d9z7lrnx9q5fbvl8bi1sxasy95475jrk-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/wc7xfrx6081yisbsw4pgqprj1kpqbmjk-python3.14-netmiko-4.7.0-dist \
  /nix/store/64zhvsic9mcw2vdfybhmrlw8m1n96dz0-ansible-doctor-8.4.3 \
  /nix/store/gqyw06684kr49m208cqgdn4l9kpiz350-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/0agdkaki1xpyyhdgfgjjgfccr2ikwdvf-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/nkyacxzi8bw215jrhjxbddnrc1n5nhvc-python3.14-ttp-0.10.1 \
  /nix/store/713n808718zfjwbr370nsclynsnk6wnp-python3.13-ansible-14.4.0 \
  /nix/store/ayyvi2b9y72vshwym6a9pw2pkz5absn2-python3.14-ttp-0.10.1-dist \
  /nix/store/jfpjvhhrjnjfwyayzmdx8gqj5l8i0c97-python3.13-ansible-compat-26.10.0 \
  /nix/store/dcw6bxq7ah3fv46d9spshg5l3fi18gwy-python3.13-junos-eznc-2.7.6-dist \
  /nix/store/ciysf18a5nryh5449gy24kbndrcsmyby-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/mqd9qagcfqgprrpw4c410brrjkkgkivn-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/4sq6fcdrd5chqagrp1fzxm8gwhkji27h-python3.14-netutils-1.19.2 \
  /nix/store/fy3fbjw4bfd9iz7mxl5llbg9aqa5nzd9-python3.14-ttp-0.10.1 \
  /nix/store/ybpyylnjd5n1mb835iwfvvmaflafjaj6-python3.14-robotframework-sshlibrary-3.8.0 \
  /nix/store/lzx9h7zymkqgb32wnx3jlx4a0i0m0rgm-python3.13-ansible-14.4.0-dist \
  /nix/store/krv8864qjrrjm9k4rrqqlxx3931dyx47-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/bp2ldrsvrnhxiki4fl6da91c1rh5pb4b-ansible-lint-25.8.2-dist \
  /nix/store/fhlhfzfm1jw7qvxnd8wwavjslsx7in43-python3.14-ansible-compat-26.10.0 \
  /nix/store/flhrdvjig9hign9l4xb7icdb95p6klhn-python3.13-napalm-5.1.0-dist \
  /nix/store/fbhv4rrkdbi4a13r7qwlky3md55fbdys-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/p5m3zd81gck49qsspd7ig4xackja1y5h-python3.13-robotframework-sshlibrary-3.8.0-dist \
  /nix/store/afmfnkg8z24hy8jb7vn91a7l9nnfhdj6-python3.14-junos-eznc-2.7.6 \
  /nix/store/3d1asg6rna15gnmq6hca9jx5k616p39y-ansible-navigator-26.10.0-dist \
  /nix/store/qj6ppd851mr4smx1z45n3d2zfxb969yi-python3.14-ansible-core-2.21.5 \
  /nix/store/n1sqdwqfn52b59jci73xlgyq3w3f2j9q-python3.14-napalm-5.1.0-dist \
  /nix/store/8y6ihpjq8669qdyfwbbdlwxryldwypfj-python3.13-ansible-core-2.21.5 \
  /nix/store/ysdlc54z3f3kf8q1r3j8yay1xgmwdk5j-python3.13-pytest-ansible-26.6.0 \
  /nix/store/8rlwpawr2h21g00wv1a3akw2m6bgkm22-bbot-3.0.2 \
  /nix/store/rhpxm6aylg6c35b8b4qa3lcd7yavdygn-python3.14-ansible-core-2.21.5-dist \
  /nix/store/ynjk515cri5yzcmdcjmz1qf9lff7988s-ansible-doctor-8.4.3-dist \
  /nix/store/8k8vzrv2lz27pywiczhnc7nwrsmpca18-python3.14-pytest-ansible-26.6.0 \
  /nix/store/dg641wq53i4k9ryppcmkxadjmln34yf1-python3.13-dynaconf-3.2.13 \
  /nix/store/ndskw6hzbpj914bad4ynd8hx98z2ibya-python3.14-scp-0.16.2-dist \
  /nix/store/g4phkqnckmwxbsh97rsivlk6j0lc5m7i-python3.14-ansible-core-2.21.5-dist \
  /nix/store/8s6rirpn1ilrs72iqmbmsvjw3j6m9kvk-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/qgg18bs1havjrr0r2hvkbynr4jr02hgl-python3.14-ansible-14.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 55 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- bbot
- ansible-navigator
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- pyinfra
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.ansible-runner
- python313Packages.junos-eznc
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.molecule
- python313Packages.netmiko
- python313Packages.netutils
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.robotframework-sshlibrary
- python313Packages.scp
- python313Packages.ttp
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.napalm-ros
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.junos-eznc
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netmiko
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.robotframework-sshlibrary
- python314Packages.scp
- python314Packages.ttp
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-linux`

  :white_check_mark: 55 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- bbot
- ansible-navigator
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- pyinfra
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.ansible-core
- python313Packages.dynaconf
- python313Packages.junos-eznc
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netmiko
- python313Packages.netutils
- python313Packages.molecule
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.robotframework-sshlibrary
- python313Packages.scp
- python313Packages.ttp
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pyinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.junos-eznc
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netmiko
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.robotframework-sshlibrary
- python314Packages.scp
- python314Packages.ttp
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- pyinfra
- python313Packages.pyinfra
- python314Packages.pyinfra

  :white_check_mark: 45 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- bbot
- molecule
- napalm
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.junos-eznc
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netmiko
- python313Packages.netutils
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.robotframework-sshlibrary
- python313Packages.scp
- python313Packages.ttp
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.junos-eznc
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netmiko
- python314Packages.netutils
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.robotframework-sshlibrary
- python314Packages.scp
- python314Packages.ttp
- tft-cli
- ttp
