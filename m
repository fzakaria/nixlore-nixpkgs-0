From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zope-hookable: 8.2 -> 8.4
Date: Mon, 26 Oct 2026 04:28:31 +0000
Message-ID: <555246.c6408242406@nixpkgs.nixlore.dev>
In-Reply-To: <555246@nixpkgs.nixlore.dev>
References: <555246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555246#issuecomment-6408242406
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555246`
Commit: [`cf9fa246b566b299106f4529418db5f03f2c1954`](https://github.com/NixOS/nixpkgs/commit/cf9fa246b566b299106f4529418db5f03f2c1954) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf9fa246b566b299106f4529418db5f03f2c1954..pull/555246/head))
Merge: [`88d80757adc0cf32dc14e395fcbca6b951556211`](https://github.com/NixOS/nixpkgs/commit/88d80757adc0cf32dc14e395fcbca6b951556211)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267137623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i1az9mqhljx27dn97ia5dc9ax6xm9v2r-python3.14-zope-security-8.3-dist \
  /nix/store/61spfvql2x9sxkzh9bsds6jdqnbimh0g-python3.14-webargs-8.7.1-dist \
  /nix/store/cr7qf80jy0a84885qh9hjjpjqh5ms0gz-python3.14-zope-lifecycleevent-6.0-dist \
  /nix/store/51c61rif6fsgmrydg84lyvmshj6ar0bg-python3.13-deform-2.0.15-dist \
  /nix/store/6pylsch3spsws4hb82c66js31yghk6k5-python3.14-zope-size-6.0 \
  /nix/store/4cmwj64ffpk8wlb7dnfvmiwp5vacqqiq-python3.14-aiohttp-apispec-3.0.0b2 \
  /nix/store/5rnbs9bjqp6q8x7wxy0gkrdj2zff5rrh-python3.13-pyramid-chameleon-0.3-dist \
  /nix/store/zsj6rl1pfwm0ycrgsd1c83qqkyls73x7-python3.14-mailman-3.3.10 \
  /nix/store/k28xijqbba5qjp488v8qf1qyxlaxqlmr-python3.13-zope-size-6.0 \
  /nix/store/pbj1hlk49fr8lq5zwx4bkn5kiq9y39bb-python3.13-cornice-6.1.0-dist \
  /nix/store/hmfbq2q8kcwwxslymn764ry2rvn63bn1-python3.13-pyipv8-3.2.1 \
  /nix/store/ypwghc7jj5vhkgvx751djfyxyv9hr9ic-python3.13-cadwyn-7.3.0 \
  /nix/store/p6wdz88y7lfkxirvjgb9cfhd6l8vrfyf-python3.13-cadwyn-7.3.0-dist \
  /nix/store/yjhnm756q7cyry2gl7lc4m2l7yws4ji2-python3.14-zope-component-7.0-dist \
  /nix/store/jn1aa5zxkaw3lh1bp87ygijx2gcv3hhm-buildbot-with-plugins-4.3.0 \
  /nix/store/al77j8bxxr6z50w0xb68ncdw3iypiy28-python3.13-pyramid-2.1-dist \
  /nix/store/6y4wrbb5v84ckijdv9ybkhs3620gc6jr-python3.13-webargs-8.7.1-dist \
  /nix/store/ffh38nqaziv2f0p3xy577wg5ic4ijddr-python3.13-zope-hookable-8.4-dist \
  /nix/store/470bzb1f0xns2qn80csandppbj0s3hl0-python3.13-deform-2.0.15 \
  /nix/store/sw9b44i2qs6fjdnxp468nxc0q0gny0w7-python3.13-pyramid-2.1 \
  /nix/store/pbhrfkwl44wc14bpcnd3pnqrgk7qfib4-python3.13-apiflask-3.1.2 \
  /nix/store/rkmx841h02hwv5vjbdk5m5krbizih70x-devpi-6.20.3 \
  /nix/store/b3ra8g1i75bmxippxj1zkd6d1ara6476-python3.14-zope-hookable-8.4-dist \
  /nix/store/98al89w1b4rl4djh15b6v53j7hk9blg6-python3.14-apiflask-3.1.2-dist \
  /nix/store/7983fzdibiq496m2hpjr5zfvm5k4224f-python3.14-pyramid-2.1 \
  /nix/store/nww4ipi06q0r2x5p27rla84426x58ni5-python3.13-slack-bolt-1.30.0 \
  /nix/store/z10c7crmnwzyzy1dbskis20cdl68wgb5-buildbot-with-plugins-4.3.0 \
  /nix/store/lf6lp3rjfg7lbd09mdvnmh86yd0yzsyh-python3.14-pypugjs-7.0.0-dist \
  /nix/store/i6bppv1pqcxk6r3qz3c98rsfxcfhk0mm-python3.14-pypugjs-7.0.0 \
  /nix/store/0z54l3rgyq06ynam7cp2dvb56l6dhn17-python3.14-slack-bolt-1.30.0-dist \
  /nix/store/saisijndw5gby0i6alxd8zqr768rsb3b-python3.14-cadwyn-7.3.0-dist \
  /nix/store/rnkf9l886k9w6ns25ppny3r8b74znspg-python3.14-cornice-6.1.0 \
  /nix/store/awhclf8y4qq50iksvkl8lsnc76ahb3r9-python3.13-pyramid-multiauth-1.1.0-dist \
  /nix/store/59p8z40xnzr1d9hqcgsbqdm0vvllvd6s-python3.14-zope-component-7.0 \
  /nix/store/splzbvs8vyq6lddsfp72pv1f9i0zwwcr-tribler-8.4.3-dist \
  /nix/store/lw40a12mdr45ik9ckaa6vh5lpkyh2y04-python3.14-apache-airflow-3.3.2 \
  /nix/store/5a1lgczjvcs49yd557b9r0rgvf15rswn-python3.14-zope-lifecycleevent-6.0 \
  /nix/store/mnj88nsx4dx8ys3nxyh2x2d706abc0ys-python3.14-pyramid-multiauth-1.1.0 \
  /nix/store/jbkdr386gmjfmixx25233gb28d68g4zx-python3.13-pyramid-jinja2-2.10.1 \
  /nix/store/8k9imylykgpp0grgfsvjx7gfcgyif4vq-python3.13-zope-lifecycleevent-6.0 \
  /nix/store/vi93im83swjy6b7kvqsig335gk8pqdr3-python3.13-zope-component-7.0-dist \
  /nix/store/fsic9kmm475qlqik7fy3p1j6crk59xxd-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/0cs05y8vqxfblplvlzjn6c29ziq98vmi-python3.14-pyramid-mako-1.1.0-dist \
  /nix/store/bkxanpl91ah9g2csdk0a54xh45wblql1-python3.14-svcs-26.2.0-dist \
  /nix/store/ayfnb4gk3x3mah4b4kckhlvan3rlvzkr-python3.14-pyramid-mako-1.1.0 \
  /nix/store/23f76vdackjknwdabalrdw3rnhsyfda0-python3.14-zope-hookable-8.4 \
  /nix/store/9caghy6ifijy8hs58rjg3smf2y3d9k37-python3.13-slack-bolt-1.30.0-dist \
  /nix/store/x7zfgvnhjsbk0mrzrs1y5qlhg891fcpj-python3.13-pypugjs-7.0.0-dist \
  /nix/store/vjh0ggkwm45lv78hfywb8ym53zn7krld-python3.13-cornice-6.1.0 \
  /nix/store/1rv9x9hil7ndi3n2my72x9nnlf9q4q70-python3.14-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/s0608mzddr87n22b1vi6683bbn1njpgw-python3.14-svcs-26.2.0 \
  /nix/store/j5lsadabi319rm0lf3pn7lb31qyv0rcq-tribler-8.4.3 \
  /nix/store/4vz67m1zvzcw9ccfd2b55q2l4pahdpc6-python3.13-apiflask-3.1.2-dist \
  /nix/store/a23k5vcm4fh33s3y7m2bvd3khs2nqq8f-python3.14-pyramid-exclog-1.1-dist \
  /nix/store/1agb2y2vcijy1i2xdqgwb6p4daz5wh97-python3.14-pyramid-multiauth-1.1.0-dist \
  /nix/store/lbc2arbvfp9gx08p0vsisyl9726s8zrm-python3.14-cornice-6.1.0-dist \
  /nix/store/imscaslyjpy6vqd5haiv8j7pqkpdi7x2-python3.13-pyramid-exclog-1.1-dist \
  /nix/store/frf4dhfy9mwf33vm17kv9fcrp0s0swjp-python3.14-zope-size-6.0-dist \
  /nix/store/3ira3gj62sl5xcxq0hmy7cci7xa4rvca-python3.13-pyramid-chameleon-0.3 \
  /nix/store/rs126i4v281y7dpy69ljgp2wafb05y3k-python3.14-pyipv8-3.2.1 \
  /nix/store/lzansfxlgjj9imwx0fbd1j038r6kl7al-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/lhn97kqbpsj0k33kv66a278rq7ha6zpz-python3.13-webargs-8.7.1 \
  /nix/store/4v570k8q4l2nvc9kaqci30riybzzi532-python3.13-svcs-26.2.0 \
  /nix/store/nj8j7929lyqqyh1pmbmzk71nk0ikyzwg-python3.14-devpi-server-6.20.3 \
  /nix/store/cq68msq36j2xizamzvj77qkchfhhryaj-python3.13-zope-security-8.3-dist \
  /nix/store/519b0way8yvf2hmppql9c4gdqawmh60w-python3.13-zope-lifecycleevent-6.0-dist \
  /nix/store/p53x2jy2zfl271vq5ak3zr68zqw914dn-python3.13-pypugjs-7.0.0 \
  /nix/store/p45k2y272icr7x3ha9r1ma585i31rxwk-devpi-client-7.2.1 \
  /nix/store/c2g9jalbilavsl8d4rzfbbpmh5mmrqqi-python3.14-webargs-8.7.1 \
  /nix/store/x5i2chand2hz94idciml2llw26r9jqj0-python3.14-devpi-server-6.20.3-dist \
  /nix/store/slwcgc3xhb1wf38ddrcqf6zkc3wcjc92-python3.13-zope-component-7.0 \
  /nix/store/cjxd2rflyjk4n8hwb74bwjjv5dck871c-python3.13-zope-security-8.3 \
  /nix/store/i4dypwvsz0l911mrxd28a16lkvx4s1kv-python3.14-deform-2.0.15 \
  /nix/store/wk1yscp01v800x4xcy65smp9mv7xfd2h-python3.13-svcs-26.2.0-dist \
  /nix/store/ydy40389rg9mn7hhzv89f36171gx7bpf-python3.14-pyipv8-3.2.1-dist \
  /nix/store/3hk8kl4j1fijys2zszvs1z21mmygrxn2-python3.14-pyramid-exclog-1.1 \
  /nix/store/14qyyzrg5jp7wlb0vkp6a00as22acn6d-python3.14-pyramid-chameleon-0.3-dist \
  /nix/store/lky1fy1yn02x5pcw2pglwydqh72jpzqp-python3.14-pyramid-2.1-dist \
  /nix/store/5vl5138fnvhq6y813rgig6lnql3ay3qz-python3.14-zope-security-8.3 \
  /nix/store/p9i2qhzasn0g40jndb6a4lyssjx0wxq4-devpi-client-7.2.1-dist \
  /nix/store/8aj8l8qpcmjghc26vrhi6bp3i9a3i0bp-buildbot-4.3.0 \
  /nix/store/4jv13m7nmiij84nhbsk3as54zxwvzklv-python3.13-pyramid-exclog-1.1 \
  /nix/store/ch97q7jik0sghzprhrazxj2ja2ws9nm6-python3.14-apiflask-3.1.2 \
  /nix/store/wdf1l339gm3i18dahjnaz93na24388xx-python3.13-pyramid-mako-1.1.0-dist \
  /nix/store/dpyd2qqj565p163a3x7lhiila7ai5lzh-python3.14-deform-2.0.15-dist \
  /nix/store/sbwsamhq0s1yv2f8sk2bmcbcdc2b6lsz-python3.14-cadwyn-7.3.0 \
  /nix/store/ab5dgrpb4vf3frkpivnvrpfwygxhbfmm-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/8mspk032jqc5qy6hjzi7l5dka362nmnk-python3.13-pyipv8-3.2.1-dist \
  /nix/store/4w6n9j5agxm6073wiqn1g0v9r745iz2h-python3.13-aiohttp-apispec-3.0.0b2 \
  /nix/store/ibrcpwpb4azlj9ri5w177507hbpl55hb-python3.14-slack-bolt-1.30.0 \
  /nix/store/sy6yrqi70gc6sk0kry8sdgmglc5ihyyl-python3.13-zope-size-6.0-dist \
  /nix/store/is5mdz9bxk5digrn8cjkg9b867as2kyh-python3.14-pyramid-jinja2-2.10.1-dist \
  /nix/store/ifk6acrzml7m7jhw5rfasgs9vn148aaq-python3.13-pyramid-multiauth-1.1.0 \
  /nix/store/svjky29s8var86f7xvxlprhj2xqki26h-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/s9n6375ias4q287wl8nxyy327qszaa06-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/i03r650pkcspkgv80m4vlpr7l25ia6ix-python3.13-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/fwznihxija49f5y23cp10221ihiqdkig-python3.13-zope-hookable-8.4 \
  /nix/store/wa80v9vi1h8y8cbq11rshdxbg1d94zzh-buildbot-4.3.0-dist \
  /nix/store/r6029nzqvs399k3b3izwsppjpbf333vf-python3.13-pyramid-jinja2-2.10.1-dist \
  /nix/store/x0f2658r1gbs10vahcn41wcx88ykd2cr-python3.13-pyramid-mako-1.1.0 \
  /nix/store/4sb3nayvy77vbjb1jk3m9rqn5726x8bx-python3.14-pyramid-chameleon-0.3 \
  /nix/store/900sz43zl7axcwkrxmj0zi3ahh4wkbpg-python3.14-mailman-3.3.10-dist \
  /nix/store/84y2d6gl466153snjcp9izaqmibiqc4a-python3.14-pyramid-jinja2-2.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8g0p1pri3431wybs3s3k9q0l2cidpc18-python3.14-pyramid-multiauth-1.1.0 \
  /nix/store/rq553rim9ygpczlci2if9jbwrw8q6y1s-python3.13-zope-component-7.0 \
  /nix/store/8h1z52d82vg1kr22hj21bkz1ynz35g3f-python3.14-webargs-8.7.1-dist \
  /nix/store/ypbyqwckqzd2z8m6zd8zny70jfcgb895-python3.13-aiohttp-apispec-3.0.0b2 \
  /nix/store/ima5lb7n4m99rlf0bjkdjdfhasvd5pbh-python3.14-zope-security-8.3 \
  /nix/store/81xf6w1s1flvvgm5arhk58qjkisq633g-python3.13-zope-hookable-8.4 \
  /nix/store/rfy514d66wv3bdrwc1wl97ci7j0cf8yf-python3.13-devpi-server-6.20.3-dist \
  /nix/store/sh9b66rhcavkihpm758zybv5b45xpjx2-python3.13-pyramid-mako-1.1.0 \
  /nix/store/2i5mnkakp3g08wzmlgc7aj832jgslcfr-python3.14-pyramid-mako-1.1.0-dist \
  /nix/store/lm83w8f4wcq4d2wa5qv4yy95yv79mznz-python3.14-deform-2.0.15-dist \
  /nix/store/z8a9m4ijgiaa7225a2qigxbl458b9awl-python3.14-apache-airflow-3.3.2 \
  /nix/store/lkihv12c0kxpmf3libcsc9xjdc4qghyy-python3.13-pyipv8-3.2.1 \
  /nix/store/nz15kigzw1f0730lm6diiyzc2v99paa3-python3.13-cornice-6.1.0 \
  /nix/store/64jp4p7fb2b2bdisdyz1jj2y0683ivg2-python3.14-svcs-26.2.0-dist \
  /nix/store/psnka35qnfzc27wdfzx9kq2hxhg9k4g8-python3.14-webargs-8.7.1 \
  /nix/store/crv5lpsb9nj2lwy99ns4awawbcizzg59-python3.14-zope-lifecycleevent-6.0-dist \
  /nix/store/1g2dagw6s1r9yzwk9ay85ybkfnp9k3na-python3.13-zope-lifecycleevent-6.0 \
  /nix/store/glngpzf583j8nwdicgbp1v7ifvwq7nhy-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/0hgr3kvcrc6ys7jzgcw8hwywad2j1nly-python3.13-slack-bolt-1.30.0-dist \
  /nix/store/65y08qalxcji73rj1yjx6swzla3r5hjp-python3.13-pyramid-multiauth-1.1.0-dist \
  /nix/store/dh4frl1wnv764c5945ihhbxlw98iqi3a-python3.13-webargs-8.7.1 \
  /nix/store/vw73nzm5hpjdw409fg8drbj27svx24li-python3.13-pyramid-2.1-dist \
  /nix/store/rgbibwk9zg6r80rqghg273r43w3kp0yr-python3.13-zope-size-6.0 \
  /nix/store/zf1gq22kmj01ckf00kjwgx1ykzyb5rzc-python3.13-zope-security-8.3 \
  /nix/store/5kvnr5srr5g65i1bisi4z6vqk69d0yd4-python3.13-cadwyn-7.3.0-dist \
  /nix/store/z5zlsri8vr05yrr2qj9rmqny3vvbl3ib-python3.13-pyipv8-3.2.1-dist \
  /nix/store/sqm2z2hd63sl8mp4c8jpp4cwlswf78ly-python3.14-svcs-26.2.0 \
  /nix/store/2zd7x9hd821kmgsff4f648hsxzxl4d8k-python3.13-pyramid-mako-1.1.0-dist \
  /nix/store/yapxbllf3kkm53hrns3c0wyvmn0c342x-python3.14-mailman-3.3.10-dist \
  /nix/store/92vxa0cqg3x55b8ij1cpxngvvg8q5g8m-python3.14-slack-bolt-1.30.0-dist \
  /nix/store/4cxjkfk2l6v4csc8czgq0im8apnhkzjb-python3.14-cornice-6.1.0-dist \
  /nix/store/fn0zyykrgwsfwva4jbn01lnmq0cqmb52-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/w3yiz5fpq2pcznbxq98716ndvwxfnvml-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/m8sf25779c3wjlvspr7f02mc0jhd6y6r-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/09p2z4n0ppg7rg64jgn554qf0y9s0l38-python3.14-cadwyn-7.3.0 \
  /nix/store/x3sv3xz38mfx38n4ia78b4mr4q7c0hfp-python3.14-pyramid-2.1-dist \
  /nix/store/mbdk828k5fgvrxbr5m7mp9cdc208wgma-python3.14-zope-component-7.0 \
  /nix/store/g63rlgzb9mysz05vjq4a8ibbf4kiib6w-python3.14-deform-2.0.15 \
  /nix/store/0p5f2vgpmlpymr1vn66j9m8j93x6j5ms-python3.13-zope-lifecycleevent-6.0-dist \
  /nix/store/zsb5cnz0yvzhycdcrwpa0xm7380g8754-python3.13-zope-hookable-8.4-dist \
  /nix/store/fgqg6xpimfp0s7njmbq2mhqi9q6sbspk-python3.13-pyramid-exclog-1.1-dist \
  /nix/store/npbyp5f7g3dn3h98ghy0qnkxf3z2cspf-python3.14-pyramid-chameleon-0.3-dist \
  /nix/store/w38bpw16z45k5yzv39ghmb6xqamzdwdr-python3.13-slack-bolt-1.30.0 \
  /nix/store/7nvc7lvzrhq42c9ar0vig9xs89rjsclz-python3.14-pyramid-chameleon-0.3 \
  /nix/store/89g7rxvxf2bhiwnq6fvz3ch4h71b691w-python3.13-apiflask-3.1.2-dist \
  /nix/store/vm3p76d0kgvkqzhxlxwvakjf6i8y3ka5-python3.14-pyramid-exclog-1.1-dist \
  /nix/store/283f9v1k67vf46xdaib376rnmvmgmpqc-python3.13-zope-component-7.0-dist \
  /nix/store/za633xgz5jzrbfqlb2cr6f7kxhk4wy7m-python3.13-deform-2.0.15 \
  /nix/store/abcx27cc9jblq9bmnq32n5qd0k2h7ilx-python3.14-pyramid-2.1 \
  /nix/store/0v2fn021ii4j9h2n30yw0vvi5awraip1-python3.13-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/zjw32a6lfyrzgvnhibbiiiqldf54a2sp-python3.14-pyramid-jinja2-2.10.1 \
  /nix/store/65w2b1symk5kjz3j64dc4clyf3l2ib5v-python3.14-zope-security-8.3-dist \
  /nix/store/pmj7ghmmp81w0z7q6rf0b0pphym364ay-python3.14-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/9lhq4fwms8mfl6jymr7i173hjfb1sl5k-python3.13-cadwyn-7.3.0 \
  /nix/store/sk3r05zzbdwqd4prfrpfjv1gk33xdmih-python3.14-slack-bolt-1.30.0 \
  /nix/store/h5fq3sxpavry7fma525dkdvximpisvgj-python3.14-aiohttp-apispec-3.0.0b2 \
  /nix/store/hy2akd74c8h01hyhiwl9xaz8nj17k5g5-python3.14-zope-hookable-8.4-dist \
  /nix/store/z90ax83py14k9lfh10lsywsmwcf32914-python3.13-pypugjs-7.0.0-dist \
  /nix/store/9da2rywdzi7ra9wy85i704m9wnkryx0n-python3.13-webargs-8.7.1-dist \
  /nix/store/684rkj71vqxqklb2j3fjdna8ffa3vw75-python3.14-apiflask-3.1.2 \
  /nix/store/a9282pzs1adr7ksp203s0lx77mmpk5hx-python3.13-pyramid-multiauth-1.1.0 \
  /nix/store/sss0vhn1pg4h5zjk9acf1izy5svihcr9-python3.13-zope-size-6.0-dist \
  /nix/store/bpb11lgsg0xxl0wp8a2k8fjnawqjirhf-python3.14-zope-hookable-8.4 \
  /nix/store/8z9z5yl04yjk6z1i7w9y1g812yacxcki-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/smbq6v82jabl6lf7kxxghkdq0f2r3pkd-python3.14-pyramid-exclog-1.1 \
  /nix/store/15ag6nhnkzrdib8z4shb33b0z4bc0f6r-python3.13-pyramid-exclog-1.1 \
  /nix/store/rfd9vqrzc2ai85508dwjpwgc6d3s2lq1-python3.14-pyipv8-3.2.1 \
  /nix/store/hvqpc8nb3c2z9blsr8lrnkdnpvcyl1xf-python3.14-pypugjs-7.0.0-dist \
  /nix/store/n26zaqxrwkkddjd05q14kn9y16d7p07b-python3.14-zope-lifecycleevent-6.0 \
  /nix/store/gqlvifkg3abpdjwg1nbwlrr9127i8hy3-python3.13-zope-security-8.3-dist \
  /nix/store/2x8b1qacj0naazzzr4ypbcbrigvwnxna-python3.13-svcs-26.2.0 \
  /nix/store/jyjs1df70dkd3ci2jmvff3f4wwghz7vz-python3.14-zope-size-6.0-dist \
  /nix/store/rg51w6z9zk9rrzcymfsm5yf8f97n0wda-python3.13-pypugjs-7.0.0 \
  /nix/store/c99nlqvnzn7s24c3mcpmr72s8xr8zdkr-python3.14-zope-component-7.0-dist \
  /nix/store/c965ip3cwd6aaapgfm7scllnnl25q3ql-python3.14-pyramid-multiauth-1.1.0-dist \
  /nix/store/9nc8dxni6hspbqh2y7i0yxz36bnc8v09-python3.14-pyramid-mako-1.1.0 \
  /nix/store/3j4wcv8fixq8fs98mh2n8im7zwj0rhfn-python3.13-deform-2.0.15-dist \
  /nix/store/pv9iglkfs6ha88d3m8d2241zapv391qx-python3.13-apiflask-3.1.2 \
  /nix/store/i8vqfm71c1k5skh15d1fzf91xbl90qfs-python3.13-pyramid-jinja2-2.10.1 \
  /nix/store/b4c28kqn6kwyfhnhlwrl2s267x91bwz5-python3.13-cornice-6.1.0-dist \
  /nix/store/ijrvn40y0hq40hkq1arz1x6sfzyhkpc0-python3.13-pyramid-jinja2-2.10.1-dist \
  /nix/store/f4dfq2z2jl4h115x79a57z9zf7yalipk-python3.14-cornice-6.1.0 \
  /nix/store/q220mrnkngjzyqibnv1f5674583n3wjf-python3.14-pypugjs-7.0.0 \
  /nix/store/bs09fawxpw52dgr3yz3ahqyzdbvi8sd4-python3.14-apiflask-3.1.2-dist \
  /nix/store/jqfmfr27bnvj09z9aa2xxg96cd5bv3y2-python3.14-pyramid-jinja2-2.10.1-dist \
  /nix/store/cy4s8grsndi86mys8xsz556na8w739k5-python3.14-cadwyn-7.3.0-dist \
  /nix/store/24m3jxnwj6apmfhxcrdiwk3xxq4z5vgn-python3.13-devpi-server-6.20.3 \
  /nix/store/0kfrx5zgih5a6zfyl6yj3dfddjr0l8jv-python3.14-pyipv8-3.2.1-dist \
  /nix/store/yrs1lcykaizxdh1wlwd85mm78nj7907x-python3.13-svcs-26.2.0-dist \
  /nix/store/dix5l6nmxvxs5va0ik8flaxr4v4z8q0a-python3.14-zope-size-6.0 \
  /nix/store/b3b06hr8djw0dd0gjwkjf29ih9dsrd4m-python3.13-pyramid-chameleon-0.3 \
  /nix/store/wy89lc3fwsc1x8bp9f7ylbiq46kv5aqx-python3.13-pyramid-2.1 \
  /nix/store/1n1scxv1x1i31pzdvgrf9v9x66qz7dci-python3.14-mailman-3.3.10 \
  /nix/store/4dlj2vf9zrip99ckavrkdn8j7269s3lc-python3.13-pyramid-chameleon-0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jkjvvnb4c0vkvx38kmsmrgmbzdi73f9-python3.13-pyramid-chameleon-0.3 \
  /nix/store/lajk3nwxcfvvcqb96523dgih2c6hl5d8-python3.13-pyramid-multiauth-1.1.0-dist \
  /nix/store/m6hr4z1mkdd5znyglsangncljzzcl4l5-python3.14-pyramid-chameleon-0.3-dist \
  /nix/store/rysx3jzhbqjr0g4fnarwpdwsjpsjxh28-python3.13-pyramid-jinja2-2.10.1 \
  /nix/store/zbsn598b7hp16sxabh2w95zahvsx6ymi-python3.14-pyramid-mako-1.1.0-dist \
  /nix/store/9vpnrclixk8f3dpkmhl155l6bz8jff2s-python3.14-pyramid-jinja2-2.10.1 \
  /nix/store/yb1vg4bn6ak6jgf1r26zsgvsbl2ly3lx-python3.13-svcs-26.2.0 \
  /nix/store/x5xqc76vq4yqxakpl59gbps9vn50ic57-python3.13-pyramid-2.1-dist \
  /nix/store/7ff29dvmpbxsxanc5m2lj5z3fzyx6bd3-python3.13-pyramid-mako-1.1.0 \
  /nix/store/f8zkjglpfmjhkf7ibdjg2hh5mbq0izpl-python3.14-cornice-6.1.0-dist \
  /nix/store/h2dcphbnvgidb8l8mia9dafp5bxiv7l8-python3.14-pyramid-jinja2-2.10.1-dist \
  /nix/store/wjjin1cqwkkh3yh1chxa9nhr2rw1lls1-python3.14-zope-component-7.0 \
  /nix/store/dzqzwdsb4vsgc4y5ncxz9x3754npv0b7-python3.13-zope-lifecycleevent-6.0-dist \
  /nix/store/kxxj4xhi0nghhbl1xllyircp2fp7i1lz-python3.13-zope-component-7.0 \
  /nix/store/i5bzfsfxin69kgvaafmknkj989fkpq3a-python3.14-pyramid-2.1 \
  /nix/store/4f068kjg4xgm6f558k7v2ccabm65m0sy-python3.14-pypugjs-7.0.0 \
  /nix/store/r7f2fk93qq9nlr0593klx2b5vrbvv2pz-python3.13-zope-size-6.0 \
  /nix/store/z2qzx99f52hfm04w02rvfssmazfc867r-python3.14-zope-component-7.0-dist \
  /nix/store/x0i0lfix7kgmw9m0x4mrqq2881i58lb8-python3.14-apache-airflow-3.3.2 \
  /nix/store/ydymbcavw60g4w0y66s93i04hqfs41mb-python3.13-zope-security-8.3 \
  /nix/store/m8a99rmnpbmwn7cn62i2h6mkncx3znsw-python3.14-zope-security-8.3 \
  /nix/store/9i8d018mlpiqz4jcnq9iwrsc69fk533j-python3.13-zope-hookable-8.4 \
  /nix/store/kh6xrzcv6f1y9nsahszwkhq1a7q48hlk-python3.14-zope-lifecycleevent-6.0-dist \
  /nix/store/y49bvrcvwmpxmja1x9vgf3iqi3ln24nh-python3.14-zope-hookable-8.4 \
  /nix/store/wky2b7ci66wfjqyws3v0c9b9mv0d9gdh-python3.14-zope-size-6.0 \
  /nix/store/zysgk35dnn3gbbjrq8gcza66165s2rr1-python3.14-pypugjs-7.0.0-dist \
  /nix/store/2wkcfpnappxs46ydzlmwwdvh73xhcc9c-python3.14-pyramid-exclog-1.1-dist \
  /nix/store/b2mirj75x5r5k8n18ikffn3r6pq87w18-python3.13-cadwyn-7.3.0 \
  /nix/store/xlqdhz5kgkfp56z1hn52p2fa0pjqrb5x-python3.14-zope-security-8.3-dist \
  /nix/store/42rincl42jkiiqlgb0qrparz7pv1w82g-python3.13-pyramid-mako-1.1.0-dist \
  /nix/store/qkbf5qrmgfhlwxvczmip7rb1rvv3y77w-python3.13-zope-lifecycleevent-6.0 \
  /nix/store/321hkg1hk58ki6mjbq7916srff9380qy-python3.13-pyramid-2.1 \
  /nix/store/xi4zaw1yw57nw83gj7k396wx70v505gy-python3.13-pypugjs-7.0.0 \
  /nix/store/fpr1s7ly781d0jnl60axwm80zqymh2i7-python3.13-zope-security-8.3-dist \
  /nix/store/mp42qw2ky0wn3pz130jfnz5lc0w8w3la-python3.14-pyramid-chameleon-0.3 \
  /nix/store/8a1554xc4wjxzxf2brrvz1v1kj0vdspm-python3.14-cadwyn-7.3.0 \
  /nix/store/rj567ib3bkbf3y1iriqymjmi73gqbgk9-python3.13-pyramid-jinja2-2.10.1-dist \
  /nix/store/3z6lpsnh3zv17hda0w80gax8bxwz57fw-python3.13-zope-size-6.0-dist \
  /nix/store/9fy9cpgh32rl5ifjy5g5pyn10nip93rv-python3.13-zope-component-7.0-dist \
  /nix/store/9539j8ladphwnmlwzqnfgc9964vszryk-python3.13-cadwyn-7.3.0-dist \
  /nix/store/55h46crhw777b0x1msvyq5p1scxcg75g-python3.14-deform-2.0.15 \
  /nix/store/1dmsfcb1l2zp89qgfd2v4dand9k1lhvg-python3.13-deform-2.0.15-dist \
  /nix/store/avdcfj7q43kkzl1kf6rvnwgax1ryqhn1-python3.14-zope-size-6.0-dist \
  /nix/store/v46mngrgl2kvnszrgl7mvjm46h3rxq3q-python3.13-zope-hookable-8.4-dist \
  /nix/store/302866d3ma9d2ihndvxdwxkcid1v9q1x-python3.13-pypugjs-7.0.0-dist \
  /nix/store/bzilb8r27q6dsl9hxgsjqcxsfwag5g7m-python3.14-apache-airflow-3.3.2-dist \
  /nix/store/44h5v5i3hgmw4hzx2mgfdhi4i6am2gw4-python3.14-svcs-26.2.0 \
  /nix/store/223wj3s5g9h0nviapkz7fv38bsrd3ady-python3.13-cornice-6.1.0 \
  /nix/store/rq0h331yp7gv649nawv0w3bfaalhv3rj-python3.13-deform-2.0.15 \
  /nix/store/kckccpkk5yn66srll8ykzr5plx4rxyi9-python3.14-zope-hookable-8.4-dist \
  /nix/store/nr2mf1gxkbs8nmap0hybk6ywp5x0f1sv-python3.14-pyramid-multiauth-1.1.0 \
  /nix/store/b0c2s7j25xisz8kqlzz6yihbk5nrqw93-python3.13-svcs-26.2.0-dist \
  /nix/store/ax59yyz0iap17h9dg3gs8vnzq9qlwgnb-python3.13-pyramid-multiauth-1.1.0 \
  /nix/store/r7mkm2m75h4qklqaals61r494zd0kajj-python3.14-svcs-26.2.0-dist \
  /nix/store/lw5yf4v52m9q00hbvngkhk3w7bqy9hgb-python3.14-zope-lifecycleevent-6.0 \
  /nix/store/drkh5cn95gkji19ax5la9d25cb0896ab-python3.13-pyramid-exclog-1.1 \
  /nix/store/m2yspq9xs1rf945abk69y75czjd3kfc9-python3.14-pyramid-exclog-1.1 \
  /nix/store/fb9adqqakhqsa67hspnar0j3r71b2rkb-python3.14-pyramid-2.1-dist \
  /nix/store/jh91wanphf26irpls952i0csslj69vbl-python3.13-cornice-6.1.0-dist \
  /nix/store/2n1387rbrh86l4d37s6k2zc454rl4hl4-python3.14-deform-2.0.15-dist \
  /nix/store/7d045yzpfvx2vz9fkwl6ziq69n13p8q6-python3.14-cadwyn-7.3.0-dist \
  /nix/store/qwhbaz5crw8fjkd324dl5qrjagg020xm-python3.14-pyramid-mako-1.1.0 \
  /nix/store/8x0wf5asphwgqmcf0x8a1nv6n6hzjj55-python3.14-cornice-6.1.0 \
  /nix/store/p7l43y4v4in1zf0fvqbpd9lwfn6i4jj5-python3.13-pyramid-exclog-1.1-dist \
  /nix/store/waf5bw9z4hf6gcxfzjxsrc4ya3xjw33n-python3.13-pyramid-chameleon-0.3-dist \
  /nix/store/1s2xkfrwgdffcyssb11062x6616bkp32-python3.14-pyramid-multiauth-1.1.0-dist
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.cypherpunkpay
- python313Packages.devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-web
- python313Packages.pyramid-beaker
- python314Packages.cypherpunkpay
- python314Packages.devpi-web
- python314Packages.pyramid-beaker

  :white_check_mark: 53 packages built:

- buildbot (buildbotPackages.buildbot)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-full (buildbotPackages.buildbot-full)
- devpi-server
- apache-airflow
- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python313Packages.aiohttp-apispec
- python313Packages.apiflask
- python313Packages.cornice
- python313Packages.deform
- python313Packages.cadwyn
- python313Packages.pyipv8
- python313Packages.pyramid
- python313Packages.pyramid-chameleon
- python313Packages.pypugjs
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.pyramid-multiauth
- python313Packages.pyramid-exclog
- python313Packages.svcs
- python313Packages.webargs
- python313Packages.zope-component
- python313Packages.zope-hookable
- python313Packages.zope-lifecycleevent
- python313Packages.zope-security
- python313Packages.zope-size
- python314Packages.aiohttp-apispec
- python314Packages.apiflask
- python314Packages.cadwyn
- python314Packages.cornice
- python313Packages.slack-bolt
- python314Packages.deform
- python314Packages.devpi-server
- python314Packages.pyipv8
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.pyramid-multiauth
- python314Packages.slack-bolt
- python314Packages.svcs
- python314Packages.webargs
- python314Packages.zope-component
- python314Packages.zope-hookable
- python314Packages.zope-lifecycleevent
- python314Packages.zope-security
- python314Packages.zope-size
- tribler
- python314Packages.devpi-ldap
- devpi-client

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- devpi-server
- devpi-client
- python313Packages.cypherpunkpay
- python313Packages.pyramid-beaker
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.cypherpunkpay
- python314Packages.pyramid-beaker
- tribler

  :white_check_mark: 47 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python313Packages.aiohttp-apispec
- python313Packages.apiflask
- apache-airflow
- python313Packages.cadwyn
- python313Packages.cornice
- python313Packages.deform
- python313Packages.devpi-server
- python313Packages.devpi-ldap
- python313Packages.pyipv8
- python313Packages.pyramid
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-exclog
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.pyramid-multiauth
- python313Packages.pypugjs
- python313Packages.svcs
- python313Packages.zope-component
- python313Packages.zope-hookable
- python313Packages.zope-lifecycleevent
- python313Packages.zope-security
- python313Packages.zope-size
- python313Packages.webargs
- python314Packages.aiohttp-apispec
- python314Packages.apiflask
- python314Packages.cornice
- python314Packages.cadwyn
- python314Packages.deform
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.pyramid-multiauth
- python314Packages.pyipv8
- python314Packages.svcs
- python314Packages.webargs
- python314Packages.zope-component
- python314Packages.zope-hookable
- python314Packages.zope-lifecycleevent
- python314Packages.zope-security
- python314Packages.zope-size
- python313Packages.slack-bolt
- python314Packages.slack-bolt

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.cypherpunkpay
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python313Packages.pyramid-beaker
- python314Packages.cypherpunkpay
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.pyramid-beaker

  :white_check_mark: 33 packages built:

- apache-airflow
- python313Packages.cadwyn
- python313Packages.cornice
- python313Packages.deform
- python313Packages.pypugjs
- python313Packages.pyramid
- python313Packages.pyramid-chameleon
- python313Packages.pyramid-exclog
- python313Packages.pyramid-jinja2
- python313Packages.pyramid-mako
- python313Packages.pyramid-multiauth
- python313Packages.svcs
- python313Packages.zope-component
- python313Packages.zope-hookable
- python313Packages.zope-lifecycleevent
- python313Packages.zope-security
- python313Packages.zope-size
- python314Packages.cadwyn
- python314Packages.cornice
- python314Packages.deform
- python314Packages.pypugjs
- python314Packages.pyramid
- python314Packages.pyramid-chameleon
- python314Packages.pyramid-exclog
- python314Packages.pyramid-jinja2
- python314Packages.pyramid-mako
- python314Packages.pyramid-multiauth
- python314Packages.svcs
- python314Packages.zope-component
- python314Packages.zope-hookable
- python314Packages.zope-lifecycleevent
- python314Packages.zope-security
- python314Packages.zope-size
