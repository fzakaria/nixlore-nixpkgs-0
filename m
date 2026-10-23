From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygtrie: 2.5.0 -> 2.6.2
Date: Fri, 23 Oct 2026 04:38:12 +0000
Message-ID: <558777.c6357505126@nixpkgs.nixlore.dev>
In-Reply-To: <558777@nixpkgs.nixlore.dev>
References: <558777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558777#issuecomment-6357505126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558777`
Commit: [`8d2200d7b46646dab2350f1126c267c31da3a6bb`](https://github.com/NixOS/nixpkgs/commit/8d2200d7b46646dab2350f1126c267c31da3a6bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d2200d7b46646dab2350f1126c267c31da3a6bb..pull/558777/head))
Merge: [`74b72414e069f64fe2bd0bce8cbc9c20c1d0f738`](https://github.com/NixOS/nixpkgs/commit/74b72414e069f64fe2bd0bce8cbc9c20c1d0f738)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39893776881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0yrqlyq5xrkhdqwj0d0yympdk0dr25c-python3.13-dvc-3.67.1 \
  /nix/store/kis3kclsaadiq3d7iil5b1rcdiy17fdw-python3.14-scmrepo-3.6.2-dist \
  /nix/store/hx800vk43d5qf718vdwr76x6pxg18i0r-python3.14-dvclive-3.49.0-dist \
  /nix/store/q2hv518k79x0lxdggxv3zahhz045w51z-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/chnz4rxyw54lv8fspwdp56yk6bd71zgv-python3.13-pygtrie-2.6.2 \
  /nix/store/n92hg1m7crpcrqkal5i5h9lf4i6c1dfq-python3.14-dvc-3.67.1 \
  /nix/store/ixpnzn5mzgxyhn6lh7b57x5k4axghbj1-python3.14-sqltrie-0.11.2 \
  /nix/store/hl9lggm5hlzvjhxs4wdzgm80ssazy28s-python3.14-mmengine-0.10.7-dist \
  /nix/store/67n3khcr8rkacpmjxfc20105p91as0pq-python3.13-mmengine-0.10.7-dist \
  /nix/store/ql4invbjkp3fla2rvmlx5k7391i62h44-python3.14-pygtrie-2.6.2 \
  /nix/store/98029db4ln6ppn2b9rpb76q3wjblrxfr-xcompose-0.5.1 \
  /nix/store/hdb7nwcbwsj50pfvp3nh9pq8kfabmh7s-python3.14-pygtrie-2.6.2-dist \
  /nix/store/q2s7rb5v9i0q4qhb2k04l43l3vdvbsmv-python3.13-scmrepo-3.6.2-dist \
  /nix/store/gvmjbmxpay747gmcyj1yhnan8v1hhqcb-xcompose-0.5.1-dist \
  /nix/store/ysjxm4g7sbnmw1rl486538wf00nlgxmh-python3.13-dvc-data-3.18.3 \
  /nix/store/s78a5w8yryvk2p6fkizqinw2lih5792w-python3.13-python-ndn-0.5.0 \
  /nix/store/amygwnfl0iy5qsjvlb7aycxkc600b763-python3.13-dvclive-3.49.0 \
  /nix/store/jkc1kmwy7f9nzk0a7bkmc77l18ycf545-python3.14-apache-airflow-3.3.2 \
  /nix/store/82g3iqw5y77qin8vc15hkdm73rkyxh8z-python3.14-dvc-3.67.1 \
  /nix/store/xhdsfb7rkajpmpkf975k10117pzivhi6-python3.14-dvc-3.67.1-dist \
  /nix/store/n475vwbj69vbspr2khsihq01cm5imn86-python3.14-scmrepo-3.6.2 \
  /nix/store/lb3x92rsjmna38vvffh28ff2rnhr4vv3-python3.13-dvc-3.67.1-dist \
  /nix/store/09hqh6jfzrpjk405h67l6w7wqqmvv85m-python3.14-sqltrie-0.11.2-dist \
  /nix/store/2c82pwyvnsfwz50pm0m6rb84b8pba73r-python3.14-dvc-3.67.1 \
  /nix/store/m4hmkpl9c7hmyp7854xk3k6qs76qr3rr-python3.13-gto-1.10.1-dist \
  /nix/store/l5fv9sjibhwxz4chv3g370pajb790h1b-python3.13-betacode-1.1 \
  /nix/store/2wv7v991m44kfmwrf1cv4fnbfvy5xr1a-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/r4a6fxgvac41zhzhifyaqrxdjx9dan21-python3.14-betacode-1.1-dist \
  /nix/store/vif3wp928mdmpdv10mwnbw6bkj2ism00-python3.14-dvclive-3.49.0 \
  /nix/store/6jmvhcgbif10dcfbmh5wmzdzcsmwji2c-python3.14-gto-1.10.1-dist \
  /nix/store/pfi1vmxjf53nm0g1621y4dahlqqnr92g-python3.14-dvc-3.67.1-dist \
  /nix/store/9iykkx2hp3ij866a97vm7xfzv112swp5-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/3vqarva78m4m66mbv563f8d8svzh3vbc-python3.14-python-ndn-0.5.0-dist \
  /nix/store/mz0qw4z867k50vgmd6hn3gcpi6xw8cy3-python3.13-gto-1.10.1 \
  /nix/store/5az8ap3sklc1hi53y6nkk91722bpyqa0-python3.13-mmengine-0.10.7 \
  /nix/store/z8p0diksyf0vn9ljfrvsdid0f21jp483-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/xv1fqgznnl8053xn3wvdhsrg1765msg2-python3.13-sqltrie-0.11.2 \
  /nix/store/ciz7ffadp4f3fxcbzbraq6bkxc1gf7ii-python3.14-dvc-data-3.18.3-dist \
  /nix/store/pypmih501l3ykiwm15i6kkyidarrf4lh-python3.14-mmengine-0.10.7 \
  /nix/store/8sk1115crczl60b2cfv6h0hn12g87yym-python3.14-dvc-data-3.18.3 \
  /nix/store/nb1gb5rvp46gqra64nl5kq941cpg6rkf-python3.13-pygtrie-2.6.2-dist \
  /nix/store/8mxbxvbplraap1hw801k5xnlkm3w5a2k-python3.14-dvc-3.67.1-dist \
  /nix/store/hbsnnvlyw07fhh1k6pqrn4sxiabbak33-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/8pn2ycvd1d67jvswg208mp94sy0kqdxx-python3.13-python-ndn-0.5.0-dist \
  /nix/store/zmxl6pmdz3lyfg7d1x3jy6wvd6a5bb40-python3.14-betacode-1.1 \
  /nix/store/fj75ib6bmbyfzi232h60i9jc8b82qyqp-python3.13-sqltrie-0.11.2-dist \
  /nix/store/dx01iwcxy0fg8xkjxwvbabhpcj6l16fk-python3.13-betacode-1.1-dist \
  /nix/store/7n1acrg13khfw6p4h4fml69180q91sh8-python3.14-gto-1.10.1 \
  /nix/store/6vjv8ryl12cqjyrz8j0410pjmgp41a2k-python3.13-scmrepo-3.6.2 \
  /nix/store/gi8iqzx9cjlhl9ji9lha5p7r5mxxkbhc-python3.13-dvc-data-3.18.3-dist \
  /nix/store/h7w4vbc11r6sri0q1jgkkdl8wmsgwvyj-python3.13-dvclive-3.49.0-dist \
  /nix/store/jqkachcykgvvzgq2zdl217iyhsy5jcny-python3.14-python-ndn-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9x4imri042ylgqcn2dvqlka2cm4jx7fs-python3.14-sqltrie-0.11.2-dist \
  /nix/store/n816i8nxs8kmz10m532gqkmx3f9rkijd-python3.14-scmrepo-3.6.2 \
  /nix/store/z3d7r264wxcy3q6yva2lly7fj42z5krz-python3.14-gto-1.10.1-dist \
  /nix/store/5l26ckrnjr9d2r8r86ayv4hdx6wgpxlc-python3.14-sqltrie-0.11.2 \
  /nix/store/npjy41pfc36h65d8ywj2dfa56blqnrqg-python3.14-dvc-3.67.1 \
  /nix/store/hbr7hcjah759gbij8sc359lcqdhig56x-xcompose-0.5.1-dist \
  /nix/store/95kyil8psdszjdzjj21a76n5diz60hy8-python3.14-betacode-1.1-dist \
  /nix/store/gyyk3zzcnnkkrap48y5v01cacdmkja44-python3.14-apache-airflow-3.3.2 \
  /nix/store/16slxmhixp87qrkkm7bclw9gcqyvkl89-python3.13-sqltrie-0.11.2 \
  /nix/store/x3an5hhkgwcxg5imwdpzb5x74lwqdbjb-python3.13-betacode-1.1-dist \
  /nix/store/pk8qi2yy27av1fj845bmw1si56ir86bb-python3.13-dvc-data-3.18.3-dist \
  /nix/store/9adypc1l02hap5727jxxj40y8hyhqsqw-python3.14-dvc-data-3.18.3-dist \
  /nix/store/6swha2k6chj6av1xlnx1qkwr80w1ri45-python3.13-dvc-3.67.1-dist \
  /nix/store/72wdpypa5j4ib2fld82f068k5k7s21bh-python3.13-dvclive-3.49.0-dist \
  /nix/store/i8f9q8z9vdr075iwn9w42ss9m4m7rsk0-python3.14-dvc-3.67.1 \
  /nix/store/hwwdxalam6bljhqwrcdvmp7lvx7nd29q-python3.13-dvc-3.67.1 \
  /nix/store/na61varplsn1gdasxg44hdmagm8kdxsy-python3.13-sqltrie-0.11.2-dist \
  /nix/store/jvh215ipfj8cvmk9zr36bbii30babm52-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/4ihqqv7ixp2dynh44vh6bash6bfcb302-python3.14-pygtrie-2.6.2 \
  /nix/store/1jhsiwwlkmgq3s136jikrjn7dgaykja1-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/gig868p88hcl60px3i3kw37jkfjhk3n7-python3.13-scmrepo-3.6.2 \
  /nix/store/k5ypb2m9dzgz4abibyqdns35l6biv0gw-python3.13-gto-1.10.1-dist \
  /nix/store/k5z13d22v9csr2s7i7404vr9p0n26fq4-python3.14-scmrepo-3.6.2-dist \
  /nix/store/dbx1fi59cgvx356vvgds0wkl2kx2vrqn-python3.14-betacode-1.1 \
  /nix/store/ny44bh725kggf8fp03i4xf7jclpf43mx-python3.13-mmengine-0.10.7 \
  /nix/store/lqb5cmagpx7hhg7k4rlv23b378ycxv4g-python3.14-dvc-3.67.1-dist \
  /nix/store/343cv5ccs72kh759880p733sw66cjz4s-python3.14-mmengine-0.10.7 \
  /nix/store/md6cjp0iqgp6h0awldzif2pg1l98dwng-python3.13-dvc-data-3.18.3 \
  /nix/store/2brdh70wi880rgvzlrmlpfcd5c4z6yb5-python3.14-dvc-data-3.18.3 \
  /nix/store/28gz7jkv62fr0zniwfq0m908c9g4a3nm-python3.13-pygtrie-2.6.2-dist \
  /nix/store/myc07pi5c9bkzv1g4vbk757yjabdm314-python3.13-betacode-1.1 \
  /nix/store/d6vvcq0289ixd4jv8pgp9j6j11yqliza-python3.14-dvc-3.67.1-dist \
  /nix/store/lc21x6h14l733g62gjzg492in6j0h50a-python3.14-dvclive-3.49.0 \
  /nix/store/y3sf1bamrkgajwkncifb0lr1n03dzdyf-python3.13-python-ndn-0.5.0 \
  /nix/store/3ydhsjwai1a18iqa3milr3js57y6hn19-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/vfc8ql2dc1cdi3y88ywqqf7ncgk1p3mz-python3.13-python-ndn-0.5.0-dist \
  /nix/store/c7wjp8fbrmgis98lx0a9lmdc87gmyd1h-python3.14-mmengine-0.10.7-dist \
  /nix/store/himc7bvwx7b39byhzvv2qpjfashirh14-python3.13-scmrepo-3.6.2-dist \
  /nix/store/b05yi8ynxp2nmlc0q2g2naiwgsc7vqcx-python3.14-dvc-3.67.1 \
  /nix/store/2jbflr86k0bv1g57azis05n1fzsr82y6-python3.13-gto-1.10.1 \
  /nix/store/8ghcic5c6lyrfci4m3asrvmx6wz78hb0-python3.14-dvclive-3.49.0-dist \
  /nix/store/6n0q96y2f5k45bplf0nhhk7wksmx0kmh-python3.14-gto-1.10.1 \
  /nix/store/14r3daf98ski5dmc5zkwb6ba0rq1zfi1-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/jfilw507vgfq9m3h3v622m6g61jq98dm-python3.13-mmengine-0.10.7-dist \
  /nix/store/qv7i8rgj1wggzhnv99mq6v7w07bxknds-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/dfprf0cdv1bycv0qjnzspsk4wv8p9p4v-python3.14-pygtrie-2.6.2-dist \
  /nix/store/p0dhkqjsfgidn1is2ahlmir2ar50d0lh-python3.13-pygtrie-2.6.2 \
  /nix/store/9xqs9yj7vq4g58xc50sqrzhxibywd97r-python3.13-dvclive-3.49.0 \
  /nix/store/fxanxs930ndbzbpxmhhj9wb4grkag74v-xcompose-0.5.1 \
  /nix/store/2rdd5kp5zh9bihcqalpzkf8d41db5n1v-python3.14-dvc-3.67.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w2g4n245c2xp07ac57i7cc98si8qdw2a-python3.13-sqltrie-0.11.2-dist \
  /nix/store/lhsay6qvf4rz8i0vh0zl8pdgmb34pvnd-python3.14-mmengine-0.10.7-dist \
  /nix/store/ivgyc87n3v1aa6iqzn3q6haihssj0ljw-python3.13-mmengine-0.10.7-dist \
  /nix/store/x1589r2vf94rqb29864z63g561pq8js8-python3.13-mmengine-0.10.7 \
  /nix/store/i3p9yf1d9js7kh85qxk9i7r7j2iniw85-python3.14-dvclive-3.49.0 \
  /nix/store/1lqyshhpszls7g9znw01l8a0y84qdk18-python3.13-gto-1.10.1-dist \
  /nix/store/12g20vns4c52r62176jki485wmpgkvam-xcompose-0.5.1 \
  /nix/store/1vc9i5alaqnswfb9c44b77195w5g4ha0-python3.13-dvc-hdfs-3.0.0 \
  /nix/store/w122cihclkpw17is01nfllvnmps71rsx-python3.13-pygtrie-2.6.2 \
  /nix/store/zr3jf7sgaw7ijbnsc1xqkcvdk5sg3xz5-python3.14-dvc-3.67.1-dist \
  /nix/store/hgzjpnahslxzwarpkq0p1n0ca9mkgxiz-python3.14-scmrepo-3.6.2 \
  /nix/store/zwmw55hry29i6hz4b6149rwrapd33f93-python3.14-apache-airflow-3.3.2 \
  /nix/store/s6snbb6gw4xm7lwdicy54zzf34crrss1-python3.13-dvc-3.67.1-dist \
  /nix/store/ha3wh2b29m1icm1i1qsnqbylja8mnp10-python3.14-pygtrie-2.6.2-dist \
  /nix/store/vknkffyd9srzj7c4qifv6fwfvcabl9hm-python3.14-scmrepo-3.6.2-dist \
  /nix/store/f5hlvakvi9z1d14zays0mbr8lh1lay3z-python3.13-dvc-data-3.18.3 \
  /nix/store/j3kx5qj8sx6q7ffvjr8r7gszmf1kfnzm-python3.14-betacode-1.1 \
  /nix/store/likyvk8xx785xlzdds3k6m4db8ixg5qd-python3.13-dvclive-3.49.0 \
  /nix/store/kg9a1ryp8qah3xk582bsmqxcv7ma4h2d-python3.14-dvclive-3.49.0-dist \
  /nix/store/3wmc7gdmwml2v1mcrmsdd91grxdhy0xp-python3.14-pygtrie-2.6.2 \
  /nix/store/6c68p5z9nr9gr5jj8338305ymy7211vm-python3.14-dvc-3.67.1-dist \
  /nix/store/r6in74xq1jhz5r70dcpvbw5d6da0v4mm-python3.13-scmrepo-3.6.2 \
  /nix/store/hxcdxklbasrwvlq63swzvykbx27zvb8l-python3.14-dvc-hdfs-3.0.0-dist \
  /nix/store/6f35ns6gpd02lfrnm4mhdjyzvnc8whqx-python3.13-dvc-hdfs-3.0.0-dist \
  /nix/store/d17bzslx1g6ds9fjprs25k98ryrs8a8d-python3.13-pygtrie-2.6.2-dist \
  /nix/store/w3bi85ykbx1ylsihg7hcn8ls5gwbbvr1-python3.13-scmrepo-3.6.2-dist \
  /nix/store/nhv6vqyaawixxrrbqv5lzvq2bqjvvnh9-python3.14-gto-1.10.1-dist \
  /nix/store/47z5bq2d442m3szhb3yni73irs1bnd0s-xcompose-0.5.1-dist \
  /nix/store/i1djk0k4048c203qm2cl9vy01nmzm41q-python3.13-dvc-3.67.1 \
  /nix/store/ija12hmqfvr2v47wj1x9b49m4d64b9br-python3.14-dvc-hdfs-3.0.0 \
  /nix/store/9516rbxszn7mb7ak3ixcsl2lri4d7hsw-python3.14-sqltrie-0.11.2 \
  /nix/store/gs05vwa9afri49h3xrambl715rydz9xr-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/92fccn5ww3car3rfm6x9fy9bbkmc3b71-python3.13-dvclive-3.49.0-dist \
  /nix/store/qqq1qirfl0g78hi48hkg4dmz061qm4bg-python3.14-dvc-3.67.1 \
  /nix/store/icaddzg6py0qqlam4kxgcfdc1lm547k2-python3.14-mmengine-0.10.7 \
  /nix/store/mcr5gkkv0lbdlybxnzghib11gljms3ni-python3.14-betacode-1.1-dist \
  /nix/store/wyjv4n5dq8q6w71xnq4wgfy478nk7s79-python3.13-betacode-1.1-dist \
  /nix/store/rb8g3dz44jpddf7n4a2p265d142iq60v-python3.14-dvc-3.67.1 \
  /nix/store/c7gyr96c5w5svdxiwv3mb2wbvg69xcrs-python3.14-sqltrie-0.11.2-dist \
  /nix/store/z82w8s0dj3ma799b238a5g5zxzgvh9qg-python3.14-dvc-3.67.1 \
  /nix/store/511w5fsfjz5glh9xyb2a5yfsljp4gsp4-python3.13-gto-1.10.1 \
  /nix/store/kjf824wpfmfnm5w985bxnrr813095naj-python3.13-sqltrie-0.11.2 \
  /nix/store/lpjqd9xw4fxw6dpfk43p63ac3plyn860-python3.14-dvc-data-3.18.3 \
  /nix/store/kzkh5zs1gd6zcg0lhssbl8arc36w45vw-python3.14-gto-1.10.1 \
  /nix/store/xnaksl8qmk6vdbnhxpx7lbc173w0sm6c-python3.14-dvc-data-3.18.3-dist \
  /nix/store/d5605s58iwf4vg77s535aapgi94pcyk7-python3.13-dvc-data-3.18.3-dist \
  /nix/store/mi3xzgmjmrr84b2zqzhqcvrxx87n8dnl-python3.14-dvc-3.67.1-dist \
  /nix/store/3k9c8kai07iybnsg1pbdj6inzgqrgx85-python3.13-betacode-1.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.mmcv
- python313Packages.mmcv

  :white_check_mark: 26 packages built:

- apache-airflow
- python313Packages.betacode
- dvc
- dvc-with-remotes
- python313Packages.dvc-data
- python313Packages.dvc
- python313Packages.gto
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.pygtrie
- python313Packages.python-ndn
- python313Packages.scmrepo
- python313Packages.sqltrie
- python314Packages.betacode
- python314Packages.dvc
- python314Packages.dvc-data
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.gto
- python314Packages.mmengine
- python314Packages.pygtrie
- python314Packages.python-ndn
- python314Packages.scmrepo
- python314Packages.sqltrie
- xcompose
- python313Packages.mmengine

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.mmcv
- python314Packages.mmcv
- python314Packages.python-ndn

  :white_check_mark: 25 packages built:

- apache-airflow
- python313Packages.betacode
- dvc
- python313Packages.dvc-data
- dvc-with-remotes
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.gto
- python313Packages.dvclive
- python313Packages.pygtrie
- python313Packages.python-ndn
- python313Packages.scmrepo
- python313Packages.sqltrie
- python314Packages.betacode
- python314Packages.dvc
- python314Packages.dvc-data
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.gto
- python313Packages.mmengine
- python314Packages.pygtrie
- python314Packages.scmrepo
- python314Packages.sqltrie
- xcompose
- python314Packages.mmengine

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.python-ndn
- python314Packages.mmcv
- python314Packages.python-ndn

  :white_check_mark: 24 packages built:

- apache-airflow
- dvc
- dvc-with-remotes
- python313Packages.betacode
- python313Packages.dvc
- python313Packages.dvc-data
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.gto
- python313Packages.mmengine
- python313Packages.pygtrie
- python313Packages.scmrepo
- python313Packages.sqltrie
- python314Packages.betacode
- python314Packages.dvc
- python314Packages.dvc-data
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.gto
- python314Packages.mmengine
- python314Packages.pygtrie
- python314Packages.scmrepo
- python314Packages.sqltrie
- xcompose
