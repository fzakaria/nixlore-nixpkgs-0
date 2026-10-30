From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttp-templates: 0.6.18 -> 0.6.20
Date: Fri, 30 Oct 2026 15:12:58 +0000
Message-ID: <575201.c6526153515@nixpkgs.nixlore.dev>
In-Reply-To: <575201@nixpkgs.nixlore.dev>
References: <575201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575201#issuecomment-6526153515
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575201`
Commit: [`9210b973932457055e21d1054865022c14b47215`](https://github.com/NixOS/nixpkgs/commit/9210b973932457055e21d1054865022c14b47215) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9210b973932457055e21d1054865022c14b47215..pull/575201/head))
Merge: [`14e02f86fc3e5175101e5412fb2e6c35aa9e9d0c`](https://github.com/NixOS/nixpkgs/commit/14e02f86fc3e5175101e5412fb2e6c35aa9e9d0c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41074580924/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/472b3zwwzg2vqsrmn66j9dbdi49kv6sh-python3.14-ttp-0.10.1-dist \
  /nix/store/25qlm2bcxm58wj4dm51y1kmks7w3hm1j-tft-cli-0.0.38 \
  /nix/store/nk5d6n7pkyjiikk2mqwja7qg3zaqxmr8-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/33dijq5iijrahvi6g437805fhaqhglgj-python3.14-pytest-ansible-26.6.0 \
  /nix/store/ycwfvdy18pyn1hkly36vgmifsvlfb9xw-python3.13-napalm-5.1.0 \
  /nix/store/w1278raxb8ylpcsxfis1infj6jzji144-python3.14-napalm-procurve-0.7.0 \
  /nix/store/kzg5k7589vvhhpbkk9d3p7k4cpw980pl-python3.14-napalm-5.1.0 \
  /nix/store/xzbn31plj3c8r3pgncpp31wcyi7c939c-python3.14-ansible-core-2.21.5 \
  /nix/store/wsjwh4wia4s46bac9bf6cawjkpm3nf00-python3.14-ansible-14.4.0-dist \
  /nix/store/igvjwrc93cs29fhfai9xl53cmvxkpnm8-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/3zyx98skylf1jh3bfwz2773q87yqcbsj-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/za6dh2hi3sccwq0gydxx73bsc38pg2k1-python3.14-ansible-compat-26.10.0 \
  /nix/store/a28wv18fghzkaqh9vf56df89z23y4vz6-tft-cli-0.0.38-dist \
  /nix/store/35pgwpadk1g1ka380s69phss1y4bvgk0-python3.14-molecule-26.8.0-dist \
  /nix/store/vkvwdn1hbk3rx33ap1fgay0gscx68qd2-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/qzq7bvr2aa92a99yn2vmqrmszzrzm0ws-python3.13-ansible-14.4.0-dist \
  /nix/store/vrm7ch9m87hwidjj0n8zxm3b7ws5na2w-python3.14-dynaconf-3.2.13-dist \
  /nix/store/qk4xb7gkdlqwvapvrxcyscwa1klhnl05-python3.13-napalm-ros-1.2.6 \
  /nix/store/9zg6g6j7msxqig25xdcw9k29a81pm2dm-python3.13-pyinfra-3.9.2 \
  /nix/store/fxi87fvw0px252gpb34gymqk2sq1h3xc-ansible-lint-25.8.2-dist \
  /nix/store/8c94ibl9khqq9sz5f5vl86zi6r2wxgc8-python3.14-pyinfra-3.9.2 \
  /nix/store/4c0il30z8f5j1x0ybkb0k7y1zzprmwcc-python3.14-pyinfra-3.9.2-dist \
  /nix/store/yrbic6k7cqqvhnhj9772pccsv8s6z0ib-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/xbr4vfs8y9fbv1769y179ncd7f9xs80a-python3.14-molecule-26.8.0-dist \
  /nix/store/pzm90cz5kbg7rxmnzqc10vx227n19643-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/gi8c4g7gzyy38mq25p3yr390iy3b6rab-python3.14-ansible-core-2.21.5-dist \
  /nix/store/y87dzmmbc18cx4llxgp1v1inr7fd0wr5-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/p08q2iplccsm18637sprhavyfif0m4d8-python3.13-pytest-ansible-26.6.0 \
  /nix/store/bxkqjc6zzdgvwjmld660ziszblifxkj5-python3.13-ansible-kernel-1.0.0 \
  /nix/store/xr3sabm1iwm2w8cq6dg56w9j2mxzv2ic-python3.13-dynaconf-3.2.13-dist \
  /nix/store/ffgzq542jq12z3ihi8h49llk6smnn4xi-python3.14-ansible-core-2.21.5-dist \
  /nix/store/pd0cpg8p5pqnd72vbass29gz2xzhhdy0-python3.14-ttp-0.10.1 \
  /nix/store/jzzpiql3npfwk2kl3k3mfbh7xvr63m7x-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/vldpypqp8rjj1v55gq1vjl29cgfprdny-python3.14-napalm-5.1.0 \
  /nix/store/fsidiqk7kj8izl1ik5c9da342ayg1ad1-python3.14-pyinfra-3.9.2 \
  /nix/store/qdcm3fk9xdmdgq156skci9m673rmwdc1-python3.14-napalm-5.1.0-dist \
  /nix/store/cb6px0hahxlbqjlp2is5a6s4c0z6njin-ansible-doctor-8.4.3-dist \
  /nix/store/nlww4z9946p1j4sfl98983qjiknink4g-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/nq0nfc6s36fzq3jsiqbmqr5369s2ql5m-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/06zqf3fmqwris9biljyqjd4xf4qyn0vl-python3.14-ansible-runner-2.4.3 \
  /nix/store/yj1nr1vknmx3hnmb2kzrxfkwsnap5h1c-ansible-lint-25.8.2 \
  /nix/store/hinw5hwc1915dcm7535j4bir218lrsc7-python3.14-netbox-facts-0.1.1 \
  /nix/store/1c738dpya74d7rgh7cinq97w05b0yx9n-python3.14-ttp-templates-0.6.20-dist \
  /nix/store/3xhjpyp7d4w862wa0zhdjd5z8cw5kipw-python3.13-ansible-core-2.21.5 \
  /nix/store/nnbvk71l2g4h18vf53li2pzcifxxa6bk-bbot-3.0.2 \
  /nix/store/c4gz0yq9xmny57ms9yq15a55ijcvfg93-python3.13-dynaconf-3.2.13 \
  /nix/store/6pmnj1s68kz61dnqjczm585v8j9iyn8r-python3.13-ttp-0.10.1 \
  /nix/store/g02jv2y9dkimd9yy4x9qaczlgbqv905w-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/yck5ab6znxva84zmfmgmwj4zyscqj3ac-python3.13-ansible-14.4.0 \
  /nix/store/qh60ry61kirmlzalpamwgaqbx4iq97lw-python3.13-ttp-0.10.1-dist \
  /nix/store/xg7wz2gphr6i3pvcylz2a66fnxzfx1is-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/6pmdllxd39lnlh2f69xz6f7f5nla5hlb-python3.14-ttp-templates-0.6.20 \
  /nix/store/qfp64vh5wfd6kl48kvm2sf8k0qdgbr1f-python3.14-molecule-26.8.0 \
  /nix/store/gdfvn6lb672p6awnrm7mb4wdk7vrcsb8-python3.13-ttp-templates-0.6.20-dist \
  /nix/store/4kj0jz0gig3sil6fafa09kw35ij6nj2h-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/qy1y5iif4p5xf14q3jv68p96aw2zivdb-python3.13-ansible-vault-4.1.0 \
  /nix/store/p0dmky7222shfb2mswv387rcl3ki3mb7-python3.14-molecule-26.8.0 \
  /nix/store/nhby21ygqnm47hzgj1dzj69iqbj085sa-ansible-doctor-8.4.3 \
  /nix/store/npi4hric5jbw2mk1dbx5pvxza37hh47w-python3.14-ansible-14.4.0 \
  /nix/store/0y764g5dr631bfc0dl9zfyz474igzlab-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/6aflnydgvq140rfwy969lnf4lqfyrxj1-python3.13-molecule-26.8.0-dist \
  /nix/store/pzx2rmvfwwd7ip94nyjw7b0a5pkvggz1-ansible-navigator-26.10.0 \
  /nix/store/iqis3h4xq4iiym5a0d5jzcdwcs4xccvz-python3.13-napalm-5.1.0-dist \
  /nix/store/s1474pvriky2vcqhmxyjdrjl44azjfz5-python3.13-molecule-26.8.0 \
  /nix/store/cs11gchbbsrpjgf56l7h2jg5gzr0l72w-python3.14-netutils-1.19.2-dist \
  /nix/store/ip5n50ydaw6kk1y2c7hj15l5lg8z259v-python3.14-pyinfra-3.9.2-dist \
  /nix/store/df4yb0r8bs5ha07ljkkx1ixh0ir1dlbf-python3.14-napalm-5.1.0-dist \
  /nix/store/rvb5qplrw98c0247imdr1y79ng6wjcxf-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/aww6a5am1bdkr8s66v1y4ycqf4nmwz70-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/3zlchr2424ahhzmn6x3n637kzfm0r34r-python3.13-ansible-compat-26.10.0 \
  /nix/store/2rf0ggydxpf0mrdpdbn7p8sj8i3zx4ra-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/mkd45d2djfzxyjd201icvikqx4838gaw-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/2f40arlngygxm78z16sa1xcmdqzjgqpv-python3.13-pyinfra-3.9.2-dist \
  /nix/store/0byhhhcb1ps0wmg7x9wh9abw77l7lavw-peering-manager-1.10.4 \
  /nix/store/k41ir285qbpqdmnq8j7ydr7wbf01pg2d-scap-security-guide-0.1.82 \
  /nix/store/gan107mp4a2m49ywk91n7d3iwi94vd1i-python3.13-ansible-core-2.21.5-dist \
  /nix/store/n8xxchwpxlz2wqyyygyg52pybz8xj6h0-python3.14-ansible-vault-4.1.0 \
  /nix/store/i0kslrkx5k2w1kmkx30j68pqk1fkws2s-bbot-3.0.2-dist \
  /nix/store/43760i3p84dil97im8bjxqh64qqz0mg6-python3.14-dynaconf-3.2.13 \
  /nix/store/wy05hf6rfy5npxd22mia315xamp4aivy-python3.14-ansible-kernel-1.0.0 \
  /nix/store/g26ipcn6bibh7b7pmzp2gs9y1i8n7kpr-python3.13-netutils-1.19.2 \
  /nix/store/qvcdl18cyprxk2sg3ghw0mlryg45ay4d-python3.13-netutils-1.19.2-dist \
  /nix/store/mags3bvi033rhnfbx04qcksi78rjj8wl-python3.13-ansible-runner-2.4.3 \
  /nix/store/daf5f114xq7x2fbiyjmah1zvncsbxvpv-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/yv5522fzllw6c7yf6110lym611vgbw8v-python3.14-netutils-1.19.2 \
  /nix/store/x4llnsx1xcym62c2nr4kagfv44nrap4c-python3.14-napalm-ros-1.2.6 \
  /nix/store/x0bzcr59bqj78hzlbx42mcpmm86lxxp0-python3.13-ttp-templates-0.6.20 \
  /nix/store/c7qaq5apvx0nnb97swzlrb7c8v5yix4p-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/nb39w3v49dvha3qf9knibp5j046j76hp-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/hh8yxd0ym3sxs3m86nc7sm5wqq0cn2lq-python3.13-napalm-procurve-0.7.0 \
  /nix/store/r8qpc8bmadyl9fjf71z8dp5glwd3s038-python3.14-ttp-0.10.1 \
  /nix/store/938iqb7bapk8sfh13xki74gq5rj94nyz-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/wbiq9ng4lv38va274g03q4xjrbcjhqwj-python3.14-ansible-core-2.21.5 \
  /nix/store/3xj8ykyfi1vyjvg5ir90fj7z63gwdspm-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/pw4vigw223lszswz6209q5z5l83rwdvs-python3.14-ttp-0.10.1-dist \
  /nix/store/901hvwi3ckdga0nmmbxiqqlwhgg55zv3-ansible-navigator-26.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/60fgas2589n46ivn617w8y2avn34gfha-python3.14-napalm-5.1.0-dist \
  /nix/store/asr3vkrjkp3bad3kzl3a1466c8n8l0n8-python3.14-ttp-0.10.1-dist \
  /nix/store/2dnrma2hxam9aj4fnq7grrh3ff5513i3-python3.14-ttp-0.10.1 \
  /nix/store/mklsgq78jyknifjirzw98b24h5qyv7wj-python3.13-pytest-ansible-26.6.0 \
  /nix/store/r8kg4078nmck9cnrzq007j2hnbnpf8s3-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/z9bc5nafjjlak2ychpkxr3v7sk1ifc3g-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/f6ggi4vq3p2y2i0qk9nn5lidz960dbh1-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/alsa3f7x69lriwzjg1yhnvwpy4kw4lwd-python3.14-napalm-5.1.0 \
  /nix/store/kkd0fw17aj43qp6angp761lv05bkxhhn-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/j0k615rgrh280153qahxn2fk5pkdz9gq-tft-cli-0.0.38 \
  /nix/store/15wf8r8jbghlwczbpbnskq7v2n506s9g-python3.14-ansible-core-2.21.5 \
  /nix/store/jbsds8iwz5aghzk9abwvi6h9q0vn4j2l-python3.13-dynaconf-3.2.13-dist \
  /nix/store/97frw6ixp6aaah67mpjjxkd3nqd77zip-bbot-3.0.2-dist \
  /nix/store/hdarbvmwa6vvk4xzczzbpy7pa7vqr1sb-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/f3cblqxvlfiszw906ch31dilp172v31s-python3.14-napalm-5.1.0 \
  /nix/store/ln04dzfmpw807l5brqhigpxkpbh676yz-python3.13-ansible-14.4.0 \
  /nix/store/bx9zzla0ni2d3lvjjy7ip3qzm77p807l-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/71af3s1faws8b1k7bp87659q4cwq72wg-python3.14-ansible-core-2.21.5-dist \
  /nix/store/vrqv2b3plgxvw196mxk063mn53crm85w-ansible-doctor-8.4.3-dist \
  /nix/store/farb942kib0d951gsq46rircssy9krjz-python3.14-ttp-0.10.1 \
  /nix/store/hb5fcjvjml4bgb6zsl5f53lqkmbsg19x-python3.13-napalm-procurve-0.7.0 \
  /nix/store/r8gwg79dxzrv8mp97873cshy6i1zci23-python3.14-napalm-5.1.0-dist \
  /nix/store/a9fmnmc122qca18rsmz9b7hgvm56a72a-python3.13-ansible-kernel-1.0.0 \
  /nix/store/5gq85spmvsgzrhrjxyjkm7yyrmb30b0z-python3.13-molecule-26.8.0-dist \
  /nix/store/fnf3pb6xxm9x2wzw5w36nwpszgy2zk5c-python3.14-molecule-26.8.0 \
  /nix/store/z11rmlip8pf4vwplc02dhpdw0y4p67az-python3.14-ansible-compat-26.10.0 \
  /nix/store/bci07np8xk1xqffn7lw2hwqkh8kxc4ki-python3.14-ttp-templates-0.6.20-dist \
  /nix/store/f55z1hj4lnk73px31yi476y7khqyh31f-python3.14-pyinfra-3.9.2 \
  /nix/store/qisb936sklkh2hd7kdbb73zmdzxaf15j-python3.13-ttp-templates-0.6.20-dist \
  /nix/store/bgybczdwnj45c88p22mb0hdyclwq60f8-python3.14-ansible-core-2.21.5 \
  /nix/store/yad8plnfcqmp534di1d6y5djrsll1c7p-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/x4sjk7dhqhpxx4r5z6p4zn61dsdzzi90-python3.14-netutils-1.19.2-dist \
  /nix/store/yabm1ajfpg7bbpczxwrksf8hp3kp1bqb-python3.13-netutils-1.19.2 \
  /nix/store/gs2fikkwqyvcb2j2qa076z56j667hvy4-ansible-navigator-26.10.0-dist \
  /nix/store/h94ln0j9rm6izcrwdknpmd5zprsvk6i5-python3.14-molecule-26.8.0-dist \
  /nix/store/i1m5a29ss97788gz1i6q0bqjfa8f4ypx-python3.13-netutils-1.19.2-dist \
  /nix/store/g3s8psmp94l4lqaik9g28mmxsblzknhb-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/766sadahmal2mv4k15mc1im0cy7y182h-ansible-doctor-8.4.3 \
  /nix/store/in0dgcnk0rp6zjljc49rpz2ypjjaqssf-python3.13-molecule-26.8.0 \
  /nix/store/dg4dir7kb6mrn28adz8w96zjmxx0x8dv-python3.13-napalm-ros-1.2.6 \
  /nix/store/kyd90a9fpgixcvi1r1l2bhzglapraraz-ansible-lint-25.8.2-dist \
  /nix/store/v3vb9kipqwqzi82m32l0329dzdz34caq-python3.14-ansible-14.4.0-dist \
  /nix/store/xc2683a82h882gir7m6f1bfqbjifndqj-python3.14-ansible-core-2.21.5-dist \
  /nix/store/ndy1bscq1hnnsd7543hx42lssknbj294-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/7spqm298yq2jc86r8hna762z7nlyjd8l-python3.13-pyinfra-3.9.2 \
  /nix/store/dslbj4djrbx86q0274rbrmsc28lzlk7w-python3.14-napalm-ros-1.2.6 \
  /nix/store/m3c8cwklsah96kvq23vkc311fd40gzqh-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/gs75fi5fp83qj49rlbx1yv5vhzy21aqq-tft-cli-0.0.38-dist \
  /nix/store/spr6kn6073ndkq6082rwzcv3j2caqp1a-bbot-3.0.2 \
  /nix/store/gmfsi7pigr1j6bjgc7nnv6cq5zhdhxyk-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/wy7jm56251rw5rwk6v6l18jyaawzynhm-python3.14-ansible-14.4.0 \
  /nix/store/aj3ylhwqcj6s43zr7g2s4v2rmj71zdnj-python3.14-ansible-kernel-1.0.0 \
  /nix/store/q2ggb0cmjvda8hl32vpv1g3gaj6c9nhf-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/6bs8y5k2lk4i8djwwadi44hq6m1i6gf8-python3.14-dynaconf-3.2.13 \
  /nix/store/g7g7qc3a1ikz3d8jc3axf7p62if8pxz7-python3.13-napalm-5.1.0 \
  /nix/store/16kdbm3szcq7x323yazqaj7y8b1fji3h-python3.14-netutils-1.19.2 \
  /nix/store/wyv8axxd2myx0bfvp1iiw71nl2z7wxka-python3.13-ansible-vault-4.1.0 \
  /nix/store/lsfp5jqy4cddxvhndks0z969qx3xkyyp-ansible-lint-25.8.2 \
  /nix/store/4sy8a5wzfab6cvn88qgv8m671cxann4z-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/bpa5ayfvg3qsvx5a4w05jck7jgqzx473-python3.13-dynaconf-3.2.13 \
  /nix/store/2iyia1hicrg7a50cv09j721ihhpw6ydh-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/vxkfgr4x4c8nwq3skqhd3519hswwhs2v-python3.14-ansible-vault-4.1.0 \
  /nix/store/vlaw84z94z5gy50kxs050g12hxk3b9hf-python3.14-ansible-runner-2.4.3 \
  /nix/store/smanivlakqpqq0d0ppmgs53l9cdzi67g-python3.14-pytest-ansible-26.6.0 \
  /nix/store/hxvb9dfnk8lmhvxfkys4bm2v3l25m68v-python3.13-ttp-0.10.1 \
  /nix/store/9x8rn1g5qrqya9zzgn8vf3sz4fdv2ivn-python3.14-ttp-0.10.1-dist \
  /nix/store/djd58yc8myiqffsk7y9brpzfyp1whixd-python3.13-ansible-compat-26.10.0 \
  /nix/store/41a9p25zh2v5p24hlcsjph56372f7lhy-scap-security-guide-0.1.82 \
  /nix/store/ldb160851nqf9hrppvkbzsph50wh15is-python3.13-ttp-templates-0.6.20 \
  /nix/store/1gh5x9m2x8gqz0ifyjsinqa6877x5ga2-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/0j2rvxcahavnssc4hgx0m516av1kf0z3-python3.14-netbox-facts-0.1.1 \
  /nix/store/x5vnv7m6ng060xxyzwzf33msxf5dqz18-peering-manager-1.10.4 \
  /nix/store/cckip158llbsapjh05hgv13jijsi3fd9-python3.14-pyinfra-3.9.2-dist \
  /nix/store/21hk1dg781sc95qxzx3p2ybizfdbrbqj-python3.13-ttp-0.10.1-dist \
  /nix/store/zmcrdv0nricfwxzwv1hi8qd9s1lgfd4c-python3.14-molecule-26.8.0 \
  /nix/store/mp78yw0638bd5qbys838ssl2j0xnqd5a-ansible-navigator-26.10.0 \
  /nix/store/z9a3qhiph7vrhhyyj7y988a82qakvadw-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/5f5c5d6z1a3dr8dcp10x49hbk6h8842y-python3.13-pyinfra-3.9.2-dist \
  /nix/store/0g000fvarn9avklk84bsac2zn9dlbnql-python3.14-napalm-procurve-0.7.0 \
  /nix/store/6qmgl5j4c0hd0gzxf5ggf0lpn02davah-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/iz5j8pg6s5g5d0a3h26l0xqpd9x4x3dc-python3.14-dynaconf-3.2.13-dist \
  /nix/store/q81dp5kpii9mx13qw60hpqzsi8frxkba-python3.13-napalm-5.1.0-dist \
  /nix/store/fv93x8pdic83khf05yanwv6kzb1aqqjz-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/fk4far4pc7039k0ppnlx93h5w7dp8n79-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/dw7283iy57kcx75ms9zl951qdn5znwzh-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/klxygxdwn1xzb3r4p69i4rslh0gr5pd6-python3.14-molecule-26.8.0-dist \
  /nix/store/kifyck5lqssvgm641x71brf1msy4kvnr-python3.14-pyinfra-3.9.2-dist \
  /nix/store/5jwyjh33py9jjb7lvrddl2ycsklh28ib-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/sp90dx4wf64g91i6gg4rn3c5rp1l6di8-python3.13-ansible-core-2.21.5-dist \
  /nix/store/i2mbr0n4pqw4qcnsp6kpgbj3hmj06yvn-python3.13-ansible-core-2.21.5 \
  /nix/store/lnh0pyn12d45fll5a2ycvn52353kplgb-python3.14-ttp-templates-0.6.20 \
  /nix/store/yqsbsax5m1v19w80lfadvhvjwmfni85c-python3.13-ansible-runner-2.4.3 \
  /nix/store/9riq7rl2h8gc63b79242i5d0396aahp1-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/n9sc3j8n247551by8jryjgdry9q4imm4-python3.14-pyinfra-3.9.2 \
  /nix/store/i0yh7d0abhhqslrzysy01w1yvav0vywq-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/w887vnr3145xm1r7k2xka4c549lc885d-python3.13-ansible-14.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfjhmyy5pjy1jcbfycgpzbzsz042bdwm-python3.14-molecule-26.8.0 \
  /nix/store/826xrjh4ha3211g4ydi9cj7rjl680ww7-tft-cli-0.0.38 \
  /nix/store/13jmf0flm0rlcq5vn4pjs7sdhyc775dk-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/khcip7hwdwfb7yy9vyjfqaz4prci4d40-python3.14-ansible-compat-26.10.0-dist \
  /nix/store/pwxql6hb124ygm1jccx4a5syafz5xgyk-python3.14-napalm-5.1.0 \
  /nix/store/n6qcr4xx5kigl0vpah7mwx98szffpf7g-python3.14-ansible-14.4.0-dist \
  /nix/store/cm7ahkdh5911li1rgzldjlxii62ifknn-python3.14-ansible-core-2.21.5 \
  /nix/store/sff6bkx4y3j769n7ybjx1l2s8zsj5iic-python3.14-dynaconf-3.2.13-dist \
  /nix/store/zcl0lbmac8g24chw8k3sydswfvi7l7a8-python3.13-dynaconf-3.2.13-dist \
  /nix/store/p33kjpdvx8h5kwbdvx9hbnkg8dg8w7kj-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/dcvgzpawjm0psk8xalshbhrbdc7ksbmj-ansible-lint-25.8.2 \
  /nix/store/ng2zjyi7pyk5g8a03g4vg0g6cdxxh45b-python3.14-napalm-procurve-0.7.0 \
  /nix/store/s9l8p0z0x8q9ig0mljkrsz6w9ygpair4-python3.14-napalm-5.1.0 \
  /nix/store/xgy3xxdac2bvxkq78ca3s3mdlrj79974-python3.14-molecule-26.8.0-dist \
  /nix/store/brr00f4g3q5ymyq0m0266ivf8pswrhf5-python3.14-netutils-1.19.2-dist \
  /nix/store/gb9g0r6v6ms5wx7qm8vlrahr1ff16wvz-python3.13-netutils-1.19.2-dist \
  /nix/store/xc6bnx5x916775ppqjalsg66dxq9f7l8-python3.14-dynaconf-3.2.13 \
  /nix/store/mhz8wzvn6awg41qrw568m7qwkshxn64s-python3.14-ttp-0.10.1-dist \
  /nix/store/qlbvvl8c61bbfmqjdd1syl2wj0arrk2l-python3.14-molecule-26.8.0-dist \
  /nix/store/0pgxi74x2idggfkarzijv0272v01g1ym-python3.13-molecule-26.8.0-dist \
  /nix/store/rf5kz6cnlws05jad6cxjfbkfskar4n9d-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/cfasg2k2rbp4xr5kd1dlar9yshiscw4s-python3.13-napalm-5.1.0 \
  /nix/store/ar3pc8znkagb0n6sq3z1bazj2myfpbwj-python3.13-ttp-0.10.1-dist \
  /nix/store/1k4fyaj5hqnp6dw6jhqlvrwmz47767qb-python3.13-napalm-procurve-0.7.0 \
  /nix/store/kamja24879mfmv1wlcw7n9zfr7s5kv3x-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/26hk62p43rxlwkbh0igwkaqnsrsmmwcw-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/ajpjqdbfwx8hsw1f41g59x4h49nnync2-python3.13-netutils-1.19.2 \
  /nix/store/d7q8vzxysvqki5fvpkkm4cx06zvrscaz-tft-cli-0.0.38-dist \
  /nix/store/rg9m6yvv25z2jgp6395z992dgmza3vky-python3.13-ttp-0.10.1 \
  /nix/store/l8nflqxgrnyrqd4i5nvqmryhhv6zw6hc-python3.13-ansible-core-2.21.5-dist \
  /nix/store/93yx9ny20x0z6kdhnh5cn8pr1xsxx6pb-python3.14-molecule-26.8.0 \
  /nix/store/rz5c4nnlw5f8lnb9fhhnqx388d1cm5m0-python3.14-ansible-vault-4.1.0 \
  /nix/store/qi055bi64sd13rs6yhaqv6xd3rq16vfc-python3.14-napalm-5.1.0-dist \
  /nix/store/x6wgm997lzx5xmgl8lwbynkl5z0bvz74-python3.13-ansible-vault-4.1.0 \
  /nix/store/z5sxlfl5bwkjp2xbcsm55d6vmrhcb80m-python3.13-molecule-26.8.0 \
  /nix/store/0hann4d6gnyi585frl0kdk3nrnxh2mbx-ansible-doctor-8.4.3 \
  /nix/store/3sfb4yf5fc6gz22d2y1z7qyfkh5zhlfh-python3.14-ttp-templates-0.6.20 \
  /nix/store/maajyq57jq6r8s2s3fbkfrwf5svg844j-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/324ivwh5dvj2xvs5b1dj6vjvnsj75ak6-python3.13-ansible-compat-26.10.0-dist \
  /nix/store/wwdrgqdr6gryqlpws15qam6l3ksv9fxx-python3.14-ttp-0.10.1 \
  /nix/store/pi4d6vkfkm4yk6dawavx4gcvm9madqsc-python3.13-ttp-templates-0.6.20 \
  /nix/store/v6cvxkhs9k2s0j02mkgjm0w0id1xv03d-python3.13-ansible-14.4.0 \
  /nix/store/hv0zzls4l8x376qpy06gfbgrcm2mx9kr-python3.14-ttp-0.10.1-dist \
  /nix/store/ahgg2cgpnw60m5a8is9jis6fbncpjd54-python3.13-ansible-compat-26.10.0 \
  /nix/store/7w75qm0y9yqnilmkw13l5vcxfibhi8n1-python3.14-ttp-templates-0.6.20-dist \
  /nix/store/58w86ias5gvgsy8qr49y4m3v9hzrvshx-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/88xl6hp3s4k47yawn5ak01nqacz8j789-python3.14-netutils-1.19.2 \
  /nix/store/p7skrbkab5wmbs1y5fgi92zsrfqyhy00-python3.14-ttp-0.10.1 \
  /nix/store/27vxkqzl6f4bqs5grsmyzp0f6r56qsd9-python3.13-ansible-14.4.0-dist \
  /nix/store/9s1zfpxf580fyx4vsj2p1ci45y5m1ybl-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/51l45ryqh7gcyw1z7nyg0fi0p8h9r1ii-ansible-lint-25.8.2-dist \
  /nix/store/idy0dix4dhfc8zk051ji677s1j1giav2-python3.14-ansible-compat-26.10.0 \
  /nix/store/sijm29p4dp144pzrj3l6g8d5pz1xfsd2-python3.13-napalm-5.1.0-dist \
  /nix/store/7zsw98bzmx94mf5wzj6rxm3mqyi2dbsv-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/3r20r74mf8pwbb5cr7k8kmvbam7ncabb-python3.13-ttp-templates-0.6.20-dist \
  /nix/store/fnkvb85vcd02xca00b7yg0ygbvxwm7mm-python3.14-ansible-core-2.21.5 \
  /nix/store/l2jzw5cvgn0lnlj6ngwz5zia52wcwk2b-python3.14-napalm-5.1.0-dist \
  /nix/store/ffvfv6a58rzrmdbpbiadr5ziw8a223yj-python3.13-ansible-core-2.21.5 \
  /nix/store/k75zzxsrgi24wr3yfvwgppa9c5m8g265-python3.13-pytest-ansible-26.6.0 \
  /nix/store/8dysb15f3wq4i7jv897il1qx2m5s87a5-python3.14-ansible-core-2.21.5-dist \
  /nix/store/ws58j0p37r7yw45fpb2lnibdkfscvm2m-ansible-doctor-8.4.3-dist \
  /nix/store/8r9s011rxwp6x24pnwfpaqgr7v8dy457-python3.14-pytest-ansible-26.6.0 \
  /nix/store/g2vgqgma38wqnx9wrgc9cwspqzw1f7sv-python3.13-dynaconf-3.2.13 \
  /nix/store/rbizhlbaad314ba0y5plh7gkkav60vhy-python3.14-ansible-core-2.21.5-dist \
  /nix/store/8s2lngw60k43syalcfwy32ivm4csvdk6-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/m8q96d5nqxm4gzim0k2fpnwczhdzss46-python3.14-ansible-14.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 49 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- bbot
- napalm
- ansible-navigator
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- pyinfra
- netboxPlugins.netbox-config-backup
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.ansible-compat
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.napalm-hp-procurve
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pyinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- scap-security-guide
- tft-cli
- ttp
- python313Packages.ansible-kernel
- python314Packages.ansible-kernel

---
### `aarch64-linux`

  :white_check_mark: 49 packages built:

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
- python313Packages.ansible-core
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.ansible-compat
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.dynaconf
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pyinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- python314Packages.ansible-kernel
- tft-cli
- ttp
- scap-security-guide
- python313Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- ansible-navigator
- bbot
- pyinfra
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.pyinfra
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.pyinfra

  :white_check_mark: 33 packages built:

- ansible
- ansible-doctor
- ansible-lint
- molecule
- napalm
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netutils
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netutils
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- tft-cli
- ttp
