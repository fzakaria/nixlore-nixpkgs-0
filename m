From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: make the vendored botocore prefer the system CA bundle
Date: Thu, 29 Oct 2026 04:13:08 +0000
Message-ID: <580303.c6487719869@nixpkgs.nixlore.dev>
In-Reply-To: <580303@nixpkgs.nixlore.dev>
References: <580303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580303#issuecomment-6487719869
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 580303`
Commit: [`94e001bef8f37b4411394d2c9af2071847563e2c`](https://github.com/NixOS/nixpkgs/commit/94e001bef8f37b4411394d2c9af2071847563e2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94e001bef8f37b4411394d2c9af2071847563e2c..pull/580303/head))
Merge: [`9bc57ec23165d64f423f9c0d3b4b2095bb759eb9`](https://github.com/NixOS/nixpkgs/commit/9bc57ec23165d64f423f9c0d3b4b2095bb759eb9)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/40811115060/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/grw1cn02wpd1ml9hf8m5y99bmz8ghvh5-git-remote-codecommit-1.17 \
  /nix/store/bmnfs7imm2wdlmpk1x9yg2fy7xn38bp4-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/jdyvbbb2b2klwrjv449rlzx3mqmcwcsz-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/2j644ms4kcby5a19p9slb996ypb6pm24-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/6albw94dvfzc8h5ir06c97w2x77rh4xz-python3.13-gensim-4.4.0-dist \
  /nix/store/8cwrn1jjlxj1wgp436h2mqh4vrnkbdba-snakemake-9.21.0 \
  /nix/store/psm5npcnx3l1s6b8cab9b52qzkvs01yw-awscli2-2.34.24-dist \
  /nix/store/36ahlvqasvmkzpllqwlqygibfrbr18i0-python3.13-smart-open-7.5.0 \
  /nix/store/78yb37g4bqvqjilqwd08p4qm4c1kznzh-python3.13-bpemb-0.3.5 \
  /nix/store/lygks57fgbvykw41c8fdjpd2ylpnp4j2-python3.13-weasel-1.0.0 \
  /nix/store/wmcykzwwb9fnyq2m0dzdhzywvzpfxr9s-python3.13-snakemake-logger-plugin-rich-0.4.1 \
  /nix/store/ac7db85djhfsvyyfqspl2xi8hmp8ngjc-python3.13-slovnet-0.6.0-dist \
  /nix/store/2p34fa1rvgfk1pzn0xsma4yz79lsvvgx-snakemake-9.21.0-dist \
  /nix/store/j78v1a4fsvn9zqmxjzjfsr4dr89f1dfc-python3.13-gensim-4.4.0 \
  /nix/store/zns20vj0vywld5zpz8av0giwl47fcchq-python3.13-navec-0.10.0 \
  /nix/store/l6c0mxds3jhdwzf984y1cjzi6zmcaayx-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/p2xhyafayzfizglk03qdnhycgxgip885-bash-my-aws-0-unstable-2025-01-22 \
  /nix/store/xgdfq31p4zx3913g83563llvcfghl9v9-awscli2-2.34.24 \
  /nix/store/r068088ak5604izzqa0gfpbnfdf1qvw8-python3.13-fuzzytm-2.0.9 \
  /nix/store/x2r1k4wlzqkq7h4zaambw05wwpa94cn6-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/srm1cw8m7myivm03b3xlxxcrx0wfp97h-git-remote-codecommit-1.17-dist \
  /nix/store/y4l0my6qmgn2sqkbirwdnwsm3qvi7ipy-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/qmdislbzy0ib5shz6k3vf9vjgarlvh3d-python3.13-smart-open-7.5.0-dist \
  /nix/store/h8ir70b4k9yayvfrwzgxrhj4ilv24d1q-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/nvdrqib6x8gr9j5vp0ff6mxyc3zb16mq-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/kgi4slmpmfwfd0mrmrpa62pb35vz8kq2-python3.13-navec-0.10.0-dist \
  /nix/store/phyip4xsd7f50m1jndba202l2xfsbq08-python3.13-slovnet-0.6.0 \
  /nix/store/xwgj8883gl1fdxyjfv42i0mdsgvg0qcc-python3.13-natasha-1.6.0 \
  /nix/store/10xj2dlxa9x9pkb42k305mvqc0zs4jym-python3.13-weasel-1.0.0-dist \
  /nix/store/m1cg1v4bzvw5fi27733jdvqw8jlf0ihc-liquidsoap-2.4.4 \
  /nix/store/3b8mrmh9kbcnkka0zx5wfmvwds6z0xvw-python3.13-natasha-1.6.0-dist \
  /nix/store/l62sjphkh9xgicp7v0av2bi9dhwr2p7w-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/n82fgk8a0p5c0w2q6d06mj9kn2f2ml3b-python3.13-bpemb-0.3.5-dist \
  /nix/store/bc95q9r45094swjki8cybzpckmxswlg0-python3.13-snakemake-logger-plugin-rich-0.4.1-dist \
  /nix/store/408ving769dq1raj1gjk1bdws5zp8s3j-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/47i69wfilz05yl6b1zcf67adhkf9sn57-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2z17gbglqlvg8z7s3n5y6a1p0i1ybzmb-snakemake-9.21.0 \
  /nix/store/97s462sbapnd8bmlasjaybly1hrkb3ll-python3.13-snakemake-storage-plugin-xrootd-1.1.0-dist \
  /nix/store/qy4g9zxyjrsqjdhk0iaivrw7dj1mcsab-python3.13-smart-open-7.5.0 \
  /nix/store/07xswvixg31lmh14igdk139p8fw2shqz-git-remote-codecommit-1.17-dist \
  /nix/store/dzj3bbz7fl6l3q6wjkgkcajm260gy18p-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/gnmv1w2rcdxlja2gacxn33ph7x54pdnq-python3.13-snakemake-logger-plugin-rich-0.4.1-dist \
  /nix/store/6yaa46nim2f84dkz9h1jrab6nagpid6y-python3.13-gensim-4.4.0 \
  /nix/store/bpaxrv9b7w8vvgj7299w14a9c6b33fs7-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/nzfd3nlryk7s1laimw6ldg6bw4csb7qm-git-remote-codecommit-1.17 \
  /nix/store/hb628hrnhkv6c7zjd1w7jiwibbbylc7p-awscli2-2.34.24 \
  /nix/store/wp0x49z0bnbmis05sjf43vdhb30a7jkf-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/3q8b0an49dmnv36gzzhdisdy9vz30a9z-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/29v6hkpdxf36b276l0z4306ladbr5swn-python3.13-gensim-4.4.0-dist \
  /nix/store/sj6w37y0n8vdkbi241iqq6hl9mk0rwiz-python3.13-weasel-1.0.0 \
  /nix/store/n93pma81yxpnf4dr662jvgx40a0472hv-awscli2-2.34.24-dist \
  /nix/store/ghjcp1xzlaiv2zzlqfza3379qqjwlvis-python3.13-bpemb-0.3.5 \
  /nix/store/9vla2mjj7x8xc2a6z9qy36lrs4ap96vx-python3.13-weasel-1.0.0-dist \
  /nix/store/q1zhm8pjm2pknrfwx9rdjwy0v8qs8wl9-python3.13-snakemake-logger-plugin-rich-0.4.1 \
  /nix/store/fsdrrpri9hvz526nppy3dk2j563vgdhk-liquidsoap-2.4.4 \
  /nix/store/sh3ffrk6w5wdvskpayw8ikp0sjl5v68q-python3.13-navec-0.10.0 \
  /nix/store/fyan63x04v292qnlbl4i6hgwqszzgiq3-bash-my-aws-0-unstable-2025-01-22 \
  /nix/store/mkyi2kk6gi15nvjmscivvwzm0wkjk28k-python3.13-fuzzytm-2.0.9-dist \
  /nix/store/07zf6rg6m3vxzgs3hv5l6b71aw9jjh9m-python3.13-smart-open-7.5.0-dist \
  /nix/store/49jraz5i7afbd1i6d3z2p4r31g31c6gm-python3.13-navec-0.10.0-dist \
  /nix/store/yshxlg4d05y05gl3g1fhgwj1pgh5jldx-python3.13-slovnet-0.6.0 \
  /nix/store/cfmv5z2f54nspjgqxmwf5x3vf2y37qx9-python3.13-snakemake-storage-plugin-xrootd-1.1.0 \
  /nix/store/7gv1jwyfg5jabn7l5dhjblrhjxwxl2fs-python3.13-bpemb-0.3.5-dist \
  /nix/store/cmv2y75ss4f7m0ql2g6659yfn2x7nq9b-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/68g941iyp1lr47z0js5f92i43wzgnk0z-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/axxs01lqpsj1xq1150hx3wy6qhdpaqv0-python3.13-slovnet-0.6.0-dist \
  /nix/store/al2dnycb3mpgzkc257qgd0l7pnns2c3l-snakemake-9.21.0-dist \
  /nix/store/dpynbf299yijqsc5cf6n1kb5a10cfi4p-python3.13-natasha-1.6.0-dist \
  /nix/store/jp27rq23rg9h04d389w21wp6xlbkq9xa-python3.13-fuzzytm-2.0.9 \
  /nix/store/rsjv47a6iwpadan9f8k2r4x537avx46x-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/60y013pkvxp4qb0x0nz6jz2jkxq2xhh7-python3.13-natasha-1.6.0 \
  /nix/store/g3s0g5w41p0z1rgh2idbgmprhl24xkrx-python3.13-snakemake-storage-plugin-http-0.3.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ljk6ps6g9fyqji40dq4wbyxqmyv66adw-snakemake-9.21.0 \
  /nix/store/b4ffbnkxc0scz27gn08lhcpkbhpxdcb6-awscli2-2.34.24-dist \
  /nix/store/z30x50mbpgx194kc5s4lkb5mjvzq5ain-python3.13-snakemake-logger-plugin-rich-0.4.1 \
  /nix/store/zbfyy55qkfm10rdg373059pmdcvm9fx7-python3.13-weasel-1.0.0-dist \
  /nix/store/qmqj4af7hhls5m3z6663dyzwswqmckh6-python3.13-bpemb-0.3.5-dist \
  /nix/store/kbys90y9klxkgws19sf061b9wscvqzzv-python3.13-natasha-1.6.0-dist \
  /nix/store/rzg3l0mka1x6skbys181nsx1yx3adzby-python3.13-slovnet-0.6.0 \
  /nix/store/5iq89wnmqiprfgwhkjz2z40xa5z022hw-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/5ni0l4kjjkxmq9hm6wwr7zb8bpxgd3kb-python3.13-slovnet-0.6.0-dist \
  /nix/store/pk3hf3ycl96y1wcm2m2yl1ya95bsaxps-python3.13-navec-0.10.0-dist \
  /nix/store/6c3ipjwxichn2id095wpvbrlmp33qy6x-git-remote-codecommit-1.17-dist \
  /nix/store/lrzws0hgydjg6lzkvr9pwkzxmgdgcfk7-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/75g18g5zyrra0dh1f4zr41v32vgpj8kj-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/2146p5b010bggc6aqh1a5hp7abygan8h-git-remote-codecommit-1.17 \
  /nix/store/97y4kkc6jqfp1i7mqz8lvmxsj9mihjdn-python3.13-smart-open-7.5.0-dist \
  /nix/store/w9mbwyqkqjmcwwrr72kn9s4vfkmgshbk-snakemake-9.21.0-dist \
  /nix/store/azgxx6aghz3k15x40jl4djc40c5v09a7-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/8g7sy6cr6h0n66zk7abklz4xfynwmdwy-python3.13-smart-open-7.5.0 \
  /nix/store/8gdwp3l94g3xhgsdibj2dpka4zfb675n-awscli2-2.34.24 \
  /nix/store/ji644hbicqbw2d6s45h8bf467n4zw6bk-python3.13-gensim-4.4.0-dist \
  /nix/store/pl5kj2zdr8xf0g9ylad9rrnj3nvsyhlc-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/4wml90a9s0bf2y1sbf5nyfqbyniqyxiw-python3.13-bpemb-0.3.5 \
  /nix/store/96z2ir9l89mps8q091l90c5yfcbjhza0-python3.13-natasha-1.6.0 \
  /nix/store/njizjqlr3wi2yhkwkpwpjp9pnx5f6l5l-python3.13-snakemake-logger-plugin-rich-0.4.1-dist \
  /nix/store/cwf17drbnby1bc674jpchmyk7ihn6qk9-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/wzq5xvhamc3kpcs4128qwbz5jrz1blkx-python3.13-navec-0.10.0 \
  /nix/store/scr2kxd899djmml3rnflb4z0n2rdlnhc-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/2d2di52sj1ivbh7wpljm0j2xp7d3wmb0-python3.13-weasel-1.0.0 \
  /nix/store/43kid8rb0hyikx44d7igzajkqh804v82-python3.13-gensim-4.4.0 \
  /nix/store/466088m05bwzgixffv569dph4jq0121k-python3.13-snakemake-storage-plugin-s3-0.3.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2dcfpz8blp3cspjldai94xxrlfdnc7m0-python3.13-slovnet-0.6.0 \
  /nix/store/al2bb1fmmh31p13fn0vxcdw6p9w4a57h-awscli2-2.34.24 \
  /nix/store/mvci49w611046in0nfcxn3yhnrw9gxcb-python3.13-weasel-1.0.0-dist \
  /nix/store/a7j9n08ymnmh5fi2ykg176hikaac2wyp-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/3gbsnb6w602ik9j7y4cbn29hlq9v6q69-python3.13-natasha-1.6.0-dist \
  /nix/store/z373dvdp9hd2z1zyasl06ijmjjgllb46-snakemake-9.21.0-dist \
  /nix/store/pbsgr9p0r3rlgqqg56qfw1snv87xj2ns-python3.13-bpemb-0.3.5-dist \
  /nix/store/v30i1sw7i32n8nnpc0mz8my237w7ax9a-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/m2r9y8fkrszx4726rlf2fl8isg8b1ryz-awscli2-2.34.24-dist \
  /nix/store/bxywg774kqd6iwphq190mpyy6yn4k47p-git-remote-codecommit-1.17-dist \
  /nix/store/nqq79q7xk7f9i6h3m6w1dvh4f71bg38z-python3.13-navec-0.10.0-dist \
  /nix/store/qyflpgpvw50z30mygydzh8a6r2mb8nzj-python3.13-natasha-1.6.0 \
  /nix/store/7fh0ccjsjx8m6lw9haclvzjlgai91w20-python3.13-slovnet-0.6.0-dist \
  /nix/store/0qqn4mar6ahqm2vj71fpif7cjvbn3hcc-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/6ryj8zxv1zif35w2s6sn8dgyjvs5w0z6-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/qn4zqp5dfb7mqz4x49rv9bc1lbh9sx0r-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/2qqxn035y7vxgpgjrqscs3bwf58mp296-python3.13-bpemb-0.3.5 \
  /nix/store/lhhgmqckcm5pdsl6ibn8hlabbx0qmx8j-python3.13-smart-open-7.5.0-dist \
  /nix/store/pnplb507gaab8x1ir4zsqnyaznmhxgiw-python3.13-snakemake-logger-plugin-rich-0.4.1-dist \
  /nix/store/jpbx1w16qcsznps0bfjmg03li9b5lc3c-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/cm8clhinqgjgi5i0kmgjzqb3qif56lc1-python3.13-gensim-4.4.0-dist \
  /nix/store/yl6zim3iai1x9q0c1c0gyz8nxxzq9d1w-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/bki45q0b2jchmxmj3vw3krgcxad5z5ib-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/cwzhb4rrlwi9sqdymdb5pc54brk1i0px-bash-my-aws-0-unstable-2025-01-22 \
  /nix/store/q249l6k6k5zsr5i6hkrwznnbdgv932j7-git-remote-codecommit-1.17 \
  /nix/store/9ra87vgri1qiydbin06idbhvwv415agd-python3.13-weasel-1.0.0 \
  /nix/store/nhjpdbjzrb1djy7y24kpjkqkxqcr6mx1-python3.13-gensim-4.4.0 \
  /nix/store/rsx1wj3y29sqapbzv5rl54ajb7kfiv73-python3.13-navec-0.10.0 \
  /nix/store/2dsy0ki4i1f0l3qkkbzrdrf1k3q58qnf-python3.13-smart-open-7.5.0 \
  /nix/store/2k191bb17dzsv85x550rvir0y4nmkdnl-python3.13-snakemake-logger-plugin-rich-0.4.1 \
  /nix/store/zly2p1rkpmivd3va7wnlz7iasa99m7dc-snakemake-9.21.0
```
---
### `x86_64-linux`

  :x: 48 packages failed to build:

