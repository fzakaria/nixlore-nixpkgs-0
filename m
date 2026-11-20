From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nibabel: 5.4.2 -> 5.5.0
Date: Fri, 20 Nov 2026 21:29:50 +0000
Message-ID: <590804.c7051077964@nixpkgs.nixlore.dev>
In-Reply-To: <590804@nixpkgs.nixlore.dev>
References: <590804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590804#issuecomment-7051077964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590804`
Commit: [`62a39db25b900786f6c816632acd251e62a4961a`](https://github.com/NixOS/nixpkgs/commit/62a39db25b900786f6c816632acd251e62a4961a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62a39db25b900786f6c816632acd251e62a4961a..pull/590804/head))
Merge: [`613a9c1c383fdffe82fa741aac786a94b7d816c1`](https://github.com/NixOS/nixpkgs/commit/613a9c1c383fdffe82fa741aac786a94b7d816c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44815017691/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mx3blj2rpvwli4wy1qpcfyja6s2nfnax-python3.14-nitime-0.12.1-dist \
  /nix/store/gl4fd52mb304084qxind55hnw7nbpbyq-python3.14-dipy-1.11.0 \
  /nix/store/3cxnxvhy493qyz580nnla1p0g1333vl3-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/5zhq0l8vj9ycqyls6yfddn3qhqcy7bwa-python3.14-templateflow-25.1.2 \
  /nix/store/i2m66p3757hcap586n4imim1yhswrfby-python3.14-intensity-normalization-4.0.0 \
  /nix/store/5mg1zrmdyflhrmhh9l8blca6scc38d65-python3.13-niworkflows-1.14.4 \
  /nix/store/g5v166r77vbxj7zzycwmnlsndrb6gc6l-python3.13-nilearn-0.14.1-dist \
  /nix/store/5z10f856flnb9m872qvgsca16b15y0rr-python3.13-trx-python-0.3 \
  /nix/store/z9d0pjwynhlcxkfc8qvyncxwbaqyy6f3-python3.14-templateflow-25.1.2-dist \
  /nix/store/3yqsgh4lxx2j97k7svgb5rrwn2lb692r-python3.13-fslpy-3.23.0 \
  /nix/store/k7s6ip6pyf1vaxj8w0qpx59sxc9imcdm-python3.14-fslpy-3.23.0-dist \
  /nix/store/007fknhqgad64zysjxizvwm3cm9y49pa-python3.14-nipype-1.11.0 \
  /nix/store/4qcyv4lpr8yc52mgm25m5gpwwsvnq9j7-python3.13-nitransforms-25.1.0 \
  /nix/store/f2l6l1hpm672lc2kc7hqfacpb1k2hw0i-python3.14-heudiconv-1.5.1-dist \
  /nix/store/0k961dkg1w3g9xkr5fllk7fq38xdqps0-python3.13-trx-python-0.3-dist \
  /nix/store/h7sx040jh99lhnmqslrh3mrpawh389a0-python3.13-pybids-0.22.0-dist \
  /nix/store/0cfhm43gy87ffvy9igr2xr16z27vk9gn-python3.13-nilearn-0.14.1 \
  /nix/store/d3m1l4crv4x1aa0zn2r32qfahxsmxywq-python3.13-pybids-0.22.0 \
  /nix/store/x0f4via20x14hr0hs86p4vvhg27hngz4-python3.13-dipy-1.11.0-dist \
  /nix/store/fnqidpn2h2611clmx47x7jy6fdp1pns6-python3.14-heudiconv-1.5.1 \
  /nix/store/v0fc4y0f0l7slypdg0cf341p36srihm3-python3.13-heudiconv-1.5.1 \
  /nix/store/47dj8vgq24d4xd8l6sfjrim8crq58gm1-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/mb6ydy5w1vh3sa24kdvg3zajksfgk6ln-python3.14-nipy-0.6.1-dist \
  /nix/store/lpb17m038ay4w7wq1ashmlch0c3f7s65-python3.13-skggm-0.2.8-unstable-2025-06-14 \
  /nix/store/wlj7zzblm6s0gc452xhy11dbkgxp7xh4-python3.13-dicom2nifti-2.6.2 \
  /nix/store/vq0171f13wqzm324w9fdblcd9qh2daj1-python3.13-niworkflows-1.14.4-dist \
  /nix/store/j9wpmm07hil799jajyjfgr4cxj42dd1a-python3.13-torchio-1.2.1-dist \
  /nix/store/qly5s8iv8apazf0034fggsa775bi92ba-python3.13-templateflow-25.1.2-dist \
  /nix/store/wnc4fh7x4y3cvs5h4warb1m4zjfsbcnq-python3.14-nibabel-5.5.0 \
  /nix/store/bavvb5dal352hlfazij0a5byvf7jrnlq-python3.14-fslpy-3.23.0 \
  /nix/store/lz3fxcfsfll48sgrwxpyw5pjpl01vkg4-python3.13-intensity-normalization-4.0.0 \
  /nix/store/avg1zd9lzbjxiwlk05bfwljp75r7dgjk-python3.14-multiscale-spatial-image-2.1.0-dist \
  /nix/store/nbq7lidpy8cg4684pa3ck3wjc2hyzin5-python3.14-nitransforms-25.1.0 \
  /nix/store/3n6516m4xfq4dn1a2pfsj1af9xjhr5v1-python3.13-nibabel-5.5.0-dist \
  /nix/store/i7r17xp9h29pjwbvqgzlai0a7cvrbgrj-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/v65ksaii9lp07p1c7mzyjx1qlh06462l-python3.14-nilearn-0.14.1 \
  /nix/store/bgszh02l0sn4fw4qc678vs63v9yb5h4q-python3.14-multiscale-spatial-image-2.1.0 \
  /nix/store/f99g1v1npxv3pp56n7p9q15mn0kchna7-python3.14-nibabel-5.5.0-dist \
  /nix/store/j2k72ggraqvmpfhnk2gaix5f9h4rkgxz-python3.14-trx-python-0.3 \
  /nix/store/0i3sppxrqv4pamzsm1pfkv8zxpjkay8i-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/kbxg4yc8avziw8jz703hywh2f3qmncab-python3.13-torchio-1.2.1 \
  /nix/store/z4bnz4gzadw434ngfzxdnpm23aj29j52-python3.13-nitime-0.12.1 \
  /nix/store/33r2dk2rd7r498rnza8ig0gysx3zsdrc-python3.14-nipy-0.6.1 \
  /nix/store/c6bkksrhvi561v0cx6f4mqnbl6bm5mdc-python3.13-ngff-zarr-0.43.0 \
  /nix/store/8afvfjs1lj5in4jc96xwwaxn4rm5hsmj-python3.13-multiscale-spatial-image-2.1.0 \
  /nix/store/156m7j74hav5a3wzy9b23n50l3ylhdrv-python3.14-niworkflows-1.14.4-dist \
  /nix/store/i0pv9gnnmhq37qg783fi5f9qdapcyrfg-python3.14-intensity-normalization-4.0.0-dist \
  /nix/store/n62giqwj92v9yl068kjcfvfval51fvsn-python3.13-heudiconv-1.5.1-dist \
  /nix/store/b036xi08dybq1v95cwygd0l2601x8nd9-python3.14-niworkflows-1.14.4 \
  /nix/store/zgqfig38xllv7jmdysb7v7ypaxaawflk-python3.14-dicom2nifti-2.6.2 \
  /nix/store/7swmsfm103i5ys6spb754m3xj8cd56m1-python3.14-skggm-0.2.8-unstable-2025-06-14-dist \
  /nix/store/yfiffhyc341fixgjipxwml0r7jpv235d-python3.14-trx-python-0.3-dist \
  /nix/store/drqh6xbmm3sxkdzsqw1nlssq3b2ia569-python3.14-pybids-0.22.0 \
  /nix/store/53kmv89q3vl045wcbfx9x5nmpazi4m74-python3.13-nipy-0.6.1 \
  /nix/store/1ri1bgj03qp1060daryyl0x8mi9ygna3-python3.14-pybids-0.22.0-dist \
  /nix/store/jvcd907y6d01wwk3376mp68mgkkw3wsv-python3.14-nilearn-0.14.1-dist \
  /nix/store/casd1yfzykl5al8pbgl8kqzmg4bafhdk-python3.14-skggm-0.2.8-unstable-2025-06-14 \
  /nix/store/bj113pd8ssaaa6adrypd489j8plwzkl4-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/sm1n84zkxgx4wp8ahkh45r90mr65rd4d-python3.14-nitransforms-25.1.0-dist \
  /nix/store/k7b3nsb9fa0dkcfdvz0sj2w34nsq3vqi-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/vmlaq70jadfh4mz42yy0yjq3jjwsj0a3-python3.14-nitime-0.12.1 \
  /nix/store/xrzmwmjagrkfax9giaclrb2f43h6dww2-python3.14-torchio-1.2.1 \
  /nix/store/3cyza7pp12bnpral9acx6zdq4cs9367i-python3.13-nipy-0.6.1-dist \
  /nix/store/6nilx0nblw4kc4acr6a8kbv2mib64dkw-python3.13-intensity-normalization-4.0.0-dist \
  /nix/store/pcsja741khcnlcp7d5sizkxbv1mnhqyr-python3.14-ngff-zarr-0.43.0 \
  /nix/store/nj3mgl4sp39nrybnvvkxa9mvi0nadlm8-python3.13-nitransforms-25.1.0-dist \
  /nix/store/4mic6hfsd4gd7y06s6348rg0z42l6zsm-python3.13-nibabel-5.5.0 \
  /nix/store/pkd9784sfyxnsclwm64yzv0zxs4ajqf6-python3.13-nitime-0.12.1-dist \
  /nix/store/bx5awg82hbcfbgcw72zjhbddiz1a8sq6-python3.13-ngff-zarr-0.43.0-dist \
  /nix/store/0avxb9zx5q973cwm3rkx6g1l4plw5pvy-python3.14-intensity-normalization-4.0.0 \
  /nix/store/17pw4rg7z9sy1syl1x6h13klisbx0vfa-python3.14-nipype-1.11.0-dist \
  /nix/store/6am7af8gmravim0ijl4xxxdsq0pb71rk-python3.14-dipy-1.11.0-dist \
  /nix/store/wkvx46yjba51qm7a19ak3pbv0fnyxzwn-python3.13-fslpy-3.23.0-dist \
  /nix/store/ddc44lw4f6fkb14llckrnyn4mkr2ibxi-python3.14-intensity-normalization-4.0.0-dist \
  /nix/store/rylcs44y5r4ysijyknz8i8mz6ryffw2v-python3.13-multiscale-spatial-image-2.1.0-dist \
  /nix/store/imvy0nd5285x9n90bypfsg66miflrm5r-python3.13-templateflow-25.1.2 \
  /nix/store/ayzy5cwkql1y1qfi1mim09djhnacpkrn-python3.14-ngff-zarr-0.43.0-dist \
  /nix/store/lkgscyd4hy9zpa9gj2rhc2j2nr7ichpa-python3.13-dipy-1.11.0 \
  /nix/store/gsngx98y4lx115b7wx1rd2lj459vbdic-python3.13-nipype-1.11.0 \
  /nix/store/527szrxp1ays7cpffhwvknyy8ppkyrcm-python3.13-nipype-1.11.0-dist \
  /nix/store/vjch9ilsa4gnaghwk3i11dm6ryfi6kcy-python3.14-torchio-1.2.1-dist \
  /nix/store/n48d8pxbsybynh81jiqar7ywbp1610wh-python3.13-skggm-0.2.8-unstable-2025-06-14-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15fmhbaawa62shgzwx9yad0x6b9d5lmc-python3.14-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/hgr4gxbz3xh4cbsrzhifd9vnda9j16mb-python3.14-nibabel-5.5.0 \
  /nix/store/f4qqz316v46pjbyxnn5pbidgk2d15931-python3.14-nipype-1.11.0 \
  /nix/store/lp45m9d461gj6rln3z17363cb97xsnr4-python3.14-nilearn-0.14.1 \
  /nix/store/yv3ih3i3y28ljkwbvq60b9kd5z328iqv-python3.14-nitransforms-25.1.0 \
  /nix/store/jhwq4md98gf9nik6w59inrlra2q6l8ch-python3.14-intensity-normalization-4.0.0 \
  /nix/store/ipr01j2ymil8v2yq3qdblc0pyarff0n4-python3.13-nibabel-5.5.0 \
  /nix/store/mxg1c2g6mn1jxdrvgwb7saxhas4y42gi-python3.13-nipy-0.6.1-dist \
  /nix/store/is05ma18p63dljf8zbp22iskwl7cwdk7-python3.14-nilearn-0.14.1-dist \
  /nix/store/503xbdkrd0cjlsak2kpj5csiidv2x8bb-python3.14-dipy-1.11.0 \
  /nix/store/cgkh0wvf02jk7d5a1abcs5fcp12f6rkn-python3.14-skggm-0.2.8-unstable-2025-06-14 \
  /nix/store/x2ilknd87jvica9s815zm50fay43ikbs-python3.13-fslpy-3.23.0 \
  /nix/store/vvd3w1av68zwjzgw7g3drq07mnamb8yp-python3.14-intensity-normalization-4.0.0 \
  /nix/store/aj2y9cwwm9gbl0mkbdi4j7vznqbmw1vb-python3.14-intensity-normalization-4.0.0-dist \
  /nix/store/a562xbb1hcdkvwr3c4zsq6b3jx1fq6dc-python3.14-nitime-0.12.1 \
  /nix/store/6ywknzy73v9w03hvxh6lli9a444n7q5y-python3.13-dcmstack-0.9-unstable-2024-12-05-dist \
  /nix/store/52j6h5n3v22vvwvmarmhqanxscsj1zj6-python3.13-templateflow-25.1.2-dist \
  /nix/store/p18h61cmibjlyg9hc4idkhhxbp6xkf2h-python3.13-nipype-1.11.0 \
  /nix/store/pg73p0b2rk6k4b0xk1agfdbs14358s5c-python3.13-niworkflows-1.14.4 \
  /nix/store/31yqvap4rhk7rqvy14d3lw56j50sf7kq-python3.14-intensity-normalization-4.0.0-dist \
  /nix/store/b0js4s2c7mgk3nr3vgmw2c9i8pmmq4ap-python3.13-skggm-0.2.8-unstable-2025-06-14-dist \
  /nix/store/99cws93h5ykjzwisb0kh0i5dkxdaa556-python3.13-skggm-0.2.8-unstable-2025-06-14 \
  /nix/store/bldb8fxinizlw5scpafmlr87dbfrwciq-python3.14-dipy-1.11.0-dist \
  /nix/store/3maxjy0jinyzv9zlx8a0hadc6zg0pmc3-python3.13-heudiconv-1.5.1 \
  /nix/store/0zrjg19yagp0v8girczn1wy4y7gv6s3g-python3.14-trx-python-0.3-dist \
  /nix/store/6b5awwb1a30k0k2d0lvkh4s79ix6zy99-python3.13-nitransforms-25.1.0-dist \
  /nix/store/wchid16cszmrlg9qhw1nvifq876dggmb-python3.14-nibabel-5.5.0-dist \
  /nix/store/vagm5ynq9vs0ivf7v1zki28i380fi7gg-python3.14-nitransforms-25.1.0-dist \
  /nix/store/nhv4z2qh5k9ryqa1ysnjq4k9y9q4i6hp-python3.13-dipy-1.11.0 \
  /nix/store/qpdnjshwah4l4i411qg9b6c50lvrb082-python3.13-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/qa44ndrqkd49wy5rdzsh38ygfgcdb2ql-python3.14-templateflow-25.1.2-dist \
  /nix/store/bq5l11sgzakf3kb6zd6sk6ivj59mkkqp-python3.14-pybids-0.22.0-dist \
  /nix/store/70d879cssml8ksm04n7slsbv2rrr9r1r-python3.13-niworkflows-1.14.4-dist \
  /nix/store/dymnbisx889qlnx1ryqz16slhxwgdbys-python3.14-niworkflows-1.14.4-dist \
  /nix/store/wp9w3ygy4jx2s2mq8bdlss1h9isik1md-python3.13-fslpy-3.23.0-dist \
  /nix/store/jrn54hxl6jc2yfl96ixh3n01r303lj1m-python3.13-nilearn-0.14.1 \
  /nix/store/1dhg9jlpyv4dj24klscd0cb42q1mxp1k-python3.13-dicom2nifti-2.6.2-dist \
  /nix/store/abgz551h4kldnmshfhbzxlfbzrk6v4qj-python3.13-trx-python-0.3-dist \
  /nix/store/2h6zhdqqc52lxa9vws2kd9vxsihzxpvp-python3.14-nipy-0.6.1 \
  /nix/store/jqzfnczmdy7g2ii5ln073x0vjxd82pj3-python3.13-pybids-0.22.0 \
  /nix/store/9y22b00x8nqpr00v8rzdfc06wbmf71b4-python3.13-templateflow-25.1.2 \
  /nix/store/3qp05565zzwbdrp24z0j8aqvdpkdvcr9-python3.13-heudiconv-1.5.1-dist \
  /nix/store/fx9ybha7ya3gsnmf2qvrsyjbjkyg5p3a-python3.14-heudiconv-1.5.1 \
  /nix/store/6gxjy7qix9gipql7y83bc87r05y3xfdk-python3.14-skggm-0.2.8-unstable-2025-06-14-dist \
  /nix/store/xjk34b9mcmjk3qaniwifr8im4k85az60-python3.13-intensity-normalization-4.0.0 \
  /nix/store/6wmc255xa00f9bb3rzd0sdqq6lgx7pi1-python3.13-pybids-0.22.0-dist \
  /nix/store/z3fkdblhcs72la5m16y230fgazgx1csd-python3.14-dcmstack-0.9-unstable-2024-12-05 \
  /nix/store/b2jhwkiwd2p973q7dvngyxj1s7h6fznh-python3.13-intensity-normalization-4.0.0-dist \
  /nix/store/6s361vgcis12dpj1rd1l3fi63bzibp4p-python3.14-fslpy-3.23.0-dist \
  /nix/store/53mw52zpxsmrw9yy6xrpbqxjnyslizvl-python3.14-pybids-0.22.0 \
  /nix/store/1jsycf6jgxd03kjzm2jyj098b94kpsig-python3.14-niworkflows-1.14.4 \
  /nix/store/pbkm90zg87p8hp8k5l485bskrxp0zrxn-python3.14-dicom2nifti-2.6.2 \
  /nix/store/v4jgi4sq1c33y3ab7wjb7xgy426qm3mb-python3.14-nipy-0.6.1-dist \
  /nix/store/6rmimn6ilprcfhy4fp492a7sahsyhf3n-python3.14-templateflow-25.1.2 \
  /nix/store/bawflwyk6nmdxiql3nvvjzgsdqd7igbc-python3.14-dicom2nifti-2.6.2-dist \
  /nix/store/divgggnd5jrfp5s3yyd6zsidmk69vpd3-python3.13-nipy-0.6.1 \
  /nix/store/lw8sfshx2ldn2j1xkyixhmzgrn0favvn-python3.13-dipy-1.11.0-dist \
  /nix/store/xlkc7jvbaysa0rp60vzdgd44d57jsjhd-python3.14-nitime-0.12.1-dist \
  /nix/store/7ypyglwyp8cyj8lgkp1jd2x4dszc719g-python3.13-nitransforms-25.1.0 \
  /nix/store/kqpfylwl9867r2mrxdaa5d14pyrxxf64-python3.13-nilearn-0.14.1-dist \
  /nix/store/dm5h01wb7g4mvmmlw6cyl834k5l02ncq-python3.13-nitime-0.12.1 \
  /nix/store/3g0b7ymrqpmf1qcmb07mk255m8r5m063-python3.13-nibabel-5.5.0-dist \
  /nix/store/3467a4av74d7ihwa0gr0g4yw2h2maihr-python3.14-fslpy-3.23.0 \
  /nix/store/xmih6f3a5ppnj30g7g8cvnzz05pwrvp8-python3.13-dicom2nifti-2.6.2 \
  /nix/store/cnamfq469cn10gb8y340k644rqjyp6dx-python3.13-nitime-0.12.1-dist \
  /nix/store/s6ri27q78cm6n3w527bssnhsgh419sfm-python3.13-trx-python-0.3 \
  /nix/store/3v7wd6rm3pd4fszlbxg13l4x6y8yzwzk-python3.14-heudiconv-1.5.1-dist \
  /nix/store/73rhqfsfyv1679rmpc6nh15v5j0s72dw-python3.14-trx-python-0.3 \
  /nix/store/zr4hgygs0z60ds7jc9zyqimv0bvhin29-python3.13-nipype-1.11.0-dist \
  /nix/store/a7mi6pkb27nnhm6s3xddqqynbpa3m8ny-python3.14-nipype-1.11.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.tinygrad
- python314Packages.tinygrad

  :white_check_mark: 41 packages built:

- python313Packages.dcmstack
- intensity-normalization
- python313Packages.dipy
- python313Packages.fslpy
- python313Packages.intensity-normalization
- python313Packages.heudiconv
- python313Packages.dicom2nifti
- python313Packages.nibabel
- python313Packages.ngff-zarr
- python313Packages.nipy
- python313Packages.nipype
- python313Packages.nitime
- python313Packages.nitransforms
- python313Packages.multiscale-spatial-image
- python313Packages.pybids
- python313Packages.nilearn
- python313Packages.skggm
- python313Packages.niworkflows
- python313Packages.templateflow
- python313Packages.trx-python
- python313Packages.torchio
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python314Packages.fslpy
- python314Packages.dipy
- python314Packages.intensity-normalization
- python314Packages.heudiconv
- python314Packages.nibabel
- python314Packages.ngff-zarr
- python314Packages.nipy
- python314Packages.nipype
- python314Packages.nitime
- python314Packages.nitransforms
- python314Packages.nilearn
- python314Packages.pybids
- python314Packages.skggm
- python314Packages.templateflow
- python314Packages.niworkflows
- python314Packages.torchio
- python314Packages.trx-python
- python314Packages.multiscale-spatial-image

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.tinygrad
- python314Packages.tinygrad

  :white_check_mark: 35 packages built:

- python313Packages.dcmstack
- intensity-normalization
- python313Packages.dipy
- python313Packages.fslpy
- python313Packages.intensity-normalization
- python313Packages.nibabel
- python313Packages.dicom2nifti
- python313Packages.nipy
- python313Packages.nipype
- python313Packages.nitime
- python313Packages.nitransforms
- python313Packages.heudiconv
- python313Packages.pybids
- python313Packages.nilearn
- python313Packages.templateflow
- python313Packages.skggm
- python313Packages.trx-python
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python314Packages.dipy
- python313Packages.niworkflows
- python314Packages.intensity-normalization
- python314Packages.nibabel
- python314Packages.fslpy
- python314Packages.nipy
- python314Packages.nipype
- python314Packages.nitime
- python314Packages.nitransforms
- python314Packages.heudiconv
- python314Packages.nilearn
- python314Packages.skggm
- python314Packages.pybids
- python314Packages.templateflow
- python314Packages.trx-python
- python314Packages.niworkflows

---
### `aarch64-darwin` (sandbox = true)

  :x: 37 packages failed to build:

- intensity-normalization
- python313Packages.dcmstack
- python313Packages.dicom2nifti
- python313Packages.dipy
- python313Packages.fslpy
- python313Packages.heudiconv
- python313Packages.intensity-normalization
- python313Packages.nibabel
- python313Packages.nilearn
- python313Packages.nipy
- python313Packages.nipype
- python313Packages.nitime
- python313Packages.nitransforms
- python313Packages.niworkflows
- python313Packages.pybids
- python313Packages.skggm
- python313Packages.templateflow
- python313Packages.tinygrad
- python313Packages.trx-python
- python314Packages.dcmstack
- python314Packages.dicom2nifti
- python314Packages.dipy
- python314Packages.fslpy
- python314Packages.heudiconv
- python314Packages.intensity-normalization
- python314Packages.nibabel
- python314Packages.nilearn
- python314Packages.nipy
- python314Packages.nipype
- python314Packages.nitime
- python314Packages.nitransforms
- python314Packages.niworkflows
- python314Packages.pybids
- python314Packages.skggm
- python314Packages.templateflow
- python314Packages.tinygrad
- python314Packages.trx-python
