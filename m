From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.entrypoints: 0.4 -> 0.4.2
Date: Fri, 30 Oct 2026 14:28:01 +0000
Message-ID: <578937.c6525183966@nixpkgs.nixlore.dev>
In-Reply-To: <578937@nixpkgs.nixlore.dev>
References: <578937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578937#issuecomment-6525183966
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578937`
Commit: [`e7ca7236c2123ad4a19f24089536869b4747dd60`](https://github.com/NixOS/nixpkgs/commit/e7ca7236c2123ad4a19f24089536869b4747dd60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7ca7236c2123ad4a19f24089536869b4747dd60..pull/578937/head))
Merge: [`dc7e67a1685759916019fb3c3f1675bed2dc0dd5`](https://github.com/NixOS/nixpkgs/commit/dc7e67a1685759916019fb3c3f1675bed2dc0dd5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41050232325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dbv0xbn8l57qwx6xhlh6j927kh23lm0z-python3.14-papermill-2.6.0 \
  /nix/store/0wwv102h4mgrwk5dylprzb1sfdxz766y-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/snanbx5z4dsacfdvard9raq743il8ja7-python3.13-dvclive-3.49.0-dist \
  /nix/store/h3l4x2ijivkqw97al0qxkqnz4jk4n1z6-python3.13-gto-1.10.1 \
  /nix/store/0hsc8dvanwbsq9npgp558mcm6bg80wjj-python3.14-pyannote-audio-4.0.7 \
  /nix/store/v0g0s4apwkgxjy0r2cac97npq01p36c0-python3.14-dvc-3.67.1-dist \
  /nix/store/avv5ic0rgwc64l7fd5fc0vw5wazs7dqx-python3.14-papermill-2.6.0-dist \
  /nix/store/lzvsjn63vpr8lyc0siqzs4k10z3gdv71-python3.14-vector-1.9.0-dist \
  /nix/store/gyp06fak5dfxixkhhdhm2gjjvkrdrn5l-python3.13-bash-kernel-0.10.0-dist \
  /nix/store/8adhs7gk95nym68p16n1piabibrkf1nq-python3.13-fastjet-3.5.2.0 \
  /nix/store/pqfacj095l38sdz29cqc9z2lcvl1jzdr-python3.13-dvc-3.67.1-dist \
  /nix/store/png5r6y1ajlpv9qicy9896nyw3yrqfng-python3.14-dvc-3.67.1 \
  /nix/store/riymv6c2ca9fsgmkk25kvy00ipnj2ayw-python3.13-gto-1.10.1-dist \
  /nix/store/g9pbjqy380s9sqgskdsb1naar3bk4zcs-python3.14-fastjet-3.5.2.0 \
  /nix/store/vs85wvkr4ar40wbr23giq3zd5pka3q59-python3.14-dvclive-3.49.0-dist \
  /nix/store/a9mik5nx74cgkqk8siqfifd6m57jyg7d-python3.14-coffea-2026.9.0 \
  /nix/store/bpgb4ab2633k6bdr4kvsyp0aznfx8axk-python3.13-dvc-3.67.1 \
  /nix/store/81rmyx9raq0x4sv43qc83qbyavqsysxd-python3.14-dvc-3.67.1-dist \
  /nix/store/0f7sg8y5qw5r3zdjzrhr08p81xyslrk7-python3.14-bash-kernel-0.10.0 \
  /nix/store/4cmyc3ipwki4zbly54hx8b9mmrwklxj5-python3.14-whisperx-3.8.6-dist \
  /nix/store/zx7gisbncaqx3p10q17ssixlpc2hl0h7-python3.13-vector-1.9.0-dist \
  /nix/store/j1igiyw35a947d8rv3g0q6vx0sankjpw-python3.13-papermill-2.6.0-dist \
  /nix/store/xjailwyizl18rdlqi0782rf22l26rkgv-python3.13-entrypoints-0.4.2 \
  /nix/store/4s47dn6zd7i0kzrfjmfwnh4spf4sbfgj-python3.13-pyannote-audio-4.0.7 \
  /nix/store/issmrlmwaf749s4gijc1237if932wa0d-whisper-ctranslate2-0.5.8 \
  /nix/store/55lb05740y0km5yc84bc2nqagy8rpvfn-python3.14-dvclive-3.49.0 \
  /nix/store/jz333dfrqqa6k8i1r44c3jl5lam04b11-python3.14-vector-1.9.0 \
  /nix/store/lg0n92jgz16fsyyjvpghzsk78pxi6ill-python3.14-dvc-3.67.1-dist \
  /nix/store/g3dyix3994dw6hfmc5x4szp851i5p2ah-python3.13-mmengine-0.10.7 \
  /nix/store/4gaarbq4xjlidcd4a4xdswzshmdyjfyj-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/29k76fspl9w2mrkvldrv6p1avfh41jlj-python3.14-whisperx-3.8.6 \
  /nix/store/3hvvl3m24q87m29bxwgvijby1vy1dlk6-python3.13-fastjet-3.5.2.0-dist \
  /nix/store/bw20p7v01fgjs719lhc2p6g5jwhq0h55-python3.14-whisperx-3.8.6-dist \
  /nix/store/30s5snykw9cyvdg32k8ag6vaf2s9x9j9-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/2ib0a36lvh0brb5vxr8vdplqxz0vh3c6-python3.14-coffea-2026.9.0-dist \
  /nix/store/dfg83jz5jb08xh2q6anp6ph3dl632vng-python3.13-whisperx-3.8.6-dist \
  /nix/store/d62jlwsydhqhgc9n71sdfmqzjb12n3fk-python3.14-bash-kernel-0.10.0-dist \
  /nix/store/w0h9g7sk6hw4waznfrdirvjn8b13g81w-python3.14-mmengine-0.10.7 \
  /nix/store/y0khj96dvdaqr9fcxgq9vwzrssqwls9s-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/5lmnldjirhfk4xahj7q9gz6c0a0y18wl-python3.14-fastjet-3.5.2.0-dist \
  /nix/store/2y0s5hnx66y258svyz1lqsghkfrn7kh0-python3.14-entrypoints-0.4.2-dist \
  /nix/store/8d0kr35921nncijhv1jp1ji10bjvwljj-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/69ba46xqcyc7kd4sap1phyqhx13ph9kh-python3.14-dvc-3.67.1 \
  /nix/store/nmgdcn75cx8dnlx78d5g12mdfsvfxpn1-python3.13-coffea-2026.9.0 \
  /nix/store/rbnkzpqc1zxgy35ycp3nj906w2zdxhv5-python3.14-mmengine-0.10.7-dist \
  /nix/store/izbwjpic68a8vkvn6w4vx9nmayvk6x9m-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/13qwggb638a0dx4x8s53wbmm317l9vxs-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/859j7656zwzhm1gzalv3hjfqvbjhw4xq-python3.13-dvclive-3.49.0 \
  /nix/store/bvaqp5yjvzif8hc5kv8cc6cggw8ygms6-python3.13-pyannote-audio-4.0.7-dist \
  /nix/store/jgh0bn0lhxkknczw7anksgrmiidiq5sn-python3.14-entrypoints-0.4.2 \
  /nix/store/g8lfcz639vdbb83vj9bqmvb0wd0py6bg-python3.14-whisperx-3.8.6 \
  /nix/store/vf5nw3blxpr08dyq538h5z7mxas3g1v6-python3.13-mmengine-0.10.7-dist \
  /nix/store/xqjmnqg0gkw6zvfmx3amcb7av9zq3da1-python3.14-pyannote-audio-4.0.7-dist \
  /nix/store/zn5ni2lwdgjj6jn3lcw9f4jdqijrn833-python3.14-dvc-3.67.1 \
  /nix/store/sq122bh9i1j7jamj252zfr1kdmdn8vcx-python3.13-entrypoints-0.4.2-dist \
  /nix/store/6g3r988rk905bg3ak020flqa72dcgc9j-xeus-cpp-0.10.0 \
  /nix/store/hh6yz31lgmyr4y75rhjzmjygfm112aj0-python3.14-gto-1.10.1 \
  /nix/store/f075w61zp0q7dvna13gnl9ngi2s7a586-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/s58aylhn761fs2zrqwc9vkfpg4bx03x2-python3.13-coffea-2026.9.0-dist \
  /nix/store/x3n22iv0pga6qls3j823ndwy6984nzzd-python3.14-gto-1.10.1-dist \
  /nix/store/rkiljyj4z2rrbb07isdc0xv6sadxqdqp-python3.13-papermill-2.6.0 \
  /nix/store/3vnydz723k3apffvd96hnk6vnrcq93fz-python3.13-bash-kernel-0.10.0 \
  /nix/store/mqn4h0m372sh4rgqyyj8bh8clmjgdn28-whisper-ctranslate2-0.5.8-dist \
  /nix/store/25dmwjaanda5bpbbz4f0ll29c3igz7nd-python3.13-whisperx-3.8.6 \
  /nix/store/xbz5sgisxzzjdd07509nw7sg0yqwbsqi-python3.13-vector-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggd951ypmmfk8xznnmwykp3sn6cxlhmb-xeus-cpp-0.10.0 \
  /nix/store/yfxxs30s15p8587ifksl39pjx2lydv44-python3.14-dvc-3.67.1 \
  /nix/store/2h4a5fjdh8p2j9c0c6jbkphdmmr4z03w-python3.13-gto-1.10.1-dist \
  /nix/store/33bv1s1gc5csz2ssv0xd8a32318w17r7-python3.14-vector-1.9.0 \
  /nix/store/lzwa683hxh91ycmmml7pjkm26p4dsz54-python3.14-vector-1.9.0-dist \
  /nix/store/rxj6d7qcs2mn8mff2g7sl14bxdfakz4j-python3.13-vector-1.9.0 \
  /nix/store/psmgha7dqkz23ks37lc7hkjmryq7pdqg-python3.13-vector-1.9.0-dist \
  /nix/store/zsq79sdwqvbv8xwbv08wmlpxdli5nnnv-whisper-ctranslate2-0.5.8 \
  /nix/store/sc9r2g6gzhxhz3qi6c4syxrz9abnyw39-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/mrf5ryylcmb0r4v17cm4rkawm7dp69dx-python3.13-dvc-3.67.1-dist \
  /nix/store/y1gs2qyg8x3pyqqipxaqyddr85m5b0fx-python3.13-whisperx-3.8.6 \
  /nix/store/qr0ml3p9v1z5r1vqvxa2kpnhxchpqwlr-python3.14-papermill-2.6.0 \
  /nix/store/wsi2lc6sqdr15216y415ygirxs8fwzrc-python3.14-whisperx-3.8.6 \
  /nix/store/lhr6k1x2inq1j7l9yww1810dhhlw3chl-python3.14-dvc-3.67.1 \
  /nix/store/sfjxawkp6bn2l98ppfmkhrccs3c3qjwp-python3.13-whisperx-3.8.6-dist \
  /nix/store/430l3fzbv34liinhv4snaclbi8pwcj2z-python3.13-coffea-2026.9.0-dist \
  /nix/store/hhpzsmqw81w95mmv4zzxs8bn6njhw1hf-python3.14-gto-1.10.1-dist \
  /nix/store/jmfbvp86rhfn6qxfmi6l1g8yrq7z46pi-python3.13-pyannote-audio-4.0.7 \
  /nix/store/k0nkdqzchv3rw50pjgp1rgy56kdvwvkq-python3.13-mmengine-0.10.7 \
  /nix/store/y4347czamgq7acnlnyzaicaa4792rvdh-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/9b5fh6dksyz4h8i428np1m9qildd9pga-python3.14-mmengine-0.10.7-dist \
  /nix/store/cndxlwv470d26nkf0q71xwzbccbv8hj3-python3.14-bash-kernel-0.10.0 \
  /nix/store/nyaiiiv9vq5by6rnwy7ms6q8kj2jjlg2-python3.14-pyannote-audio-4.0.7-dist \
  /nix/store/hxkglcqxmrd6yqd0xb3a2776f7psg3r3-python3.13-papermill-2.6.0 \
  /nix/store/wmzjcklkaa5r9iiclnn4i3b9zq50v3nw-python3.14-dvclive-3.49.0 \
  /nix/store/iycq6yv057i6xmwdxinvc4zfwdvivcxp-python3.13-mmengine-0.10.7-dist \
  /nix/store/khffwdn8fs0fvrhgpyxna66krbnjv0v8-python3.14-pyannote-audio-4.0.7 \
  /nix/store/9lq7idp9xzln62zh55x3psijhd5qmcq0-python3.14-entrypoints-0.4.2 \
  /nix/store/y3arsiim1k8dz9npi38apf80zlclwrbc-python3.13-dvclive-3.49.0-dist \
  /nix/store/nfw34vdi1nh6h8cnpcjjirr7ii6qi206-python3.14-dvc-3.67.1-dist \
  /nix/store/98b7ins7s2yk7kbp03hr1vc3afjq3bgk-python3.14-whisperx-3.8.6 \
  /nix/store/3csvaa51d08i51pnp9vi2h8fmayfzda1-python3.14-mmengine-0.10.7 \
  /nix/store/1nwr3dk0wpbk3bfp9apmrg8i1ziisbm1-python3.13-coffea-2026.9.0 \
  /nix/store/c9hgn1z8iydz634kgf3rf01q02bj8h5z-python3.13-pyannote-audio-4.0.7-dist \
  /nix/store/8spagyy0l1jzx42gpgjlzxf2qbzmkc68-python3.14-coffea-2026.9.0 \
  /nix/store/br0zjb0pzq3braslh3lfhz0vq2cqicjl-python3.14-dvc-3.67.1-dist \
  /nix/store/93w5k32a7b0wafsznk1nfvhr63925mji-python3.14-whisperx-3.8.6-dist \
  /nix/store/741lx7cpsl77n3jv27knb6r98qdbvxd5-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/8z5nas3zbwli68rra7gz79389am3vnpq-python3.13-papermill-2.6.0-dist \
  /nix/store/yjj53kx9xkdrsg2q6dg32r4mhw1mm4g2-python3.13-bash-kernel-0.10.0-dist \
  /nix/store/g1h49fc062amynm1m4fxwm4z1jhdffq0-python3.14-fastjet-3.5.2.0 \
  /nix/store/vwkmagxd6vd8xsjz8pyc36i782bf8ynp-python3.14-gto-1.10.1 \
  /nix/store/48wmzkd1priakxvs35yw0pqaglvvg8l4-python3.13-bash-kernel-0.10.0 \
  /nix/store/svirfglw79gssxgfz6lxcs29n0mi06h8-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/qkg4b2y448nhnrhz35rvzdy0fvg0mff6-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/vvanwpakvd7mvxxyzmdrdd8srhiaz13m-python3.13-entrypoints-0.4.2-dist \
  /nix/store/sxk8ymrbqack4a6yxb9i9ka1xxrakqih-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/8y7ckg63i0lqv5dja54mgcd2zarww0pg-python3.13-gto-1.10.1 \
  /nix/store/m8rxm6nyrkfd1rdqvhwn42lw27gb36aq-python3.13-fastjet-3.5.2.0 \
  /nix/store/wcywi4c3vbbdm4618wdv6d0skdh1ym04-python3.13-entrypoints-0.4.2 \
  /nix/store/6a30ikk4cjyrsbngr49hba1sxfyllnyv-python3.14-dvc-3.67.1-dist \
  /nix/store/xb0w2ggb9qrm5s5jh99qgqi553dpfbjs-python3.13-dvclive-3.49.0 \
  /nix/store/w2mgbh3jvjx3kn0bppl4z3zrxy8ikdp1-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/hgx7hxxajqncfnwwcvl74q7ci5sld7j4-python3.14-dvclive-3.49.0-dist \
  /nix/store/hb1gaprbi86sk1y6vcxv37sn0drylv5w-python3.13-fastjet-3.5.2.0-dist \
  /nix/store/4p2l2vsmjxwyschk68b4xh451gxg2ps9-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/w0klz524g2735v52nfwaf953qb1x7ybd-python3.14-bash-kernel-0.10.0-dist \
  /nix/store/279lxk9xgdbn6wgd332lxc8y2mvqgwaf-python3.14-papermill-2.6.0-dist \
  /nix/store/bac2spp11wh55zlis0vranii08jxddqf-python3.14-fastjet-3.5.2.0-dist \
  /nix/store/rgrwd1n0v7bi07dm1mw0qnzwwfskc6yj-whisper-ctranslate2-0.5.8-dist \
  /nix/store/951l6s0g9n65hsls15h9zl2ybf1p33mk-python3.13-dvc-3.67.1 \
  /nix/store/p12wimdan5cfhh14kmh44y7x5543zi8f-python3.14-entrypoints-0.4.2-dist \
  /nix/store/y4rnn0h2bccw5nbnsvlj7sy6irb54knw-python3.14-dvc-3.67.1 \
  /nix/store/f67f0f8bmqkfj1b4hddi5q13q222wgdk-python3.14-coffea-2026.9.0-dist \
  /nix/store/j1f4gybm9dwpam9b2qps9djh8y96ii0k-python3.14-whisperx-3.8.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zlfgrgi4dr9rcmwy28d5zs1qmrw5zdg1-python3.13-vector-1.9.0 \
  /nix/store/rn4f9ixvn1dzn89lhwj1a8aa2vrvaw4a-python3.13-coffea-2026.9.0 \
  /nix/store/zacyrayrkkhgpk0q30h5ifciag7gq3yn-python3.13-fastjet-3.5.2.0 \
  /nix/store/wv4qbbdwhr8k283zhm2vql4qm0bvcwxb-python3.14-mmengine-0.10.7-dist \
  /nix/store/mf7wvi1i5liw6klxgbmq89s1m15c7lpy-python3.13-mmengine-0.10.7-dist \
  /nix/store/hbgy4br0k31m6vl5h1f2ymz860hfxqc9-python3.13-mmengine-0.10.7 \
  /nix/store/z0j1rmm8mpcfjnga6bbf2rb918jjwjdz-python3.14-dvclive-3.49.0 \
  /nix/store/ghn2fskbwg2pcxx55wkvcxb15hf5b9sk-python3.14-vector-1.9.0 \
  /nix/store/radds7bcbkjijh9h1v4chmc6q3dlhszz-python3.14-coffea-2026.9.0 \
  /nix/store/5kk0z3lk9vp776q2d3l66iqa4iakni38-python3.13-gto-1.10.1-dist \
  /nix/store/4nbcdgc3pbdh1b5ramwlzq2p7cj2lsdx-python3.13-bash-kernel-0.10.0 \
  /nix/store/3hcmnrshv4afmrh25vd68509xkf1qfn7-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/9n51368dsijlp6kgrscj2cbhvqxx3gv8-python3.13-entrypoints-0.4.2-dist \
  /nix/store/njl8milmvp9b542grbshrknscnpb1ak9-python3.14-dvc-3.67.1-dist \
  /nix/store/vgk1nic0s8iwycivg2zxwrab0dwak953-python3.13-fastjet-3.5.2.0-dist \
  /nix/store/vi0j6c5f008qgzagpw5r5pdkbmx8wd9l-python3.13-whisperx-3.8.6-dist \
  /nix/store/l3mfr33k89r91523k3rkabpvgznrvvm5-python3.13-dvc-3.67.1-dist \
  /nix/store/vwl309fjaghzy9y5c1rc0q7rw8qnd2kv-python3.14-whisperx-3.8.6-dist \
  /nix/store/hzd29219vb53nxll7dqycfbnyhglr1qk-python3.14-fastjet-3.5.2.0 \
  /nix/store/x4h1xgqnpvrfymkdzwyn5wwqb3pk1acl-whisper-ctranslate2-0.5.8-dist \
  /nix/store/fxl77lrb9kfxhfxgn6g70mclif50a8q7-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/a08bgp31n1k4ss2q6617n5kikxm03k8g-python3.14-bash-kernel-0.10.0 \
  /nix/store/jmnvlpnb0z7zv3wb6gy90prg13977619-python3.14-whisperx-3.8.6-dist \
  /nix/store/v1z2yxw2r3hxsmv17wz936w7nkaschz1-python3.13-dvclive-3.49.0 \
  /nix/store/5qvpis6hxaj88krdrxfjwb7lcqjvv5n8-python3.14-pyannote-audio-4.0.7-dist \
  /nix/store/17dp4iq7m0v2ggisgzyz2y8f4r950x7q-python3.14-papermill-2.6.0-dist \
  /nix/store/sq0kmh70hpqjfc7p67zjvd0lqrpfcx5f-python3.14-entrypoints-0.4.2-dist \
  /nix/store/nv4sj8gs76g6s86hl7a39np51m6wpsv9-python3.14-dvclive-3.49.0-dist \
  /nix/store/98z0f7lk4glxyv876zcfsjclgavgxghw-python3.13-papermill-2.6.0-dist \
  /nix/store/56f8mvc50wm7xm5klvanzyigzk4p9j0g-python3.14-whisperx-3.8.6 \
  /nix/store/2sa7q7z8jz71zq4yhhvmgzb5ayasj72h-python3.14-dvc-3.67.1-dist \
  /nix/store/9bch0217065nzpgic0yf2m9jgkyhkrp4-python3.13-papermill-2.6.0 \
  /nix/store/zwwsnyy7vihvb1p6mapfmhl3hi6lcin8-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/fri326bsfmik9mnsbmwpl9n8jncr224n-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/icz8j7n7g64dp1xa89kmplvq7qhp8zv5-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/787aclflsj3ji3g5f1jdi0qjzg8a7483-python3.13-bash-kernel-0.10.0-dist \
  /nix/store/9p3l2rqfy3xiisgz57kqz8lskq8hdh5x-python3.14-gto-1.10.1-dist \
  /nix/store/fgyvlznfk6jpfdasb5f4392bc70x5bvj-python3.13-entrypoints-0.4.2 \
  /nix/store/q7jfqf6bn7xlkkwfmag743ks59p4km7j-python3.13-dvc-3.67.1 \
  /nix/store/jn9n876vlya364bg6z79vz7yq03l8n04-python3.13-coffea-2026.9.0-dist \
  /nix/store/4737gzf98iyjv1r55qpaa2mjxn9z1ipq-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/37bbymxh7gj2ks193z7mj2yijdw553qb-python3.13-vector-1.9.0-dist \
  /nix/store/5h615bhb4x78d6zh5agzijn4wi0szrxn-xeus-cpp-0.10.0 \
  /nix/store/6gmn12g1kccb0najwyc09nqdmg11ipvg-python3.13-dvclive-3.49.0-dist \
  /nix/store/4r9hlzp9qfy5fi5bhfhj0hmwk1b27nfi-python3.14-dvc-3.67.1 \
  /nix/store/zqp95vqnlxs4blm7vfah2p5rgfjv0546-python3.14-mmengine-0.10.7 \
  /nix/store/ks2gjgiq03jnq67b726qminn236bh0hm-whisper-ctranslate2-0.5.8 \
  /nix/store/pdf1yqn55l0g0dq5sma2b8y8s476rsdh-python3.14-pyannote-audio-4.0.7 \
  /nix/store/lh08hfjm8vv9s0n481nwa6yc7618zpfm-python3.14-dvc-3.67.1 \
  /nix/store/v1qp6m8gsnv8573za9017w4pcrhsxd9i-python3.13-pyannote-audio-4.0.7-dist \
  /nix/store/ihmkfcl8cgf40bv8by92gl49gd92p0z2-python3.13-whisperx-3.8.6 \
  /nix/store/5jrwm49zx8spyaj0jwc096r9acmdlyf2-python3.14-bash-kernel-0.10.0-dist \
  /nix/store/x5lb11d7jminrm2rbq871y8icp4qai63-python3.13-pyannote-audio-4.0.7 \
  /nix/store/s1ib9iax09zd570fglfyi0kj9jxcfgfz-python3.14-dvc-3.67.1 \
  /nix/store/wmcbypya42rsl7cvx9zhycjk2p8h4y2z-python3.14-vector-1.9.0-dist \
  /nix/store/q7b13sqah7ws7lg1b0wbnz57xglwjgki-python3.13-gto-1.10.1 \
  /nix/store/8i9q8xfgbxhbhyssrxzfdiml5p0i5mch-python3.14-gto-1.10.1 \
  /nix/store/cx016aisi75vqql69q4ld9bw5w528gip-python3.14-coffea-2026.9.0-dist \
  /nix/store/plmaps3r0hlwa9h2ff8qzp9zf7j1fgj1-python3.14-whisperx-3.8.6 \
  /nix/store/rc2z69iiffz4nd8mrnprdrgrrr3h81kn-python3.14-dvc-3.67.1-dist \
  /nix/store/zcxm3bchhqx65pl2jillhyaljjmgzqqp-python3.14-entrypoints-0.4.2 \
  /nix/store/6y333fkwj86xg8aw3y4kfadajn3pcvnn-python3.14-fastjet-3.5.2.0-dist \
  /nix/store/arvblcyzq3nciqasw7h8mmhbw6z9ink0-python3.14-papermill-2.6.0 \
  /nix/store/5zvdgj87fbln4r4yd3ysmnmkljwg9slk-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/j2ccycihjvaj8ccpkax82l5nkg7zgyia-python3.13-jupyter-repo2docker-2025.12.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.intake
- python314Packages.intake
- python314Packages.mmcv

  :white_check_mark: 33 packages built:

- python313Packages.bash-kernel
- dvc
- python313Packages.coffea
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.entrypoints
- python313Packages.dvc-hdfs
- python313Packages.gto
- python313Packages.fastjet
- python313Packages.jupyter-repo2docker
- python313Packages.dvclive
- python313Packages.papermill
- python313Packages.mmengine
- python313Packages.vector
- python314Packages.bash-kernel
- python313Packages.pyannote-audio
- python313Packages.whisperx
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.entrypoints
- python314Packages.dvclive
- python314Packages.gto
- python314Packages.coffea
- python314Packages.fastjet
- python314Packages.jupyter-repo2docker
- python314Packages.papermill
- python314Packages.pyannote-audio
- python314Packages.vector
- python314Packages.whisperx
- whisper-ctranslate2
- whisperx
- xeus-cpp
- python314Packages.mmengine

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.intake
- python314Packages.intake
- python314Packages.mmcv

  :white_check_mark: 33 packages built:

- python313Packages.bash-kernel
- dvc
- python313Packages.coffea
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.entrypoints
- python313Packages.dvc-hdfs
- python313Packages.gto
- python313Packages.fastjet
- python313Packages.dvclive
- python313Packages.jupyter-repo2docker
- python313Packages.papermill
- python313Packages.mmengine
- python313Packages.vector
- python313Packages.pyannote-audio
- python313Packages.whisperx
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.entrypoints
- python314Packages.bash-kernel
- python314Packages.gto
- python314Packages.coffea
- python314Packages.fastjet
- python314Packages.jupyter-repo2docker
- python314Packages.papermill
- python314Packages.mmengine
- python314Packages.vector
- python314Packages.pyannote-audio
- whisper-ctranslate2
- xeus-cpp
- python314Packages.whisperx
- whisperx

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.intake
- python313Packages.mmcv
- python314Packages.intake
- python314Packages.mmcv

  :white_check_mark: 33 packages built:

- dvc
- dvc-with-remotes
- python313Packages.bash-kernel
- python313Packages.coffea
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.entrypoints
- python313Packages.fastjet
- python313Packages.gto
- python313Packages.jupyter-repo2docker
- python313Packages.mmengine
- python313Packages.papermill
- python313Packages.pyannote-audio
- python313Packages.vector
- python313Packages.whisperx
- python314Packages.bash-kernel
- python314Packages.coffea
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.entrypoints
- python314Packages.fastjet
- python314Packages.gto
- python314Packages.jupyter-repo2docker
- python314Packages.mmengine
- python314Packages.papermill
- python314Packages.pyannote-audio
- python314Packages.vector
- python314Packages.whisperx
- whisper-ctranslate2
- whisperx
- xeus-cpp
