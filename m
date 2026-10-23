From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-autoapi: 3.8.0 -> 3.9.0
Date: Fri, 23 Oct 2026 08:01:22 +0000
Message-ID: <556936.c6360338880@nixpkgs.nixlore.dev>
In-Reply-To: <556936@nixpkgs.nixlore.dev>
References: <556936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556936#issuecomment-6360338880
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556936`
Commit: [`db6feec618e7ba8dbb4c581b3a42f6919933a7a8`](https://github.com/NixOS/nixpkgs/commit/db6feec618e7ba8dbb4c581b3a42f6919933a7a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db6feec618e7ba8dbb4c581b3a42f6919933a7a8..pull/556936/head))
Merge: [`da9adbabe13a66af6b9c684cbed3309da47bff03`](https://github.com/NixOS/nixpkgs/commit/da9adbabe13a66af6b9c684cbed3309da47bff03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39906273758/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f3v705agfhyds0cq59h31way5is2d3wq-python3.14-gym-0.26.2-dist \
  /nix/store/r2svhc0flampbbgyfa9xc6n2a5w8qa4a-python3.13-pettingzoo-1.27.0-dist \
  /nix/store/sg8nc92s4bhjg6gsgm3x673bwcii4wjk-python3.14-pallets-sphinx-themes-2.3.0-dist \
  /nix/store/fziva7b4l5zldyvq3jlv39ai2fdvmnyd-python3.14-sphinx-notfound-page-1.1.0-doc \
  /nix/store/slbbbpjsn0y7fs045licn15vixlf59nf-python3.14-pytmx-3.32-dist \
  /nix/store/4hv1zgxr69mzbsk8r6f8gl1cd89qpgc4-python3.13-pygame-gui-0.6.14-dist \
  /nix/store/ia8ahc1n5hg11vj9cr1shg478nhy8slh-20kly-1.5.2 \
  /nix/store/4mmrgk1s03rhrxylygklynmfdvpfafp8-incus-lts-7.0.2-agent_loader \
  /nix/store/m6wi3f5lpm7i4b26s2fvpzc2jjgawm1d-python3.13-vmas-1.5.2-dist \
  /nix/store/19zbvhjws8hmlbb4a1anblng1khi2khs-python3.14-napari-0.7.1-dist \
  /nix/store/zfyz1fi6f2vnd9l00liwk6kmk7f8gysv-python3.14-pyrect-0.2.0 \
  /nix/store/lr4iwh7x4scy6jwm7akhi9lj15072p4z-python3.14-pytmx-3.32 \
  /nix/store/py356gvhfsa00j7ka04sn9564jiz8a5k-nodezator-1.5.5-dist \
  /nix/store/bxyng674f8153mv8w45qsi6yk2fv8bhl-python3.14-pyautogui-0.9.53-dist \
  /nix/store/phzn6b6shs9aam3jz6x6q3s2k1cyald7-brutalmaze-1.1.1 \
  /nix/store/jz0zx98af2k0xl7rryvh7szfmhn67z8h-python3.13-sphinx-notfound-page-1.1.0 \
  /nix/store/y6c5vhllfd87c6y0c6mzcdr7fa0l48nf-python3.14-sphinxcontrib-bibtex-2.7.0-dist \
  /nix/store/m5f9mrvidrfs0l8nn8a8ivqpz0y1mqql-dnf5-5.4.6.0 \
  /nix/store/z68yh80y1f8np3fkxrdwn7wcrghpg4cd-frescobaldi-4.0.7-dist \
  /nix/store/639f6z9sdap4d7c2z475y5zrp8r6zvgy-python3.14-pygame-ce-2.5.8-dist \
  /nix/store/pqkiaj0pz5drzaq5hz5iwjknvbpwi84h-python3.14-rocm-docs-core-1.34.0 \
  /nix/store/gfpa1hr3ackci0hdq24nj28rmpfhq9y2-python3.14-pyrect-0.2.0-dist \
  /nix/store/4177bw12a4hgr4bwwhj8r3v87ca125z6-python3.13-pallets-sphinx-themes-2.3.0-dist \
  /nix/store/c8b9d86pn9amhlkl8k92fmrcra856ryv-python3.13-pygame-ce-2.5.8 \
  /nix/store/nib4kpndq6iklq23zn9r7hmp3rccxjdp-python3.14-bsuite-0.3.6-dist \
  /nix/store/ag1nbadq9rfa5nmj3km4m1lwmqlrw2gw-python3.14-pygame-gui-0.6.14-dist \
  /nix/store/74z0bs20a06rx0chz7b0b5rn9804dalr-python3.13-sphinx-notfound-page-1.1.0-dist \
  /nix/store/5b9abm27yhhmq88lgjfbdbph7bl9q9fk-python3.14-napari-0.7.1 \
  /nix/store/1ycdhdh93slv7x6c8vw4dmpfmf978455-python3.14-sphinx-autoapi-3.8.1-dist \
  /nix/store/18i3l9asksby3bpf4dav6lzs2wbm3cfl-tribler-8.4.3-dist \
  /nix/store/6n91hbibwcmb67yr8msi3pms8an66pin-python3.14-bsuite-0.3.6 \
  /nix/store/yb992aybxcka83jkbjqkmswh1nqpalna-python3.14-pallets-sphinx-themes-2.3.0 \
  /nix/store/4cy32k7fpbc8w0gg2f5cm1jmfmrawks3-frescobaldi-4.0.7 \
  /nix/store/sddgqlnp8z0y45wr14k5zvl1mg1wcnxq-python3.14-pygetwindow-0.0.9-dist \
  /nix/store/0jyz56bi8bab9yfrcwyxwffqr70qqdcm-python3.14-rocm-docs-core-1.34.0-dist \
  /nix/store/gv8qigimdbxcn2php5capbkq3ihqsg7d-khard-0.22.0-dist \
  /nix/store/rh3pbirigkm6pxiavkan3x5wf5620h2s-python3.13-pettingzoo-1.27.0 \
  /nix/store/byn0rwrn95a6la6ags5znqfm7wwpq66s-endgame-singularity-1.1-dist \
  /nix/store/66n2zlchgvff2cgk2vkr830h67snf2r1-python3.13-pygame-ce-2.5.8-dist \
  /nix/store/xfyw9yphcb95zpgvqmxwmh4zdikh9gfy-tribler-8.4.3 \
  /nix/store/vnvmbrmihmnzl5zhwbmfs1390ynim4ws-python3.13-vmas-1.5.2 \
  /nix/store/21w6crdq7af8wbvpr0if8m3xcw16ivf2-brutalmaze-1.1.1-dist \
  /nix/store/b32ncjcxxs8asb74gg55sprwydgyqaym-python3.13-sphinx-autoapi-3.8.1-dist \
  /nix/store/i0i01f2jcmvi8hgd2dvdb8vq0hcx6jwg-python3.14-sphinx-notfound-page-1.1.0 \
  /nix/store/zmr916n6280rdgcysyqdsc8v8278p5nq-incus-7.5.1-agent_loader \
  /nix/store/bgwzkidiibvavnxn9rsnbm733q3r3z35-incus-lts-7.0.2 \
  /nix/store/zlahx82ryik84yzwgckzdzyap5rnkf38-incus-lts-7.0.2-doc \
  /nix/store/n8i015fk48lngvzlbfi35v7x1a9ggs4d-python3.13-shimmy-2.0.1-dist \
  /nix/store/ky97ydmlcxdk6ki1sf6yjflfnz843x25-easyabc-1.3.8.7-unstable-2025-01-12 \
  /nix/store/szqkimxw6npbk8bs006kwk31fc7ba475-khard-0.22.0 \
  /nix/store/pjnj2i0jppv1flbhvlyw9ivv11kw8faw-pysolfc-3.4.1 \
  /nix/store/1mwbpmsilyvbir8nk0r1440ni31a2a8d-python3.14-pygame-ce-2.5.8 \
  /nix/store/h7c85fz3l0hcc0402xl2zw6azp8qc83j-python3.14-sphinx-notfound-page-1.1.0-dist \
  /nix/store/wzz5aky0qfs8isrl8c669mj0rg43n3pi-incus-7.5.1 \
  /nix/store/nqxb57vd1v39khvs7cfk8ijd7c8wgbj4-python3.13-pallets-sphinx-themes-2.3.0 \
  /nix/store/bq4h5dwdq78a1x7s49855l93k1ws7z69-python3.13-sphinxcontrib-bibtex-2.7.0 \
  /nix/store/90jykrcmnaj4kw9am754l76bffzclwmk-python3.14-gym-0.26.2 \
  /nix/store/nqvj1n5xgsqzzpxa1k814zywz6yai4nc-python3.13-sphinx-notfound-page-1.1.0-doc \
  /nix/store/vyifg1n4f4qv5ycqf0jqcy9c0anh30cq-incus-7.5.1-doc \
  /nix/store/ykzbac4rlszifli173zi1717kq0gizpn-pysolfc-3.4.1-dist \
  /nix/store/1k64q626vcq8bq6hkkcwyhnxf252sfwa-dnf5-5.4.6.0-man \
  /nix/store/74skpbz348k0n6kdzcmnnl3fgwdyz1yk-python3.13-pygame-gui-0.6.14 \
  /nix/store/0jzc75y1d9xp5g4h3ifqyx5q47ga72ql-python3.14-sphinxcontrib-bibtex-2.7.0 \
  /nix/store/8d3k2ps4pm8gdi41wvhakh8xzhfjhwq7-python3.14-sphinx-autoapi-3.8.1 \
  /nix/store/cr6jd7rf0jhjjnnqva3vr6837bzc3mam-python3.14-pygame-gui-0.6.14 \
  /nix/store/w93sk2c6g41v3ws6ddcb2zyfhz77djhg-python3.13-skrl-2.1.0 \
  /nix/store/awc02aisak1fz31r93cz3kjwdmqrds3b-lbdb-0.57 \
  /nix/store/nmicg07s6sr72vh4x7zhp2vdrz9nl0k2-endgame-singularity-1.1 \
  /nix/store/ffl49clym5rxzw1zvb2zvfjn5hggbf5j-drum-machine-2.2.0 \
  /nix/store/j8xfjhrn3k63cf85l1vai9z6x8l55ysh-python3.14-pyautogui-0.9.53 \
  /nix/store/dnv7l3js69rm8ifq11lafz8q54ah4gqh-nodezator-1.5.5 \
  /nix/store/nnxrcsgi6c9920flm9hf5a3x72llr7rr-python3.13-sphinx-autoapi-3.8.1 \
  /nix/store/xwg2v7b7jzz5qcflwvkgjh936v9ydk3f-python3.13-skrl-2.1.0-dist \
  /nix/store/p0hspamzf16dyd2sy6vwkipxjnxby36g-python3.13-shimmy-2.0.1 \
  /nix/store/gdyakb7zw7i2apyj21lnv9zfmjp67rqp-python3.14-pygetwindow-0.0.9 \
  /nix/store/8s0xidq0hixvhg13faddgmrblmawk4b3-python3.13-sphinxcontrib-bibtex-2.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywraaz7fzbhqck72pm7wd3ihym5cy4s2-incus-lts-7.0.2 \
  /nix/store/cb5nap5iv15b93arqkcv4005pdw4j5d7-python3.13-sphinx-autoapi-3.8.1-dist \
  /nix/store/x19sa138bgv4s23dj1ic4gw0pqs9s0pc-endgame-singularity-1.1-dist \
  /nix/store/r2bl3p4zf3464a8bxwla92ff9xrgbjy5-python3.13-skrl-2.1.0-dist \
  /nix/store/4skdx9z7xyr0g69dp91kh34yy0xmnc3a-incus-lts-7.0.2-doc \
  /nix/store/w7yvv5nb7kmwd6zh947wid65l5x625j0-python3.13-pettingzoo-1.27.0 \
  /nix/store/bfnlg275glns15p5nwza529fxaaxsklq-nodezator-1.5.5 \
  /nix/store/w0r2fv27n0pl13165pfrw25hr9p7swsn-python3.13-sphinx-autoapi-3.8.1 \
  /nix/store/jzhp6dkwc063k5n76km4xa6yfk6a0qm1-python3.14-pytmx-3.32 \
  /nix/store/55zkfc0xrzzjir4qdmirlcix0kb38w48-python3.13-pygame-gui-0.6.14 \
  /nix/store/zdbs1j1ngwf8063s2b9swwkklr24j6ka-python3.13-shimmy-2.0.1 \
  /nix/store/7k56k181bkkqmm3c24ml9pzp6p87533c-python3.13-tianshou-2.0.0-dist \
  /nix/store/2a4d68clz5prixbfpihhz6c6zy53dwib-incus-7.5.1-agent_loader \
  /nix/store/2wbx7b2vks7z8ndbz7b37am79yipm00s-python3.14-bsuite-0.3.6-dist \
  /nix/store/530f3wj1f5xgahzhc6650xg3p628714x-python3.14-napari-0.7.1-dist \
  /nix/store/lrvpjr5b6xwlx48r6na1lcnfkgcc0zyx-python3.14-gym-0.26.2 \
  /nix/store/22ns5yyv5vwyk80k4bfmj81s2q4qaqi2-khard-0.22.0-dist \
  /nix/store/wimhbk2d3h5i7cg4z54ghplhrs51p92z-drum-machine-2.2.0 \
  /nix/store/amgk7kad5rqwp069wzaxbjv037k697sm-nodezator-1.5.5-dist \
  /nix/store/a3ygyykidxxz4aa0rgqa5z1j6rqcwdjy-python3.13-pettingzoo-1.27.0-dist \
  /nix/store/h35ka8zbjbr5zfq0xclqrb7h30734vpp-python3.14-pytmx-3.32-dist \
  /nix/store/69kmq9skyy68b8pjc0i5cs219rbylhds-python3.14-pyautogui-0.9.53 \
  /nix/store/2341ra8zl58fv28nawfcq3wd4vxr9m3x-incus-7.5.1-doc \
  /nix/store/yc6sh2vdxmxwlp5c8h41whpfbf7vj90y-python3.13-pygame-ce-2.5.8 \
  /nix/store/fklx46q2gcmiw88y712g0kip9cnalikd-frescobaldi-4.0.7 \
  /nix/store/zjmvcmj78lga3r3agqk7ycll9xw2m7rp-python3.13-tianshou-2.0.0 \
  /nix/store/pa49dhfqkc7j5041szf9aa58gh0s96pb-python3.14-sphinx-autoapi-3.8.1-dist \
  /nix/store/javg3k2mrimih2iy0dlfx759dpvsy0dp-python3.14-pygame-ce-2.5.8-dist \
  /nix/store/gq84fz7b2p9w80wq4k7bmarq38cjxb8a-lbdb-0.57 \
  /nix/store/6ar67kl5mq7z4cka33d7jdph3pmlgwaf-python3.13-vmas-1.5.2 \
  /nix/store/4d6jqcbh57z68mkvxrl7d64pwnpyh4lx-frescobaldi-4.0.7-dist \
  /nix/store/5bnx86g6a1cg7d7zm6nfc40xn562iblx-python3.14-bsuite-0.3.6 \
  /nix/store/di002y644qbnh0yzzahgr2fjgpi26mbf-python3.14-pygetwindow-0.0.9-dist \
  /nix/store/i08v93vzhgnd4wya0idrynbn2yk97wpb-python3.13-pygame-ce-2.5.8-dist \
  /nix/store/w6al6bindpgg4qc9f6cfml1s16si5vls-incus-lts-7.0.2-agent_loader \
  /nix/store/6jwjmy7ssiv6i9a380wdjl1mwjikpw92-python3.13-sphinx-notfound-page-1.1.0-doc \
  /nix/store/wh0l1si2a5xyrj0zhpnbpjz82i36y1ml-python3.13-sphinxcontrib-bibtex-2.7.0-dist \
  /nix/store/p40hxfmi6ld7rmydzdi5zsfiipkah6a9-python3.14-pyrect-0.2.0 \
  /nix/store/m6gfdwvvq669vp3ph3i5g234g48cf4gv-python3.14-rocm-docs-core-1.34.0 \
  /nix/store/qnqpl4wqcaa7kkvqxdgiqqvz5951z6ad-endgame-singularity-1.1 \
  /nix/store/j1mzvzs1mwiz3wz8xdn23w1chkliqwv6-python3.13-shimmy-2.0.1-dist \
  /nix/store/lghhzlblf7ch35l7fmja7dn9xy26a3r2-python3.14-sphinxcontrib-bibtex-2.7.0 \
  /nix/store/ng379cbz74h58nq9n7cqn7sysj7rzqb3-python3.13-sphinx-notfound-page-1.1.0-dist \
  /nix/store/fz8rffczly6ar7bkfpq0dchnvkyfk6ih-python3.14-sphinxcontrib-bibtex-2.7.0-dist \
  /nix/store/gqf3fdniflj8gx1xqhk0srzsl08z26bl-dnf5-5.4.6.0 \
  /nix/store/am07581n4gbpj97kpvw5ffqjglcz01xy-python3.14-pyrect-0.2.0-dist \
  /nix/store/z5xxckjyfi8h9g68l950xjs88sqvv733-khard-0.22.0 \
  /nix/store/4wxlyd63zi2h7kiwr9chqjxk54zz82pl-python3.14-gym-0.26.2-dist \
  /nix/store/d13p892dkg1zbaxmqbacjgwahi2wv4gv-incus-7.5.1 \
  /nix/store/ghjwzkivha72rclaqrgj1jhvdis38q89-python3.14-pallets-sphinx-themes-2.3.0 \
  /nix/store/bvcqmwk11d0kffiz6cqjh111zcs9nkzz-python3.13-skrl-2.1.0 \
  /nix/store/42vhgi710qvwr2gq98cnvkbr1wha51zp-python3.13-pallets-sphinx-themes-2.3.0 \
  /nix/store/lj7l8hl07qzjv99sa1zhakdpfjzcw03x-python3.13-pallets-sphinx-themes-2.3.0-dist \
  /nix/store/s1ifpk1k1ly2sk1xxldy09gnb8il1h62-python3.13-pygame-gui-0.6.14-dist \
  /nix/store/a9kkmizvq0v69rq8wpysyksgdcgk70ml-python3.14-sphinx-notfound-page-1.1.0-doc \
  /nix/store/qzj6h9g2ndb104wyg4mgcvg5c22kk85j-python3.13-sphinx-notfound-page-1.1.0 \
  /nix/store/aaffhybikm2adqcwnn5nsdmagrg78p3m-python3.14-rocm-docs-core-1.34.0-dist \
  /nix/store/xi39i6d893k2kkc2ig7inyw77lws1dhq-brutalmaze-1.1.1 \
  /nix/store/fpbdqq0wlqs2mqdh2k961278cabmf5j3-python3.14-pygame-gui-0.6.14 \
  /nix/store/c76lil3jflip0lvlbql9nws434wv86qp-python3.14-pygame-gui-0.6.14-dist \
  /nix/store/1hq8ypwd8g86shwp89kkkiih2n0syd4h-brutalmaze-1.1.1-dist \
  /nix/store/mppdz65vsha94n5adkqcbm13z48h90lp-python3.14-pallets-sphinx-themes-2.3.0-dist \
  /nix/store/yn3wx41glc3z1yhdc81ncdc47yij1hiy-dnf5-5.4.6.0-man \
  /nix/store/z73myydgnflh1az8gdmllqqg9vlj4r1m-python3.14-sphinx-autoapi-3.8.1 \
  /nix/store/dnldlz5hbv39h4y723sbhykrg5db1m8h-python3.14-sphinx-notfound-page-1.1.0-dist \
  /nix/store/i8lqsjiwv900qfwirgxhahxlghpzmwj5-python3.13-vmas-1.5.2-dist \
  /nix/store/h625i3cr1pml5i5xvlfiw8f40wx45dz3-python3.14-napari-0.7.1 \
  /nix/store/j062l4a2d1jsnx54c3nx3zcs8bbbw5lw-python3.13-sphinxcontrib-bibtex-2.7.0 \
  /nix/store/v5mj49b7qfpv89rzgdk06s0qni04yjfl-20kly-1.5.2 \
  /nix/store/za0sp1vjaqld650p8nw4i5w551gnjmxq-python3.14-pyautogui-0.9.53-dist \
  /nix/store/hhlnz4w16wgrss9l85xf5lz39qxxzyi6-pysolfc-3.4.1-dist \
  /nix/store/bjk7bgxm1wpv2fxn7dlq3895w67qvf3h-python3.14-sphinx-notfound-page-1.1.0 \
  /nix/store/9fs86f465yp958ab05icpjpch6m4zfi3-python3.14-pygetwindow-0.0.9 \
  /nix/store/9r1cdd2lw0a504i7pgb1gzq0lbczyiq8-python3.14-pygame-ce-2.5.8 \
  /nix/store/mijspgn5hdydbc7gnmb5v5d294fqsw6m-pysolfc-3.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a7pvn8xw67ra769cy8d1hafczbgkrwq6-python3.13-sphinx-notfound-page-1.1.0-doc \
  /nix/store/6kwr6vyaa6qby5bfcdf9kfms2k9l331f-python3.13-sphinx-notfound-page-1.1.0 \
  /nix/store/72jzgdn611kl39qn6dqcib36radc8w1a-python3.14-bsuite-0.3.6-dist \
  /nix/store/1rf52jn8sydxkw4li84d11dzpvd7m97l-python3.14-sphinxcontrib-bibtex-2.7.0-dist \
  /nix/store/vbbq4n3zaqj9r2pma8k3212061kgi6k1-python3.14-pyrect-0.2.0 \
  /nix/store/g53pd7dl83wsgl8wvv5aprh2kzzasqbk-python3.14-pallets-sphinx-themes-2.3.0-dist \
  /nix/store/ryzjrcpd8k2fgfpcl8579mfn3kqkbvs5-python3.14-sphinxcontrib-bibtex-2.7.0 \
  /nix/store/2cisxv54aiqhi3qp35ghgdvgl3qqybgf-pysolfc-3.4.1-dist \
  /nix/store/m4p9aybw5xhihvl7wyh0yqddnwdyw1fi-python3.13-sphinx-notfound-page-1.1.0-dist \
  /nix/store/csdzalpbgggvi6sq563nfykkaiy47wh9-python3.14-pygetwindow-0.0.9-dist \
  /nix/store/d1a18l5dakvgydsmz4iygrgap70hw4y8-python3.14-gym-0.26.2-dist \
  /nix/store/8qzprxy2ba3v1y2bg5pbqkjkmz9h58kv-pysolfc-3.4.1 \
  /nix/store/ka9myp41akdwvrgv69qv3np7ab7q4fdw-python3.13-tianshou-2.0.0-dist \
  /nix/store/irbkwmd6rqckz66qn6884nb0lxbpdpqc-python3.14-tianshou-2.0.0-dist \
  /nix/store/3r179dms3mnm2fwjr5cz677wza4ja2rl-python3.14-pygame-ce-2.5.8-dist \
  /nix/store/2aqmnxb8h89dvpahhm0xbbm9gfir82m7-nodezator-1.5.5-dist \
  /nix/store/9nlhb08vl3rcaq51x41gv99zpcipzl9r-lbdb-0.57 \
  /nix/store/vfiqqbggfnnc9xg1wv3iqzi9isfz8d3l-python3.14-gym-0.26.2 \
  /nix/store/yqcj444r7w3n8ljzb2bqszbbnc12q3x9-nodezator-1.5.5 \
  /nix/store/ahm9bmg9vdl5svf39hy8av1rfnmn0fw1-python3.13-pettingzoo-1.27.0-dist \
  /nix/store/r71xx4mf5kdw41j4wf14prbw4mvxhjfz-python3.14-pygetwindow-0.0.9 \
  /nix/store/8x6r0bhvjj2kqmp0prz0l28dbfvvvpgq-python3.14-pygame-gui-0.6.14-dist \
  /nix/store/72dw6nnm6gscn8dlb0vgp1w2z0w2arq6-python3.13-pettingzoo-1.27.0 \
  /nix/store/wy2j2wd75a7lq474b1ydm6sy239y8690-python3.14-pygame-ce-2.5.8 \
  /nix/store/z1dhzn0zsabhyhzk4wkdgrv94w6svaf3-endgame-singularity-1.1-dist \
  /nix/store/39ya8nimmpsxsry92cy35br4i25balzv-python3.13-tianshou-2.0.0 \
  /nix/store/kdqki9m0w9ikx87jnx3wxrwhw15jpkgh-python3.14-bsuite-0.3.6 \
  /nix/store/rwx68d3nrf1gi8jzgicqcgybhfxn94gv-python3.14-sphinx-notfound-page-1.1.0-doc \
  /nix/store/nfxn3ampr6nmmbspc96djcy2n3hp7mmx-python3.14-pygame-gui-0.6.14 \
  /nix/store/l8wxachbks11vcj5n06x4wis8grxw31a-python3.14-sphinx-autoapi-3.8.1-dist \
  /nix/store/6i9a88gx1652hzj3x0w6za8cpd4x8vha-python3.14-pallets-sphinx-themes-2.3.0 \
  /nix/store/vrlmibra01l3aslviq32g0fk8fmg814b-endgame-singularity-1.1 \
  /nix/store/jpzjnyd4x87iadx2chc5kzj6q1j4ayvk-python3.14-pettingzoo-1.27.0-dist \
  /nix/store/9ajqdal7f1sp9hklv23jsxav4wjln4im-python3.14-pytmx-3.32-dist \
  /nix/store/0r1k3s20d3z3vdss642wx5fbx5shfnbf-python3.13-pygame-gui-0.6.14-dist \
  /nix/store/r5fhlm81lggqw29xbbfqapxf9qyw4cw3-python3.14-sphinx-autoapi-3.8.1 \
  /nix/store/zlrjc1qklmwb918bggifp853jrqjznqg-python3.14-sphinx-notfound-page-1.1.0-dist \
  /nix/store/yhdfxkm7j4k3606sjx84rbz7d85bcfqi-python3.13-sphinxcontrib-bibtex-2.7.0-dist \
  /nix/store/nsca99ni043mp63g6dhp8ra8lwkh0w1q-python3.13-sphinx-autoapi-3.8.1 \
  /nix/store/wl453k21lhnc1vyyl9l3zcwvvmpdigmb-python3.14-tianshou-2.0.0 \
  /nix/store/rwgkn5sxc3ncb4slbd5bd7dm4n0lckmz-python3.13-pallets-sphinx-themes-2.3.0 \
  /nix/store/jq3fdpkxq78ci5kaz7m4s1895rmw7hcy-python3.13-pygame-gui-0.6.14 \
  /nix/store/y91kk8c7jc6zgc73agw8cwly3jdvzm3h-python3.14-sphinx-notfound-page-1.1.0 \
  /nix/store/jwpv4dks7y95zljp44yc0498c473ww82-python3.14-pettingzoo-1.27.0 \
  /nix/store/dbh6qn01r6rgf60qbsz9zlv16zgzzb01-python3.13-sphinxcontrib-bibtex-2.7.0 \
  /nix/store/dkmragvk2d2zd3nmjz0qq3cpmy4prkq4-python3.13-sphinx-autoapi-3.8.1-dist \
  /nix/store/dfa52wq1jlyw61in74iqqwjrw2yncfni-python3.13-pygame-ce-2.5.8-dist \
  /nix/store/q3vgfnk22i2xrjrb3yih2bb5mgd5k3im-20kly-1.5.2 \
  /nix/store/8v6x61sljlcn37fngg1lbllyc7d246g2-khard-0.22.0 \
  /nix/store/7xrhn2fjjn9jqxzpza2kx4zpxfrm7kjk-python3.13-pygame-ce-2.5.8 \
  /nix/store/2jd8d1s9gdpfbq8pj2s16b4c83c4kja2-python3.13-pallets-sphinx-themes-2.3.0-dist \
  /nix/store/hx5b4kyxi6vxk9lx7chm5x3qvi43qcph-python3.14-pytmx-3.32 \
  /nix/store/vwz4v1ip31q7rl5m802xbqira00fd19j-python3.14-pyrect-0.2.0-dist \
  /nix/store/0wcjqbh6a5nq3qmvzlgmm90m0nx8ndxg-khard-0.22.0-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.sphinx-jupyterbook-latex
- python313Packages.tianshou
- python314Packages.sphinx-jupyterbook-latex

  :white_check_mark: 38 packages built:

- dnf5
- drum-machine
- easyabc
- endgame-singularity
- _20kly
- brutalmaze
- incus-lts
- khard
- incus
- nodezator
- lbdb
- pysolfc
- python313Packages.pallets-sphinx-themes
- python313Packages.pygame-ce
- python313Packages.pygame-gui
- frescobaldi
- python313Packages.pettingzoo
- python313Packages.sphinx-autoapi
- python313Packages.sphinx-notfound-page
- python313Packages.sphinxcontrib-bibtex
- python313Packages.skrl
- python313Packages.shimmy
- python313Packages.vmas
- python314Packages.gym
- python314Packages.pallets-sphinx-themes
- python314Packages.pyautogui
- python314Packages.pygame (python314Packages.pygame-ce)
- python314Packages.pygame-gui
- python314Packages.pygetwindow
- python314Packages.pyrect
- python314Packages.pytmx
- python314Packages.sphinx-autoapi
- python314Packages.sphinx-notfound-page
- python314Packages.sphinxcontrib-bibtex
- rocmPackages.rocm-docs-core
- python314Packages.bsuite
- tribler
- python314Packages.napari

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- easyabc
- python313Packages.sphinx-jupyterbook-latex
- python314Packages.sphinx-jupyterbook-latex
- tribler

  :white_check_mark: 37 packages built:

- dnf5
- drum-machine
- _20kly
- endgame-singularity
- brutalmaze
- incus
- incus-lts
- khard
- nodezator
- pysolfc
- lbdb
- python313Packages.pallets-sphinx-themes
- python313Packages.pygame-ce
- python313Packages.pygame-gui
- frescobaldi
- python313Packages.pettingzoo
- python313Packages.sphinx-autoapi
- python313Packages.sphinx-notfound-page
- python313Packages.sphinxcontrib-bibtex
- python313Packages.tianshou
- python313Packages.shimmy
- python313Packages.skrl
- python314Packages.gym
- python313Packages.vmas
- python314Packages.pallets-sphinx-themes
- python314Packages.pyautogui
- python314Packages.pygame (python314Packages.pygame-ce)
- python314Packages.pygame-gui
- python314Packages.pygetwindow
- python314Packages.pyrect
- python314Packages.napari
- python314Packages.sphinx-autoapi
- python314Packages.sphinx-notfound-page
- python314Packages.sphinxcontrib-bibtex
- rocmPackages.rocm-docs-core
- python314Packages.pytmx
- python314Packages.bsuite

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.sphinx-jupyterbook-latex
- python314Packages.sphinx-jupyterbook-latex

  :white_check_mark: 27 packages built:

- _20kly
- endgame-singularity
- khard
- lbdb
- nodezator
- pysolfc
- python313Packages.pallets-sphinx-themes
- python313Packages.pettingzoo
- python313Packages.pygame-ce
- python313Packages.pygame-gui
- python313Packages.sphinx-autoapi
- python313Packages.sphinx-notfound-page
- python313Packages.sphinxcontrib-bibtex
- python313Packages.tianshou
- python314Packages.bsuite
- python314Packages.gym
- python314Packages.pallets-sphinx-themes
- python314Packages.pettingzoo
- python314Packages.pygame (python314Packages.pygame-ce)
- python314Packages.pygame-gui
- python314Packages.pygetwindow
- python314Packages.pyrect
- python314Packages.pytmx
- python314Packages.sphinx-autoapi
- python314Packages.sphinx-notfound-page
- python314Packages.sphinxcontrib-bibtex
- python314Packages.tianshou