- alpaca
- aider-chat-with-help
- aider-chat-full
- newelle
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.fastai
- libretranslate (python313Packages.libretranslate)
- python313Packages.kokoro
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-cloud
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-legacy
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-readers-s3
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.translatehtml
- python313Packages.textnets
- tts
- python313Packages.kserve

  :white_check_mark: 19 packages built:

- awscli2
- bash-my-aws
- git-remote-codecommit
- python313Packages.bpemb
- python313Packages.gensim
- python313Packages.fuzzytm
- liquidsoap
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.weasel

---
### `aarch64-linux`

  :x: 46 packages failed to build:

- aider-chat-with-help
- aider-chat-full
- libretranslate (python313Packages.libretranslate)
- alpaca
- newelle
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.argos-translate-files
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.translatehtml
- python313Packages.textnets

  :white_check_mark: 19 packages built:

- awscli2
- bash-my-aws
- git-remote-codecommit
- python313Packages.bpemb
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- liquidsoap
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-http
- snakemake (python313Packages.snakemake)
- python313Packages.weasel
- python313Packages.snakemake-storage-plugin-xrootd

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- bash-my-aws
- python313Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 15 packages built:

- awscli2
- git-remote-codecommit
- python313Packages.bpemb
- python313Packages.gensim
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.weasel

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 45 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- libretranslate (python313Packages.libretranslate)
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- tts

  :white_check_mark: 16 packages built:

- awscli2
- bash-my-aws
- git-remote-codecommit
- python313Packages.bpemb
- python313Packages.gensim
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.weasel
