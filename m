From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rtl-sdr-*: add dev output
Date: Mon, 19 Jan 2026 06:21:20 +0000
Message-ID: <437733.c3766597451@nixpkgs.nixlore.dev>
In-Reply-To: <437733@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733#issuecomment-3766597451
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437733`
Commit: [`536728ae9d0b73ad62b4a7e830155c27ce55c9a5`](https://github.com/NixOS/nixpkgs/commit/536728ae9d0b73ad62b4a7e830155c27ce55c9a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/536728ae9d0b73ad62b4a7e830155c27ce55c9a5..pull/437733/head))
Merge: [`e665cb97882604839aaef74c4f5e86ecd3bd7956`](https://github.com/NixOS/nixpkgs/commit/e665cb97882604839aaef74c4f5e86ecd3bd7956)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21123496792

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437733-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xr9hkjq9jpamgnqbdw11mvsk1rw20q4l-abracadabra-3.3.2 \
  /nix/store/nryrp17d0l6vmnw65yq03788xxhsy88m-cubicsdr-0.2.7 \
  /nix/store/n0nbwlsrni8dxn7gqypq1q16j2wi31gy-dabtools-20180405 \
  /nix/store/g7f2kjmi8y4gl9wq26bvp6bhbd9mqz4a-dumphfdl-1.7.0 \
  /nix/store/v7nyarwwxva019j430yca4pxbq7wjwl6-gnss-sdr-0.0.20 \
  /nix/store/njlwnvh0w6l7i3h5yzgnjn6mz29g8yi9-gnuradio-wrapped-3.10.12.0 \
  /nix/store/38zydj84gy454vcmiqyx1qs4jd8c43n2-gnuradio-wrapped-3.10.12.0-man \
  /nix/store/5dnkar9vj37vm4rhliymqx4yrdja80j0-gr-bladeRF-0-unstable-2023-11-20 \
  /nix/store/9295vk2dr56mmqsx593biy1mxrrcv64d-gr-osmosdr-0.2.6 \
  /nix/store/l87hkhq7jlyx622jrlb57ikli0r6yr0j-gr-osmosdr-0.2.6-dev \
  /nix/store/hq5zi6rv1rph5qwzy0c25fizdllwp757-gqrx-2.17.7 \
  /nix/store/2dbrjk0ymcrayplnbjrcshamsgwrdclv-gqrx-2.17.7 \
  /nix/store/8jbiawmhymv3v6h6wh1wdqw49cycx242-gqrx-2.17.7 \
  /nix/store/pa0h37b5fx0lmssb8as8125r71cajrbq-guglielmo-0.5 \
  /nix/store/7hi0vcq1zcgnghds2jhqbxnwc93crza1-rtlsdr-0.1.0.5 \
  /nix/store/gbgzynaijsvqp96b0hy9aap63ncbq2h3-rtlsdr-0.1.0.5-doc \
  /nix/store/bzmkfidjbr5zzv343kzk0vgpphqc9bz7-kalibrate-rtl-0-unstable-2022-02-02 \
  /nix/store/sj9mjgp00ijwlfxk2zyddf5hl3yl3543-kismet-2025-09-R1 \
  /nix/store/8plzjnxqkzkymf4l12bh0fj95yrpl3zy-nrsc5-3.0.1 \
  /nix/store/v7nmb2ws0dic39ac76fpw8c0qi04yc7d-openwebrx-1.2.2 \
  /nix/store/pnlf9ak4znkl9y67zwpdb4smf7186hsr-openwebrx-1.2.2-dist \
  /nix/store/i02a48hj0cw98p8h0g8axvr9w1s5ilj6-pothos-0.7.1 \
  /nix/store/m5gh6hwi880aibzphsbi7xgslmn2dlk4-python3.13-pyrtlsdr-0.3.0 \
  /nix/store/dqkqfyznzxvrimvpinn3n5jkw44sdasy-python3.13-pyrtlsdr-0.3.0-dist \
  /nix/store/r24c8m7z9pk2341dwyh6g09jsmjcpqa5-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/r9x9rjwn3595d6pvas22i4bb9na0nm3y-python3.14-pyrtlsdr-0.3.0 \
  /nix/store/jn443fxjr85yq8vh067b74yhxvbdxv2c-python3.14-pyrtlsdr-0.3.0-dist \
  /nix/store/4n7yz1ajkmq8zngsbavf0a8lcggdr0qp-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/akgjmc6y1jhmllllyydh3l91qm7a0k9r-qradiolink-0.9.1-3 \
  /nix/store/8a15w8dvs8nd1x0gi3d227hsxvr7iyvw-readsb-3.16.7 \
  /nix/store/9yynjycncwvh3p4h3aph54pnf1xgagab-rtl-ais-0.8.1 \
  /nix/store/4j0ya58k1rwqha73p4wamikdkp8a8dbk-rtl-sdr-librtlsdr-0.9.0 \
  /nix/store/6l4f8xa7kxjvb7pmaldp91m7pynjml3l-rtl-sdr-librtlsdr-0.9.0-dev \
  /nix/store/g3kwy1jkf0qzr8cv39v9kkwqcwdzqrnq-rtl-sdr-osmocom-2.0.1 \
  /nix/store/2f5png7kaqg9wlv31ba80198qsnlk3h6-rtl-sdr-osmocom-2.0.1-dev \
  /nix/store/fqw3km7ibdgrh6wlwr9jdbhsr9gwn2z2-rtl-sdr-blog-1.3.5 \
  /nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev \
  /nix/store/6k34xa44qnbjkab8fs0ij8kdgcp3a8d4-rtl_433-25.12 \
  /nix/store/8ibgrq8ifhs73sf70zbbrkkdg121ws9n-satdump-1.2.2 \
  /nix/store/154mi1359mv0cq79mmf0cfigfjqz1pp8-sdr-j-fm-3.20-unstable-2025-10-07 \
  /nix/store/s1yh27a15nwv89llxiv117x3lfsjsnih-sdrangel-7.22.9 \
  /nix/store/iap7zdi505yl7wx2hwhi6fxncra297pz-sdrpp-1.2.1-unstable-2025-10-09 \
  /nix/store/qhvz66ngpi7pz0q3cjdmcnnknpqd2q4l-sigdigger-0.3.0 \
  /nix/store/rd5rcflnw4mnba10dkzpv98nq2dc1nii-soapyrtlsdr-0.3.3 \
  /nix/store/4bkh03q77z5mbcxy4527pmkb7nch74i5-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/agx9fjqir68339gsl74q2kjqj2rqjiag-srsran-23.11 \
  /nix/store/8rbb0kii09yl2c3nkgbpjcvdqxqyl0wg-srsran-23.11-dev \
  /nix/store/cn6g688b36p01kzds2i3vyvg9ywkjdr7-suscan-0.3.0 \
  /nix/store/bdqv8qcj395dx4q8vf2mfrmici77mybi-check-pkg-config-rtl-sdr-blog \
  /nix/store/x7fl28wx1hn04pfmiwyr91wvz43dfdvx-trunk-recorder-5.1.1 \
  /nix/store/az89wx2zvincr3s2cbcg5qb50g6c1aw8-urh-2.9.8-unstable-2025-07-31 \
  /nix/store/llrk73hqgxinfm8k848dbxqxggpv0kak-urh-2.9.8-unstable-2025-07-31-dist \
  /nix/store/815nq1fh3bgy4f298l57a94im2slg2vp-welle-io-2.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437733-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qa32jj07nzr4r9s8k7794njzcry050aw-abracadabra-3.3.2 \
  /nix/store/fzv2hzs34gzyczl6pq1rcd4pmhnng269-cubicsdr-0.2.7 \
  /nix/store/pa0s3qawzjg4c5qpp5n6gd7hwz47w90x-dabtools-20180405 \
  /nix/store/yrlhpsx488d8n6566f3gfwna3x2kqakm-dumphfdl-1.7.0 \
  /nix/store/nbgi2na9h4h5066psfkdxdg9a4j8jmx3-gnss-sdr-0.0.20 \
  /nix/store/r86zn3mwya4zm7z03gpndwanmfg02kb1-gnuradio-wrapped-3.10.12.0 \
  /nix/store/pbpxxbas8h7h2nm6j18b5qkn88yxbiax-gnuradio-wrapped-3.10.12.0-man \
  /nix/store/d12vp1aih03z4gv04gnbmjsh3pvwpb52-gr-bladeRF-0-unstable-2023-11-20 \
  /nix/store/svb2dkwhfc8mipq73xbxia0cskxhp63d-gr-osmosdr-0.2.6 \
  /nix/store/51bjp2kwii9pra4w83lng4vix3sndhqa-gr-osmosdr-0.2.6-dev \
  /nix/store/bnw5g11d679mnphf8yklf0yagc981mdy-gqrx-2.17.7 \
  /nix/store/wa6j4wj7a4rlmi6sswfjg8k6ik1d12wm-gqrx-2.17.7 \
  /nix/store/67r2xaxbfdymd9jqqyds7nhwkw3xvjx3-gqrx-2.17.7 \
  /nix/store/jwp3r7lixkhgz1igxg6qc76xg09hqvqb-guglielmo-0.5 \
  /nix/store/fjslczc9wcr10qdf4diaqg4bpc6x36iv-rtlsdr-0.1.0.5 \
  /nix/store/j8rsm4j0x7bpqgpsbl3q7fvbva3ynfi3-rtlsdr-0.1.0.5-doc \
  /nix/store/gvhxqgldlszqp630s6b7y9hfjzy6x8n6-kalibrate-rtl-0-unstable-2022-02-02 \
  /nix/store/72dskzn8j40vijhpfqprcnf8lpqisi8m-kismet-2025-09-R1 \
  /nix/store/7c5psx6336jmpc3wgvf6bv7jk271cj3c-nrsc5-3.0.1 \
  /nix/store/yby08dypjdvvlpb20v0154l9i0ch805i-openwebrx-1.2.2 \
  /nix/store/zsq9cyzqla7rzywa0ywjxdba4dm3xy7m-openwebrx-1.2.2-dist \
  /nix/store/7gr1lpmch4sqljihq18ds7injfcsbi7k-pothos-0.7.1 \
  /nix/store/rk1lwlfvs4asn6f3ramv5ysf09nadx1y-python3.13-pyrtlsdr-0.3.0 \
  /nix/store/sbv7h3d5jipn3svpnkqcnyqqdzb4sncm-python3.13-pyrtlsdr-0.3.0-dist \
  /nix/store/a5d1v8ngl8b3fkwj4pg3fcdr6pi24zlm-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/09scxvx7jlxhk4x76d1m25zigwz6w9dl-python3.14-pyrtlsdr-0.3.0 \
  /nix/store/aip522nxh7swbvjz5yiigc3wnyylamn1-python3.14-pyrtlsdr-0.3.0-dist \
  /nix/store/0kz575w7yb7gv4lk2l6bnprfm19narcn-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/b036azzflpw73wzgcshmg83p4v9hfd4z-qradiolink-0.9.1-3 \
  /nix/store/y9aiikwhx3fzkwlw7gwv8yq45a9lhyi5-readsb-3.16.7 \
  /nix/store/lf3kblyr5kr6p558c2vnjnv1sy104i0c-rng-tools-6.17 \
  /nix/store/0awwaq0dbggw4xpkdlm8wg6asn2f00yk-rtl-ais-0.8.1 \
  /nix/store/h26n5psk66m9pbq50rg46c0krggs627y-rtl-sdr-blog-1.3.5 \
  /nix/store/6vny05vqk3cabl2zaqdfh5djckdawfbz-rtl-sdr-librtlsdr-0.9.0 \
  /nix/store/75dm0bhgvicr8i5pidxfs6877s13wr0l-rtl-sdr-librtlsdr-0.9.0-dev \
  /nix/store/sp4v8fxdss7nzvqnqi2iclyv3qaq6bpd-rtl-sdr-osmocom-2.0.1 \
  /nix/store/0j4jbvzd4bg6x0ghwipx9lakjmdf2amd-rtl-sdr-osmocom-2.0.1-dev \
  /nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev \
  /nix/store/iq310v3cbvqbjdjhrb5ry7rfjmkhl6sj-rtl_433-25.12 \
  /nix/store/lc5xxkgv24qc7kl0i55f4m2k40324pyc-satdump-1.2.2 \
  /nix/store/2h33k9jm04nb3inr1wrsxd9whqz44q9y-sdr-j-fm-3.20-unstable-2025-10-07 \
  /nix/store/l1px25wn3lijqwncyncq0gmq4n44f69h-sdrangel-7.22.9 \
  /nix/store/czlfn3l20jw1h0zlj9j9p5vlxhqzinkb-sdrpp-1.2.1-unstable-2025-10-09 \
  /nix/store/4n8c78wllk3h2si2h382d01vwvyddw08-sigdigger-0.3.0 \
  /nix/store/z6x9fb277f5hm4ajkn364fgq0f93rx17-soapyrtlsdr-0.3.3 \
  /nix/store/1m58mygi1z4dw7q8swy4grapzqb443fh-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/fgwxsy2l40khdnsyv8fiih3c0m3df88m-srsran-23.11 \
  /nix/store/2ghdycn7z8nly2rcvg6pnhg3blf6a746-srsran-23.11-dev \
  /nix/store/7avi8v6fskhm4q1scr3q020jxjqii7w9-suscan-0.3.0 \
  /nix/store/phrijfiyzj3ywk54wr4l5dhdsfnn2r25-check-pkg-config-rtl-sdr-blog \
  /nix/store/rbdbdyxhfvv0l3ys3lpqcndwx0ix8zin-trunk-recorder-5.1.1 \
  /nix/store/nlzaj54bp7kxw7yi8615m0f953fiz9gn-urh-2.9.8-unstable-2025-07-31 \
  /nix/store/d6rvb3yxgblv278jik8b3qhpfykwda34-urh-2.9.8-unstable-2025-07-31-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437733-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7y5yyaxcg3hvj8plymdnr0qckdkxwfrv-cubicsdr-0.2.7 \
  /nix/store/i9b7nzf8890h2gaxprqrqipz68m6pkbf-kalibrate-rtl-0-unstable-2022-02-02 \
  /nix/store/2hqql66hdwf5j0dx6x496bnckmwcbc89-python3.13-pyrtlsdr-0.3.0 \
  /nix/store/116664z5hrda12w72vk7r74dfl6012hq-python3.13-pyrtlsdr-0.3.0-dist \
  /nix/store/zyc7y10g061w2sz42m8z3rrjmf2c57il-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/yljdfaysiiha6947x28nwsiw709qwmm8-python3.14-pyrtlsdr-0.3.0 \
  /nix/store/02bvyq120wdhzxrd0aihbgb7vz6shdmn-python3.14-pyrtlsdr-0.3.0-dist \
  /nix/store/akr0cw5cflfy3j1micbipnhmdski7xhd-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/hn9sbw2zw7wnmh5yy07bagrcydf4hlk7-rtl_433-25.12 \
  /nix/store/sf0p9dibqsxjsfj3c1wp2cbdh0xhij27-rtl-ais-0.8.1 \
  /nix/store/a6hmkl7yy34xv1nwvycl0xp4g296s65i-rtl-sdr-librtlsdr-0.9.0 \
  /nix/store/mjliyaqv7hrjnlalgpxwwkfnprlrgnml-rtl-sdr-librtlsdr-0.9.0-dev \
  /nix/store/vqlkl52yi2i2ghvixflhih6sfmaqzmv4-rtl-sdr-osmocom-2.0.1 \
  /nix/store/h2vj6iabch76wg5whr1pwjfk872crcr6-rtl-sdr-osmocom-2.0.1-dev \
  /nix/store/83b6m79ns07ax1bz5jxgynaabldslm0n-rtl-sdr-blog-1.3.5 \
  /nix/store/s65rw792rh1rgljj8xdgk97wbprdjyak-rtl-sdr-blog-1.3.5-dev \
  /nix/store/n0d6zxwbk482g54rz1h961k7awsj41nn-sdrpp-1.2.1-unstable-2025-10-09 \
  /nix/store/rsq7a1pn4j80ags1ksdkkf5q150jxw3m-sigdigger-0.3.0 \
  /nix/store/5r1pqbbcmhckl640scxbci89cq15mzmc-soapyrtlsdr-0.3.3 \
  /nix/store/9g4la6ahwgic7zmy9n4kn0g9r9776mfb-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/3g12n17rwl6yp7c22wi7wwha7v566n6j-suscan-0.3.0 \
  /nix/store/wwpcry42p45fhlca2p4d1rbjxd8zv30w-check-pkg-config-rtl-sdr-blog \
  /nix/store/51w2xk4lmm3ampj1s0ipjq9xldbky5hp-urh-2.9.8-unstable-2025-07-31 \
  /nix/store/4974g05da62wkx5jd0ycl0mm574xp9zw-urh-2.9.8-unstable-2025-07-31-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437733-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ahcz7y1fa0z2k9348s6ph109cfg8rh3w-cubicsdr-0.2.7 \
  /nix/store/x3cyzn1iggmn822mk9zak690d2926lra-kalibrate-rtl-0-unstable-2022-02-02 \
  /nix/store/m1a4wmh5pzbpy2ywrbwamfbr9lnsy2ma-python3.13-pyrtlsdr-0.3.0 \
  /nix/store/lzhvaggjl6f7vkab8mpgllpfvaym5vx3-python3.13-pyrtlsdr-0.3.0-dist \
  /nix/store/ir6s05b4dgi3mq3hyf0dij9ps89q5bv8-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/9sk0zlixvk0by8nfqdhw15lal2ry3zs1-python3.14-pyrtlsdr-0.3.0 \
  /nix/store/l5r2p60bncckpbjpx97snw6hfkdd0k6k-python3.14-pyrtlsdr-0.3.0-dist \
  /nix/store/8np5lfcv9myssaacfk527wdb01aynvfq-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/gm2xglgfi60r1qpgbxdpzwvhf4pwv5ww-rtl_433-25.12 \
  /nix/store/sx7kl14w6wca6p33j6mfz4zvb71h26yp-rtl-ais-0.8.1 \
  /nix/store/85fwvzixa0dq61bqvjbnnz3wrpaw0vsc-rtl-sdr-blog-1.3.5 \
  /nix/store/lpx121xjgdpfr2f84r2yh7x0j94sg34b-rtl-sdr-librtlsdr-0.9.0 \
  /nix/store/1c4ndq9x8f5kq26bcibjwwf155yx6v91-rtl-sdr-librtlsdr-0.9.0-dev \
  /nix/store/sznv1lvmnnb967293j89alxw5fbzc6i9-rtl-sdr-osmocom-2.0.1 \
  /nix/store/ppklp4f3w36hia4fnb24x9w5h8h0cscm-rtl-sdr-osmocom-2.0.1-dev \
  /nix/store/w4pjcvib355kid3g2npl64lbrqxq474d-rtl-sdr-blog-1.3.5-dev \
  /nix/store/8mvbwcwwgx98i474pv5gmbiwcs7r3i55-sdrpp-1.2.1-unstable-2025-10-09 \
  /nix/store/dyxk0654mgbrplg49h72xvjr31sqn1cb-sigdigger-0.3.0 \
  /nix/store/bbybflplp38sr5f1pvc0gs6srvpxim3d-soapyrtlsdr-0.3.3 \
  /nix/store/3jadq88af8273wz228pahs7gw6lj27bq-soapysdr-0.8.1-unstable-2025-10-05-03 \
  /nix/store/0sr3yzdybr3fhcby2ybplnlbpfyxnjb1-suscan-0.3.0 \
  /nix/store/z9gh2cp2dcnhbfwn12p0h6zb4rzh2zn4-check-pkg-config-rtl-sdr-blog \
  /nix/store/2wkgc1vq40myl9wgbyn9rs5grbpv4caq-urh-2.9.8-unstable-2025-07-31 \
  /nix/store/pyvs16n47wzpgb898645qwq7331rxncy-urh-2.9.8-unstable-2025-07-31-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 3 packages failed to build:

- dump1090-fa
- rng-tools
- svxlink

  :white_check_mark: 53 packages built:

- abracadabra
- cubicsdr
- dabtools
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- guglielmo
- haskellPackages.rtlsdr
- haskellPackages.rtlsdr.doc
- kalibrate-rtl
- kismet
- nrsc5
- openwebrx
- openwebrx.dist
- pothos
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- python313Packages.soapysdr-with-plugins
- python314Packages.pyrtlsdr
- python314Packages.pyrtlsdr.dist
- python314Packages.soapysdr-with-plugins
- qradiolink
- readsb
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- rtl_433
- satdump
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- trunk-recorder
- urh
- urh.dist
- welle-io

---

Error logs: `x86_64-linux`

dump1090-fa
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash DUMP1090_VERSION=10.2 showconfig dump1090 view1090 faup1090
Building with:
  Version string:   10.2
  Architecture:     x86_64
  DSP mix:          x86
  RTLSDR support:   yes
  BladeRF support:  yes
  HackRF support:   yes
  LimeSDR support:  yes
  SoapySDR support: yes
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/26ijwag856mby2pnclzwf62v2sx0715k-limesuite-23.11.0/include -I/nix/store/4bkh03q77z5mbcxy4527pmkb7nch74i5-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/26ijwag856mby2pnclzwf62v2sx0715k-limesuite-23.11.0/include -I/nix/store/4bkh03q77z5mbcxy4527pmkb7nch74i5-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/26ijwag856mby2pnclzwf62v2sx0715k-limesuite-23.11.0/include -I/nix/store/4bkh03q77z5mbcxy4527pmkb7nch74i5-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c: In function &#x27;interactiveShowData&#x27;:
interactive.c:143:23: error: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (5 chars into 4 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Werror=unterminated-string-initialization8;;]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:223: interactive.o] Error 1</pre>

rng-tools
<pre># TOTAL: 3
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to Neil Horman &lt;nhorman@tuxdriver.com&gt;,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:529: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/build/source/tests&#x27;
make[2]: *** [Makefile:664: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/build/source/tests&#x27;
make[1]: *** [Makefile:751: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source/tests&#x27;
make: *** [Makefile:1035: check-recursive] Error 1</pre>

svxlink
<pre>[ 75%] Built target AsyncSslTcpClient_demo
[ 75%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkQso.cpp.o
[ 76%] Linking CXX executable AsyncSslX509_demo
[ 76%] Built target AsyncSslX509_demo
make[2]: *** No rule to make target &#x27;/nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev/lib/librtlsdr.so&#x27;, needed by &#x27;svxlink/digital/afsk_test&#x27;.  Stop.
make[2]: *** Waiting for unfinished jobs....
[ 77%] Building CXX object svxlink/digital/CMakeFiles/afsk_test.dir/afsk_test.cpp.o
[ 77%] Linking CXX executable AsyncQtApplication_demo
[ 77%] Built target AsyncQtApplication_demo
[ 77%] Building CXX object echolib/CMakeFiles/echolib.dir/rtpacket.cpp.o
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkDispatcher.cpp.o
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkStationData.cpp.o
make[1]: *** [CMakeFiles/Makefile2:3199: svxlink/digital/CMakeFiles/afsk_test.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkProxy.cpp.o
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkDirectoryCon.cpp.o
[ 79%] Building C object echolib/CMakeFiles/echolib.dir/md5.c.o
[ 79%] Linking CXX shared library ../lib/libecholib.so
[ 79%] Built target echolib
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- dump1090-fa
- svxlink

  :white_check_mark: 53 packages built:

- abracadabra
- cubicsdr
- dabtools
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- guglielmo
- haskellPackages.rtlsdr
- haskellPackages.rtlsdr.doc
- kalibrate-rtl
- kismet
- nrsc5
- openwebrx
- openwebrx.dist
- pothos
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- python313Packages.soapysdr-with-plugins
- python314Packages.pyrtlsdr
- python314Packages.pyrtlsdr.dist
- python314Packages.soapysdr-with-plugins
- qradiolink
- readsb
- rng-tools
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- rtl_433
- satdump
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- trunk-recorder
- urh
- urh.dist

---

Error logs: `aarch64-linux`

dump1090-fa
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash DUMP1090_VERSION=10.2 showconfig dump1090 view1090 faup1090
Building with:
  Version string:   10.2
  Architecture:     aarch64
  DSP mix:          aarch64
  RTLSDR support:   yes
  BladeRF support:  yes
  HackRF support:   yes
  LimeSDR support:  yes
  SoapySDR support: yes
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_AARCH64 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/r9h70crjz6g380fm68n18fihajvd535n-libbladeRF-2025.10/include/ -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include/libhackrf -I/nix/store/md86n8l5isknzhy4kbi100zvyq99xl9i-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/2kg98kv74l8d310pv31l27nmhj34lakg-limesuite-23.11.0/include -I/nix/store/1m58mygi1z4dw7q8swy4grapzqb443fh-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_AARCH64 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/r9h70crjz6g380fm68n18fihajvd535n-libbladeRF-2025.10/include/ -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include/libhackrf -I/nix/store/md86n8l5isknzhy4kbi100zvyq99xl9i-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/2kg98kv74l8d310pv31l27nmhj34lakg-limesuite-23.11.0/include -I/nix/store/1m58mygi1z4dw7q8swy4grapzqb443fh-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_AARCH64 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/r9h70crjz6g380fm68n18fihajvd535n-libbladeRF-2025.10/include/ -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include/libhackrf -I/nix/store/md86n8l5isknzhy4kbi100zvyq99xl9i-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/2kg98kv74l8d310pv31l27nmhj34lakg-limesuite-23.11.0/include -I/nix/store/1m58mygi1z4dw7q8swy4grapzqb443fh-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c: In function &#x27;interactiveShowData&#x27;:
interactive.c:143:23: error: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (5 chars into 4 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Werror=unterminated-string-initialization8;;]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:223: interactive.o] Error 1</pre>

svxlink
<pre>[ 76%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkDirectory.cpp.o
[ 76%] Built target AsyncSslTcpClient_demo
[ 76%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkQso.cpp.o
[ 76%] Built target AsyncSslX509_demo
make[2]: *** No rule to make target &#x27;/nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev/lib/librtlsdr.so&#x27;, needed by &#x27;svxlink/digital/afsk_test&#x27;.  Stop.
make[2]: *** Waiting for unfinished jobs....
[ 77%] Building CXX object svxlink/digital/CMakeFiles/afsk_test.dir/afsk_test.cpp.o
[ 77%] Linking CXX executable AsyncQtApplication_demo
[ 77%] Building CXX object echolib/CMakeFiles/echolib.dir/rtpacket.cpp.o
make[1]: *** [CMakeFiles/Makefile2:3199: svxlink/digital/CMakeFiles/afsk_test.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkDispatcher.cpp.o
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkStationData.cpp.o
[ 78%] Built target AsyncQtApplication_demo
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkProxy.cpp.o
[ 78%] Building CXX object echolib/CMakeFiles/echolib.dir/EchoLinkDirectoryCon.cpp.o
[ 79%] Building C object echolib/CMakeFiles/echolib.dir/md5.c.o
[ 79%] Linking CXX shared library ../lib/libecholib.so
[ 79%] Built target echolib
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 10 packages failed to build:

- dump1090-fa
- gnuradio
- gnuradio.man
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- sdrangel
- trunk-recorder
- welle-io

  :white_check_mark: 24 packages built:

- cubicsdr
- kalibrate-rtl
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- python313Packages.soapysdr-with-plugins
- python314Packages.pyrtlsdr
- python314Packages.pyrtlsdr.dist
- python314Packages.soapysdr-with-plugins
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- rtl_433
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- suscan
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- urh
- urh.dist

---

Error logs: `x86_64-darwin`

dump1090-fa
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash DUMP1090_VERSION=10.2 showconfig dump1090 view1090 faup1090
/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash: line 1: sw_vers: command not found
Building with:
  Version string:   10.2
  Architecture:     x86_64
  DSP mix:          x86
  RTLSDR support:   yes
  BladeRF support:  yes
  HackRF support:   yes
  LimeSDR support:  yes
  SoapySDR support: yes
clang  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -DMISSING_NANOSLEEP -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/s65rw792rh1rgljj8xdgk97wbprdjyak-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/zmhrkcy6q6791qfnrhxqg5x296x74r73-libbladeRF-2025.10/include/ -I/nix/store/smwwc0sjmxpx8wki1zz8lfwkb8c871jv-hackrf-2024.02.1/include -I/nix/store/smwwc0sjmxpx8wki1zz8lfwkb8c871jv-hackrf-2024.02.1/include/libhackrf -I/nix/store/pamqssc8nvs09v3m84vq70vya3fwx0wc-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/spr8md56knqjpsc9sp8lyiv0jwlcrmgz-limesuite-23.11.0/include -I/nix/store/9g4la6ahwgic7zmy9n4kn0g9r9776mfb-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
clang  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -DMISSING_NANOSLEEP -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/s65rw792rh1rgljj8xdgk97wbprdjyak-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/zmhrkcy6q6791qfnrhxqg5x296x74r73-libbladeRF-2025.10/include/ -I/nix/store/smwwc0sjmxpx8wki1zz8lfwkb8c871jv-hackrf-2024.02.1/include -I/nix/store/smwwc0sjmxpx8wki1zz8lfwkb8c871jv-hackrf-2024.02.1/include/libhackrf -I/nix/store/pamqssc8nvs09v3m84vq70vya3fwx0wc-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/spr8md56knqjpsc9sp8lyiv0jwlcrmgz-limesuite-23.11.0/include -I/nix/store/9g4la6ahwgic7zmy9n4kn0g9r9776mfb-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
clang  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -DMISSING_NANOSLEEP -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/s65rw792rh1rgljj8xdgk97wbprdjyak-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/zmhrkcy6q6791qfnrhxqg5x296x74r73-libbladeRF-2025.10/include/ -I/nix/store/smwwc0sjmxpx8wki1zz8lfwkb8c871jv-hackrf-2024.02.1/include -I/nix/store/smwwc0sjmxpx8wki1zz8lfwkb8c871jv-hackrf-2024.02.1/include/libhackrf -I/nix/store/pamqssc8nvs09v3m84vq70vya3fwx0wc-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/spr8md56knqjpsc9sp8lyiv0jwlcrmgz-limesuite-23.11.0/include -I/nix/store/9g4la6ahwgic7zmy9n4kn0g9r9776mfb-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c:143:23: error: initializer-string for character array is too long, array size is 4 but initializer has size 5 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
1 error generated.
make: *** [Makefile:223: interactive.o] Error 1</pre>

welle-io
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/a5kqrf4vqb287bfs1y2k9pivy0qj729g-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/3igwakq40kvx2rkx8l2cxxyp6rbn2fap-welle-io-2.7/share/gsettings-schemas/welle-io-2.7/glib-2.0/schemas/ install
[  1%] Built target welle-io_qmlimportscan
[  1%] Built target welle-cli_autogen_timestamp_deps
[  1%] Built target welle-io_autogen_timestamp_deps
[  2%] Built target welle-cli_autogen
[  3%] Built target welle-io_autogen
[ 50%] Built target welle-cli
[100%] Built target welle-io
Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /Applications/welle-io.app
CMake Error at cmake_install.cmake:49 (file):
  file INSTALL cannot make directory &quot;/Applications/welle-io.app&quot;: Permission
  denied.

make: *** [Makefile:100: install] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 10 packages failed to build:

- dump1090-fa
- gnuradio
- gnuradio.man
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- sdrangel
- trunk-recorder
- welle-io

  :white_check_mark: 24 packages built:

- cubicsdr
- kalibrate-rtl
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- python313Packages.soapysdr-with-plugins
- python314Packages.pyrtlsdr
- python314Packages.pyrtlsdr.dist
- python314Packages.soapysdr-with-plugins
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- rtl_433
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- suscan
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- urh
- urh.dist

---

Error logs: `aarch64-darwin`

dump1090-fa
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash DUMP1090_VERSION=10.2 showconfig dump1090 view1090 faup1090
/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash: line 1: sw_vers: command not found
Building with:
  Version string:   10.2
  Architecture:     arm64
  DSP mix:          generic
  RTLSDR support:   yes
  BladeRF support:  yes
  HackRF support:   yes
  LimeSDR support:  yes
  SoapySDR support: yes
clang  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -DMISSING_NANOSLEEP -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_GENERIC -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/w4pjcvib355kid3g2npl64lbrqxq474d-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/x738qlbrkm3kg27xpdwwg36702nlxj3b-libbladeRF-2025.10/include/ -I/nix/store/0y1ffqjfnnwy5cv4kvpn6nmlzi8ckyll-hackrf-2024.02.1/include -I/nix/store/0y1ffqjfnnwy5cv4kvpn6nmlzi8ckyll-hackrf-2024.02.1/include/libhackrf -I/nix/store/g1wk9gi7ij4a86k22x6b3hfpj2k2a46a-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/1m86md0bv20w0ircy7i0crgrflykprr7-limesuite-23.11.0/include -I/nix/store/3jadq88af8273wz228pahs7gw6lj27bq-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
clang  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -DMISSING_NANOSLEEP -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_GENERIC -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/w4pjcvib355kid3g2npl64lbrqxq474d-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/x738qlbrkm3kg27xpdwwg36702nlxj3b-libbladeRF-2025.10/include/ -I/nix/store/0y1ffqjfnnwy5cv4kvpn6nmlzi8ckyll-hackrf-2024.02.1/include -I/nix/store/0y1ffqjfnnwy5cv4kvpn6nmlzi8ckyll-hackrf-2024.02.1/include/libhackrf -I/nix/store/g1wk9gi7ij4a86k22x6b3hfpj2k2a46a-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/1m86md0bv20w0ircy7i0crgrflykprr7-limesuite-23.11.0/include -I/nix/store/3jadq88af8273wz228pahs7gw6lj27bq-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
clang  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -DMISSING_NANOSLEEP -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_GENERIC -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/w4pjcvib355kid3g2npl64lbrqxq474d-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/x738qlbrkm3kg27xpdwwg36702nlxj3b-libbladeRF-2025.10/include/ -I/nix/store/0y1ffqjfnnwy5cv4kvpn6nmlzi8ckyll-hackrf-2024.02.1/include -I/nix/store/0y1ffqjfnnwy5cv4kvpn6nmlzi8ckyll-hackrf-2024.02.1/include/libhackrf -I/nix/store/g1wk9gi7ij4a86k22x6b3hfpj2k2a46a-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/1m86md0bv20w0ircy7i0crgrflykprr7-limesuite-23.11.0/include -I/nix/store/3jadq88af8273wz228pahs7gw6lj27bq-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c:143:23: error: initializer-string for character array is too long, array size is 4 but initializer has size 5 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
1 error generated.
make: *** [Makefile:223: interactive.o] Error 1</pre>

welle-io
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/m0pr5hv5mxkvsy58hhc53spv98k9mwgy-welle-io-2.7/share/gsettings-schemas/welle-io-2.7/glib-2.0/schemas/ install
[  0%] Built target welle-cli_autogen_timestamp_deps
[  1%] Built target welle-io_qmlimportscan
[  2%] Built target welle-cli_autogen
[  2%] Built target welle-io_autogen_timestamp_deps
[  3%] Built target welle-io_autogen
[ 50%] Built target welle-cli
[100%] Built target welle-io
Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /Applications/welle-io.app
CMake Error at cmake_install.cmake:49 (file):
  file INSTALL cannot make directory &quot;/Applications/welle-io.app&quot;: Permission
  denied.

make: *** [Makefile:100: install] Error 1</pre>
