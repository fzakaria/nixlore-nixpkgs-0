From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon: 0.21.1 -> 0.21.3
Date: Thu, 22 Oct 2026 18:51:14 +0000
Message-ID: <562436.c6348692674@nixpkgs.nixlore.dev>
In-Reply-To: <562436@nixpkgs.nixlore.dev>
References: <562436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562436#issuecomment-6348692674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562436`
Commit: [`25b92d0d89afb8631520a338219a7c806dd70e4c`](https://github.com/NixOS/nixpkgs/commit/25b92d0d89afb8631520a338219a7c806dd70e4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25b92d0d89afb8631520a338219a7c806dd70e4c..pull/562436/head))
Merge: [`7c86bc155ecf6a85bc3ef270600bc85eed9ddc4d`](https://github.com/NixOS/nixpkgs/commit/7c86bc155ecf6a85bc3ef270600bc85eed9ddc4d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39834288290/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4xs54n709lpvzagl9s4grvz1c5k5pn0-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/gzm3fdnkspd6sfq9wp687sjvg0szyvy9-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/icymhan0iih0wfvwg1vpgf72gjvkkj6w-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/hj4rc3lmj8cv6r8dq9v0k0qcaqyf4bnq-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/hwq7v2dai4kj72mnp925d4ilgdrs0b7d-python3.14-colcon-notification-0.3.3 \
  /nix/store/pbimy8pih9r975yq86wkkyv3ahnjvlj8-python3.13-colcon-devtools-0.3.0 \
  /nix/store/983l1h8mfv0gi6288iqd7d6hlg8scppi-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/7784p5nhz2bq6lw4j3r9xs6f5dymqiv2-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/37dbigv9vpqmbk1lflnl2jhsjk9m089w-python3.13-colcon-package-information-0.4.1 \
  /nix/store/qadf7bb0bx25iv32y37ispzxxwikr5aj-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/ic9y60mnj2dfy85ziqh60s649i4mmhq4-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/jlkdc7a1qm8h7pisr43zfd7lm09q0jh8-python3.13-colcon-notification-0.3.3-dist \
  /nix/store/g8lj290qhkzly80gddaysyl44fqb62yp-python3.14-colcon-bash-0.5.0-dist \
  /nix/store/96278jx4n30wh3rsjx70jn09xn167hhh-python3.14-colcon-output-0.2.15 \
  /nix/store/8nn8rl1zn03lgg4pz85rqnghznxllr29-python3.13-colcon-mixin-0.3.2-dist \
  /nix/store/3wysv9yh549cka981z6a1ncl4arswmd2-python3.14-colcon-notification-0.3.3-dist \
  /nix/store/yygh77p99yik5yxrck0h905qxbck2wgp-python3.14-colcon-package-information-0.4.1 \
  /nix/store/vcr3l0r153wd4djca10il2947ifiydpr-python3.13-colcon-bash-0.5.0-dist \
  /nix/store/py8fgn2la7saxzsyncl8p2a54k5b9rl2-python3.13-colcon-mixin-0.3.2 \
  /nix/store/iqnq08avczrvbxs2aayxj946g43vnwjh-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/z6306lbv2w28yrc0vcff0zn380162w2d-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/h2jwvzy6qchic7w441vnxjpdcqlqsfn6-python3.14-colcon-cargo-0.2.0-dist \
  /nix/store/nc5dg3glf2882xcgc1yv6dzp5yn7cg5b-python3.14-colcon-core-0.21.3 \
  /nix/store/v0rvlz050p7xqvy8rx1rfypyx0wvznpn-python3.14-colcon-output-0.2.15-dist \
  /nix/store/ffj1z19i1q93z3brshg4f8ks6qhcdgpz-python3.13-colcon-notification-0.3.3 \
  /nix/store/l0hm1gvy5ayjz3x8a1c9rmx4cxdf3gfd-python3.14-colcon-core-0.21.3-dist \
  /nix/store/4xdqqmpi3prbjfx29f4csh1gvkyfl3q2-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/h6r451q7jsxr5akabdgw843mclvc6snw-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/yxh9hhy4jkgcs3lv3gfp95pskz24yang-python3.13-colcon-package-information-0.4.1-dist \
  /nix/store/daai05khq8qkjjksbw8l3sza38v79kp9-python3.14-colcon-ed-0.3.0-dist \
  /nix/store/kh2zwr1d4p653clgav3yrq870xnwws2q-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/vlxlcvjki7hmh00nlnzh0jqxjgyqn2zh-python3.13-colcon-zsh-0.5.0 \
  /nix/store/cd0n8izhxbvjk6d25i74s6b9apxcmlsy-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/pqn7zwkfcbvn5n586lbbzjz8myzgja4n-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/xzj426zb60xvzf5jfrjhnjk1xz97phpk-python3.14-colcon-devtools-0.3.0 \
  /nix/store/bwbjng4xs82rhdr2mw2jglapj7a8q41y-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/lg1rlxj2ndi0agacxgh1sbrq0yckpigf-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/fpd2x7jwfmv8sdqxklhvsvhf72vbgjia-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/2dn79x5xrmy4wcmdrq601n77wwanh3bz-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/1m4ivibk2c05f52yw0sdnbs9mcas4538-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/w5anc8gvvfw7zipdcgaj3amwbxh988ks-python3.14-colcon-defaults-0.2.9 \
  /nix/store/y9f8y2jdqzg04crxn7qk9hhrllz2azmh-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/sws44gh9bwbcy0r3ircln1zfqs62ad5r-python3.13-colcon-library-path-0.2.1 \
  /nix/store/w6zap0xrrq4r0xxx6s77lmsqp6wwhxa7-python3.13-colcon-ed-0.3.0-dist \
  /nix/store/ldp5sv9jjrfq5r1lvfqsis8211fncimg-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/1i8vcwv7g5wg8c5w7h0pjylrx9j78avn-python3.14-colcon-mixin-0.3.2 \
  /nix/store/bzjc4b82jrclzjiz8ihf0g7pm9dj101j-python3.14-colcon-cargo-0.2.0 \
  /nix/store/71b9pzlhx0mgyb6mf5mji1vkih4fbaap-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/k453dw9ni3zf5lbpwc3qzbm9609n0mdy-python3.13-colcon-core-0.21.3-dist \
  /nix/store/8vb21wkws4lcqa2ba4cgb5jdkgpfxwh5-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/s6jii1i7fa0ib0alib4x3nrvc75g8zzx-python3.13-colcon-cargo-0.2.0 \
  /nix/store/am0q1hxpbddn3bym3l8hph82n264zqx1-python3.14-colcon-cd-0.2.1 \
  /nix/store/9bpw1j60qlp39ai2sh5y4g8al58jsy42-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/x40i5iyw2j3r061bp1rl0x19dvm52hn3-python3.14-colcon-ed-0.3.0 \
  /nix/store/11nvdcam4naiddblf8pp0qqdqp0zkqg9-python3.13-colcon-test-result-0.3.8 \
  /nix/store/4rn7inabxk9852iv3rfy7lvw751jpz6y-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/s63yl8zx542fi101dzds7951ngn0xfz5-python3.14-colcon-library-path-0.2.1 \
  /nix/store/zdwjnyji1n1rnl9sfjlz11r4h0m6s4ng-python3.13-colcon-defaults-0.2.9 \
  /nix/store/7i6s3s1y1r6v7dw1fq9niv0d37b3nzkp-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/h12b3d1dvan9p9sm0h1qk0636pc2ax14-python3.13-colcon-ed-0.3.0 \
  /nix/store/njjjh39bdc3nkgc8h8mi99qdy5d7af32-python3.14-colcon-metadata-0.2.5 \
  /nix/store/069lj8hml3b78jhvgk55hrfcv2d1nhf9-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/i3j0b9ynfcza6qyz7rlhgra7b2gff4zp-python3.14-colcon-zsh-0.5.0 \
  /nix/store/fb0jr52kjqpbchin2dxqsr1ik9qyfg5v-python3.14-colcon-mixin-0.3.2-dist \
  /nix/store/s1bs0lj6k3i6f0wxpaf5877qjaamjhn8-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/snxmwkzhxhgddmqadw5pjnfp15p7gzy8-python3.14-colcon-package-information-0.4.1-dist \
  /nix/store/cbqbr4xg2h3hmxcqsgmzgdjbfhsblwr7-python3.13-colcon-bash-0.5.0 \
  /nix/store/dkgr9sj2xl1f1hzic01car2ir0fd5f8z-python3.13-colcon-cargo-0.2.0-dist \
  /nix/store/azlw6agybhw1s7xrff00wb2ms29sp45d-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/q4qzqfv0xxls83q2i98cr3g74194av6m-python3.14-colcon-core-0.21.3 \
  /nix/store/fiv6zq554aphlfcwnf2q58pday8hzcmm-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/gm8gkkqnavzggni401rbh4zdi4amwc0w-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/3v18jq5wd4pq5h497mnxg8nwqy9rivld-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/cjxkzn0s6g5s8kf5ksrcxdpx4lw77lnl-python3.13-colcon-cd-0.2.1 \
  /nix/store/9wpnsank0655315hqy75hn04gfg55x1i-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/0lpz6pr5vp3cijjwxw821lgq9j42v07p-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/m8hkalxlhryrz2wcx61i6845ibv62601-python3.14-colcon-core-0.21.3-dist \
  /nix/store/z04kcwsaxznz032nb302iyjd8yhld81d-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/3kqgk47pnhwa2xvk3q2d7anv2yvss1fs-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/xm1v4h2p07ila6a2f0iflpaczkz0b8i4-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/v6iwk4ribqng88sqkh71pzpjlqq1cqjk-python3.13-colcon-metadata-0.2.5 \
  /nix/store/6fhrymxqbncm67hnd0mnx6vcfm03d4f7-python3.13-colcon-output-0.2.15 \
  /nix/store/msm45fjppfcsambakfz85ralwcy4iwwj-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/8ypmmm4637y55grclsmalydml9895w37-python3.14-colcon-test-result-0.3.8 \
  /nix/store/0qbfpsvhqscgpdj00dy587jgp6s375wh-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/c1m33iqpdrwxnaaiv0wdila1xzg5s3ln-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/qzkl0kb45c2j06q4zl293nw18r1v9zlx-python3.13-colcon-core-0.21.3 \
  /nix/store/pznly5dvx16x39a48g24vydwy5q6aa3x-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/z2qypznicfi9m4cq60mayyqsns9a4n7w-python3.13-colcon-output-0.2.15-dist \
  /nix/store/l2s7gk4rz62w9jjkzi4g454rclp11g6j-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/ydp1z6scdnqyvfa6sx3ri416097nwygc-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/5vkgqhwlc0yvaranpzcr0msy1dz6h246-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/y394gmrp72hxk6m00pibfiicm96i6hmj-python3.14-colcon-bash-0.5.0 \
  /nix/store/v1fhvsavrafwp051zhmyk21cjc5fai4m-python3.14-colcon-parallel-executor-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqa3m0srrncgwcg543p1ji0xmhzkgs8y-python3.14-colcon-mixin-0.3.2 \
  /nix/store/201ffw9v2fhpig9ikadwi69k8i4q3pxb-python3.14-colcon-ed-0.3.0 \
  /nix/store/hajv8sj5dixmmfchqdp9mv295js4dnri-python3.14-colcon-mixin-0.3.2-dist \
  /nix/store/q6zh4fjhiw87dvzapjbqar1gfx100qf7-python3.13-colcon-output-0.2.15 \
  /nix/store/p8bdvzrihzqq0b9qkgsdr7iinxqaq8ci-python3.13-colcon-ed-0.3.0 \
  /nix/store/2yq47kkqzjfj3zacsk503agqy6xlwsks-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/2iy6424vp42b90gmhjmv5ja3mkq7jjb6-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/67czm8bb7ddkbfcawn8s8g6cqs1zv1g1-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/mwsbpqnfyjbxcldbsji4k94hjs96fgql-python3.13-colcon-mixin-0.3.2 \
  /nix/store/yd9b6jr71xw1qs5gzclsl5ynvpai939p-python3.13-colcon-cargo-0.2.0 \
  /nix/store/5pvbw25rliq4vvb9vkygvx96c2vyvmhb-python3.13-colcon-mixin-0.3.2-dist \
  /nix/store/63gndp72d50qf4b0cl8qmiymdhapy275-python3.14-colcon-notification-0.3.3-dist \
  /nix/store/21pngha6lbpz1dv957qwrb0dlxyp8hly-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/qwsv0lyzm49srr8k9kx1h59wrs6zlfcc-python3.13-colcon-defaults-0.2.9 \
  /nix/store/mwcnwkfphqcvv0498dhvsl3fswq1y9yk-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/5rh4lb1av8siv4w42k9108dcfygw8lh7-python3.14-colcon-package-information-0.4.1-dist \
  /nix/store/x7pfhv6989rjbwgh7jx27lxr2aidmsf6-python3.13-colcon-metadata-0.2.5 \
  /nix/store/hahw8zx5hmqvbvnz0qf24fg53zfcqcy1-python3.14-colcon-core-0.21.3 \
  /nix/store/wqkhifdb8l0kwhjxx9c5chhckgh9198m-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/z5m0jh9kdhka33b84kyz83zwkrcawxqy-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/407qmpz3dkb8yff4792gl9ldfsrln1mp-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/d3wmpp36dfid3biw3a0xlah5w3kd7q26-python3.13-colcon-cd-0.2.1 \
  /nix/store/9yrrxi9ifzsq2ggh5wqyy8bn5bldlbd8-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/swl4xini13w1gaz9l3f2nv9hl6d6bgbv-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/slyf1vf4dn1yqmhki8gxn3dl0myvzxhf-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/wdwzwfm49f4a6241j6vm14q1z65rmsqx-python3.14-colcon-cargo-0.2.0-dist \
  /nix/store/wf269j5ljg6h3ncsxij97sk0bvqgy3f1-python3.14-colcon-ed-0.3.0-dist \
  /nix/store/yqxq5k1kg1hfvxbwbplxfwjk4yf3lg5z-python3.14-colcon-output-0.2.15-dist \
  /nix/store/1y4kqfpcr7k0ns0i4jgnkbxw99cka73b-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/v9j3w8hk2wksywwbyw8nbd626wdgmm86-python3.14-colcon-bash-0.5.0-dist \
  /nix/store/fm69wazimna0nqmdl9jnz6h7srvyi5yi-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/jy0rrq5lyqab7wbgkw0jw0cww48zp8zk-python3.13-colcon-notification-0.3.3 \
  /nix/store/xh28ym0liz4l22q2kh1lxqdf1ijff4nm-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/p5xlgsga02cbg4vjkxq60vh6iy269gkx-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/iyvh1gg7csgyysyzar38p7i3wdqijs5a-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/r46dkrsfpm3qjh7wni87d8gs27g2bh0m-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/jmf4nwhyr3j3501vpqdxs41hvr5cdfdk-python3.14-colcon-defaults-0.2.9 \
  /nix/store/35sl84khl80kj5p6v43z2v04j0flbr5x-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/ddlr97g10j4vrfwmfw92y91bxlsykl7k-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/nxr4j4hwdcz8kw13y1603cnhhhdpyqr1-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/sx4viqcwr6kkrbip39ffinrbzwx8wf66-python3.13-colcon-package-information-0.4.1 \
  /nix/store/fzikcvpwwndgkijmw4qiw6vjfksqgm8j-python3.14-colcon-notification-0.3.3 \
  /nix/store/xabv4cbd82pr5kjhwsqlp7r1j0jpvk3p-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/xzh5zca9drnzzvxjlrfrbys5zqwva6lg-python3.13-colcon-output-0.2.15-dist \
  /nix/store/mhqybr5z73f45qza35s5ayns60y35j8l-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/hw14cgx2f6q5vg2kjp0k32ncn9f2y5p3-python3.13-colcon-notification-0.3.3-dist \
  /nix/store/c60jv0zrn6a06grzjg5y6k8y4w4gchps-python3.14-colcon-library-path-0.2.1 \
  /nix/store/7csaxxg8wy0mjqpgdgasxsjp2q5yjlls-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/kgmiwia93xdgybqszjmzq13p958yzq8a-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/fsfyg5vp8h7gmfdyjzl5j610cmxs63jx-python3.14-colcon-metadata-0.2.5 \
  /nix/store/wig5x37axia2r5arx5kzgdvdpizv0adg-python3.14-colcon-package-information-0.4.1 \
  /nix/store/00fp00xik73dqv1wqaq3a5zsvrzgiymk-python3.14-colcon-core-0.21.3-dist \
  /nix/store/gifa4a2jjh5ygvgzn35iigs63rvr4kgk-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/b0rnfxl8dqgfj0pgf6hnphxw3bnd4kxk-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/cpbzz66z2758r9sjr5qfd7dzyw7ikpxy-python3.13-colcon-test-result-0.3.8 \
  /nix/store/41f27xcmjl2187csq832p2xg11s80szq-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/wybi4kzavwqlzhlb82s43yrf2xpr1p7j-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/ifv6bnc1q38i5w4x6xaawlhw02p3n257-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/an7nkxkyms1xl9y1ajfkmv8ckczcq0lv-python3.14-colcon-devtools-0.3.0 \
  /nix/store/vkdcakq79v8qvnqibv8mymnb11n9njbq-python3.13-colcon-cargo-0.2.0-dist \
  /nix/store/c8yz9ba9bqyndfpgfjk0s82d6xmsin6j-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/3cx5disx21jbqa7m55cl9in1axjxl4j0-python3.13-colcon-package-information-0.4.1-dist \
  /nix/store/3m8xsf65d262g1w1dvlkc4ci7s35h6lr-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/5wkfk5kkr2mq074hc27cbblw31rjnsbn-python3.14-colcon-zsh-0.5.0 \
  /nix/store/5insb7jvgm30hkv44psc9hjwmhps911a-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/qp5fd7vmw9gqd22dd4sd67alpyhnk004-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/2vkqpsnb3029fjwv6qnl5f69zjchzmsi-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/9bvcx9n0h4bg86sy0yazg5bwmkb80han-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/skdnxhp79ab5l2imxy1z6bkgjbnl8sk8-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/hfvrj26gngznq0gfsqn0ii0ijw73snxp-python3.14-colcon-test-result-0.3.8 \
  /nix/store/h1ll03drkafnc5w2wpjdia9qkdsi68dj-python3.13-colcon-devtools-0.3.0 \
  /nix/store/c82sdgs4bnjcny8izybsp4cnrb515rig-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/hf512k1asd29xabpha0bl44l3wiqhfsd-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/xsxb4z49va23xbarvm447aibacw8yc76-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/xz2ysddd6h5rcq1yva9spv2zx3fk3chq-python3.14-colcon-core-0.21.3 \
  /nix/store/18qfps0r49cf588077by44ijihn43a9i-python3.14-colcon-cargo-0.2.0 \
  /nix/store/34xrshqi9rhwlr92gnw6i50v2nrrkrz8-python3.13-colcon-bash-0.5.0 \
  /nix/store/d9vs6c73ybb1sd479hzq19hj09bm20mk-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/rk8r9j63iqyim4k3z6ffyfhgs1xwrzrx-python3.13-colcon-library-path-0.2.1 \
  /nix/store/95dwav6n7zi0s2ii2nn0l8x20nccg9sb-python3.13-colcon-ed-0.3.0-dist \
  /nix/store/581mida8xqp6d0vkpxdhj57qc1y9jbs4-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/rc4v6f3shncm6yvhix5iihlky7w6ldzj-python3.13-colcon-core-0.21.3 \
  /nix/store/l9az198596iy2f9a02icb9mwc4rbzh8x-python3.14-colcon-core-0.21.3-dist \
  /nix/store/6h8zbjnxb3drd7al46fhlwx6jgl9xrpb-python3.14-colcon-cd-0.2.1 \
  /nix/store/l8dskj08zmdxsn7rn2xyb9c25b3hclj6-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/xca43r65ii06d79k7xl5fyww2fgfx34p-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/5kcspxxbavr5gavarnvblkg4ff462aqf-python3.13-colcon-bash-0.5.0-dist \
  /nix/store/zsdd22q5a3m8k4jwlcw7p0i2lngjr50f-python3.13-colcon-zsh-0.5.0 \
  /nix/store/bikbq37q3gcs6nf8ps626lg548m49xvm-python3.14-colcon-output-0.2.15 \
  /nix/store/gxg6fvm7j639ywiikxxgqw2xvyhkd5ma-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/q72wj93mrphdkn600bkvvb5d3jcf686x-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/ry6f0da0qzsgbbsa77yzbagvjnan965l-python3.14-colcon-bash-0.5.0 \
  /nix/store/87lzdzsyvg39m3kiing7rf7aylfkradr-python3.13-colcon-core-0.21.3-dist \
  /nix/store/imvfb3acq3c5larq03wvcsrd3ddgp1hf-python3.14-colcon-parallel-executor-0.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0lqhqlghsa0rrsk959iwj8abm43q6mgw-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/7ncv57k284ni224zccqnixc7s1j0c210-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/xbnvkfv0fvfnpk4hkzfjw3fl0abimnz9-python3.13-colcon-cargo-0.2.0 \
  /nix/store/wnv8pss4h1gzhx86121iz9rq2da958f8-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/v7mklhjn8jy6bngb2bwfcs1d4xnyp7dx-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/m00dpi6d75wsjjf3y0ggqrpd1jg27h8l-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/mwcy9fmjd97sr683llpgr17lbqv5k1b0-python3.13-colcon-output-0.2.15-dist \
  /nix/store/yj8aa31g3ddcb9a8iis8jkgbi9dsvwl5-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/9s7rvl0vq41pcsjw6fznmqjsv6ch47gw-python3.14-colcon-core-0.21.3-dist \
  /nix/store/l6pwlcjaa526hz85jn2idr1a01192hcc-python3.13-colcon-core-0.21.3 \
  /nix/store/syql6zl1747l4dfx3rzy5pan9k1kbmzd-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/fafsdn8cf62r2ls8spplx6i3n7gcjs00-python3.13-colcon-defaults-0.2.9 \
  /nix/store/cvgac3a1i9dj22qmf3sdsnx7qra6jbvh-python3.13-colcon-cargo-0.2.0-dist \
  /nix/store/y3znkr3sd5j0wf914an0mb7x71g76b6h-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/z9f76jniv1f1h2k7gglfy47mki36c4px-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/7yasd3jz9whzbvak1i0bl4nirpxdgm9y-python3.14-colcon-notification-0.3.3 \
  /nix/store/hdc4bh7h96bczp2r7a9ymb2iqy3043rv-python3.14-colcon-output-0.2.15-dist \
  /nix/store/rzaa9amx2c0bwy84cc9m42nn2ir9ircd-python3.13-colcon-core-0.21.3-dist \
  /nix/store/06s8rj6cwaw9fpnb7dhy6290gvb6czy2-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/j7qz7091kwxky8mahhx17mwfc92ccfxv-python3.14-colcon-bash-0.5.0 \
  /nix/store/dw8cd78g4yg3w49a2z7bxd5j0vrcm5ma-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/5cw3gv79kgl85kzk06hhw58z7brhh2n6-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/i17wwmsf8y6g7fhgypzlanw5i4i4v23g-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/q4qn2c6jjj81pafap5vkwb2z1ygjakws-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/dxix98aab86rlvc500brqm63fszzp4x6-python3.14-colcon-devtools-0.3.0 \
  /nix/store/qr986r22rswi3sqq6hygp8psxzrna8zm-python3.14-colcon-core-0.21.3 \
  /nix/store/gza7m0y4frj6j8vcm6z2bgb56pklv467-python3.13-colcon-bash-0.5.0-dist \
  /nix/store/bbmr5n5q18c6ard6g6rcyi9w1s1r8k9l-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/vcmz2lallba943cjlywlf2ylzdhqslj2-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/74fazvh5ip2v7rq7jj9z171lbyjc0ssb-python3.14-colcon-mixin-0.3.2 \
  /nix/store/x8dkiy0v0xzjjdwhxkvgxr5ysfws32qa-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/n83xbfywhx1didbgmvx8z421f2inkn0b-python3.13-colcon-package-information-0.4.1 \
  /nix/store/971p719ham14525cm2fhwx9waj2c19ca-python3.13-colcon-test-result-0.3.8 \
  /nix/store/bk3m545gdlj8lqm6vnbqpyw5y4ppfw8v-python3.13-colcon-bash-0.5.0 \
  /nix/store/pv4l780xbryjyshdrkwjnqi063l701m2-python3.13-colcon-library-path-0.2.1 \
  /nix/store/756p50hz3grnh9n0cnadkv4f20q1pxr3-python3.14-colcon-core-0.21.3-dist \
  /nix/store/l9vasjyfwa7ikxgfyiai225y6vj12zqq-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/3cvfwq53q7dkim869hp6fhq0fljryq47-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/aj8mhn9d42n854j9sslyzlz2cbsqg0fc-python3.13-colcon-metadata-0.2.5 \
  /nix/store/p5jm6bgbz7gn27gky6xyypcy5c4nph4c-python3.14-colcon-core-0.21.3 \
  /nix/store/lrjqjgr4h25mf8chxdd18nrj8zpg24c1-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/y3yyb3wc47dd66qqprwzljpdd78hlddp-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/7rkl5l3hhgp7sc3a4vaj6bdkwqm4g0gd-python3.14-colcon-test-result-0.3.8 \
  /nix/store/y3g6arsnl1ny7f4cax352lqjqgkgsk00-python3.13-colcon-zsh-0.5.0 \
  /nix/store/m5xfwf1mfv4ihi3iqc0j1xrdsrdmmcnb-python3.14-colcon-cargo-0.2.0-dist \
  /nix/store/w5gbsyr2mvvdzh2bp871gpjh2pr0690j-python3.14-colcon-bash-0.5.0-dist \
  /nix/store/n15bj68h9cqxy9n7smcwqiss1j6dl4hk-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/2vlirs86b89gny5j11rzx2dp9zy7nrs7-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/xwl3lhl4pqbdy84x3gd3wvykhzikza8h-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/xqnn6vcdh6li3hv8mb0j5k4py8aajf0b-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/hl3q0m4r63m0nyx8hw5f866s3qnf0m45-python3.14-colcon-ed-0.3.0 \
  /nix/store/ri65sxjmkx2j2ykls8s1akfamhc5whyn-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/6rl9hh7nn0sar59vkxinf8xnia1k0y2z-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/h6xchjsa0m28q8br2j60ygc5352k6rvc-python3.13-colcon-mixin-0.3.2-dist \
  /nix/store/k0w65q9rqjjfcmnfncfwsy94d8ba4897-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/7kyynnin6x1z4iw2wg4izpbmlahs8dw2-python3.14-colcon-metadata-0.2.5 \
  /nix/store/vp1jfd67yzyafbq3l5q279pn5pnsb04h-python3.13-colcon-cd-0.2.1 \
  /nix/store/mkp7ixjaqh64xcp9z4qn5gh6iccp77h1-python3.13-colcon-package-information-0.4.1-dist \
  /nix/store/lganpzsdyaad7hxa46hr3mhadcjprnhl-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/84wmrh2ic2ij8w98mr9wqbnswwwbjr14-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/by0dj67x7kq7ylpnwx8x4bx59i4gpcvy-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/8gs6zz6fnglzm6cbnqkvry3rqcs9bgrz-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/xf0564vy278vcgmkkpzb1vmisd312201-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/zarwaiqcgj00x0w0ihi29q5mv41csmsw-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/axf0b7758kgxizsdd0fkxgdwk0zsyw76-python3.14-colcon-package-information-0.4.1 \
  /nix/store/1fhvdc9r9r1hnz452gw06zqplgabkavs-python3.13-colcon-notification-0.3.3 \
  /nix/store/qm718cc44nf2z1xrxiwxxwdrsw7aq5bi-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/xx1dh9gzcficd948qnyp1pxvvby0jdjk-python3.14-colcon-notification-0.3.3-dist \
  /nix/store/5dl96h829l2gpy4d2j2ka1680iy5bapc-python3.14-colcon-ed-0.3.0-dist \
  /nix/store/rifxgyx1qc6cb9224cz47jkiwbax7azi-python3.13-colcon-notification-0.3.3-dist \
  /nix/store/wfq9crfrzgvqmyda3f7b210zphlcjd6w-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/lmmrhsh68xxblyf68gyhq5xkvp511y5y-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/nvyjadl64b9gq1m7fc3m2mlmzdfxm0d1-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/xbpdr5n6pzgaqq14vn1rlhzmcc60a2rd-python3.14-colcon-cargo-0.2.0 \
  /nix/store/000782gx2zmfq208s05fbzanp8xx01c7-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/361jaq0r7g29ga01qg56vidxfsghb8k5-python3.14-colcon-package-information-0.4.1-dist \
  /nix/store/g47alcmynzdpmafmw9zbayi3wsqpcy4i-python3.14-colcon-defaults-0.2.9 \
  /nix/store/4m8jwaxvxgg2zhy6a8gjlyp0bja1xrk9-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/qwnppg6q94cls7f7lxpk8cbh0l4wrfhr-python3.14-colcon-zsh-0.5.0 \
  /nix/store/3i2sgxaph0ygggmwk5w8k37xxscpcm2h-python3.13-colcon-ed-0.3.0-dist \
  /nix/store/wb46ynmjczhf1r9ciqg4bglsrpwsxplr-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/b0pkic7h8x0c68m7m01f59pcq55kr819-python3.14-colcon-cd-0.2.1 \
  /nix/store/palb0cw3a5h598xv486maizw98sr94fm-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/fy043r3i4syr59qjbsxzfb2ca9jiyxba-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/zwlzlxjls8w5chf7sbzm9y841lifcv4v-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/krjsacnzf58zph3k1v7kjclk162hhkdw-python3.14-colcon-output-0.2.15 \
  /nix/store/clcl91jwpx5z1glbx36zb00p37cnzv8q-python3.13-colcon-output-0.2.15 \
  /nix/store/szh643wdy5kdc17dw30x4s1ndsg8i7sh-python3.14-colcon-mixin-0.3.2-dist \
  /nix/store/184f6y2wcganlxwrfz3fs9ngh06wbsln-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/3c3mnclszjclpkfbi7m2pprhdzvafyvk-python3.13-colcon-devtools-0.3.0 \
  /nix/store/lmyb47abd8scvfjg2qc4lnd3wg4c2qz3-python3.13-colcon-mixin-0.3.2 \
  /nix/store/8v2mka7qshy4pmkrcq0974hwcr8kxb0m-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/xxpzm13r8hb1zkfbkwbfx95k0qpkdhvl-python3.13-colcon-ed-0.3.0 \
  /nix/store/3bc2dslhgv2j4xq1mi1fi8ydkpakacib-python3.14-colcon-library-path-0.2.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete

  :white_check_mark: 47 packages built:

- colcon
- python313Packages.colcon-bash
- python313Packages.colcon
- python313Packages.colcon-cargo
- python313Packages.colcon-defaults
- python313Packages.colcon-devtools
- python313Packages.colcon-ed
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-cd
- python313Packages.colcon-metadata
- python313Packages.colcon-mixin
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-output
- python313Packages.colcon-package-information
- python313Packages.colcon-package-selection
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-test-result
- python313Packages.colcon-zsh
- python314Packages.colcon
- python314Packages.colcon-bash
- python314Packages.colcon-cargo
- python314Packages.colcon-cd
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-defaults
- python314Packages.colcon-devtools
- python314Packages.colcon-ed
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-installed-package-information
- python313Packages.colcon-notification
- python314Packages.colcon-metadata
- python314Packages.colcon-mixin
- python314Packages.colcon-notification
- python314Packages.colcon-output
- python314Packages.colcon-package-information
- python314Packages.colcon-package-selection
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-test-result
- python314Packages.colcon-zsh
- python314Packages.colcon-library-path
- python313Packages.colcon-library-path

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete

  :white_check_mark: 47 packages built:

- colcon
- python313Packages.colcon
- python313Packages.colcon-cd
- python313Packages.colcon-bash
- python313Packages.colcon-defaults
- python313Packages.colcon-devtools
- python313Packages.colcon-ed
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-cargo
- python313Packages.colcon-metadata
- python313Packages.colcon-mixin
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-output
- python313Packages.colcon-package-information
- python313Packages.colcon-package-selection
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-test-result
- python313Packages.colcon-zsh
- python314Packages.colcon
- python314Packages.colcon-bash
- python314Packages.colcon-cargo
- python314Packages.colcon-cd
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-defaults
- python314Packages.colcon-devtools
- python314Packages.colcon-ed
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-installed-package-information
- python313Packages.colcon-notification
- python314Packages.colcon-metadata
- python314Packages.colcon-mixin
- python314Packages.colcon-notification
- python314Packages.colcon-output
- python314Packages.colcon-package-information
- python314Packages.colcon-package-selection
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-test-result
- python314Packages.colcon-zsh
- python314Packages.colcon-library-path
- python313Packages.colcon-library-path

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete

  :white_check_mark: 47 packages built:

- colcon
- python313Packages.colcon
- python313Packages.colcon-bash
- python313Packages.colcon-cargo
- python313Packages.colcon-cd
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-defaults
- python313Packages.colcon-devtools
- python313Packages.colcon-ed
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-library-path
- python313Packages.colcon-metadata
- python313Packages.colcon-mixin
- python313Packages.colcon-notification
- python313Packages.colcon-output
- python313Packages.colcon-package-information
- python313Packages.colcon-package-selection
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-test-result
- python313Packages.colcon-zsh
- python314Packages.colcon
- python314Packages.colcon-bash
- python314Packages.colcon-cargo
- python314Packages.colcon-cd
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-defaults
- python314Packages.colcon-devtools
- python314Packages.colcon-ed
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-library-path
- python314Packages.colcon-metadata
- python314Packages.colcon-mixin
- python314Packages.colcon-notification
- python314Packages.colcon-output
- python314Packages.colcon-package-information
- python314Packages.colcon-package-selection
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-test-result
- python314Packages.colcon-zsh
