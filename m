From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Thu, 30 Oct 2025 14:07:33 +0000
Message-ID: <456547.c3468203718@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3468203718
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456547 -P cavalcade`
Commit: [`afa4bda4db5558dcf6dfa834f461c860bfb9638b`](https://github.com/NixOS/nixpkgs/commit/afa4bda4db5558dcf6dfa834f461c860bfb9638b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afa4bda4db5558dcf6dfa834f461c860bfb9638b..pull/456547/head))
Merge: [`732cd24e7fc6e06eed91a9a48226b2c5f9300e41`](https://github.com/NixOS/nixpkgs/commit/732cd24e7fc6e06eed91a9a48226b2c5f9300e41)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/18942343728

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456547-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/y1jcwbcf203xvkar9grs8jw5ypabzlb7-alpaca-8.2.2 \
  /nix/store/4a28ykvk54wjhfc4da0wbfqfr87nyjv8-python3.13-beets-2.5.1 \
  /nix/store/b3d19ln6is5825fn33iw75mcza983yhi-python3.13-beets-2.5.1-dist \
  /nix/store/57dswaqc6dlcfsw4287784l0amnj8w18-python3.13-beets-2.5.1-doc \
  /nix/store/mnsks6rfcx7s4k0ywp8yjiaxaqhcg6gc-python3.13-beets-2.5.1-man \
  /nix/store/7qq4cyh3adf42dhs6jf13mbb49b5d86h-python3.13-beets-2.5.1 \
  /nix/store/pidhlryn5dg5m51bw1769jbxi4vx7nql-python3.13-beets-2.5.1-dist \
  /nix/store/ij3v2fygz5d4rpbvx4r7b0n6af9vnkw7-python3.13-beets-2.5.1-doc \
  /nix/store/whciyqa5gplr8cqxy3i783y134ksd88n-python3.13-beets-2.5.1-man \
  /nix/store/flyr7f62skncpis268zfj4h31ssw688v-cobang-1.7.1 \
  /nix/store/i26miv086dwpkq011y1nk3lz751plab9-cosmic-greeter-1.0.0-beta.4 \
  /nix/store/b70085dnjmw0z3x3gxl40g9xxrmb3xb8-exaile-4.2.0 \
  /nix/store/0mxl0fzn9rbx8m2c7c0sy2vxh2r595h6-gtg-0.6 \
  /nix/store/6d7w0asqq11v0psz59qnp4cz5mn50i3a-mediagoblin-0.14.0 \
  /nix/store/maqhn9y1932k9mk8717p0s3fnv3zwh5c-mediagoblin-0.14.0-dist \
  /nix/store/amjr0n1qvx1jfixb3ca5x1sz6qkim3z1-mopidy-bandcamp-1.1.5 \
  /nix/store/dcrfrx9yx8bvc5bhiz1grkfiayqib42a-mopidy-bandcamp-1.1.5-dist \
  /nix/store/iyh7fpg2i92x74zlv0jw7d12w0b5wdyz-mopidy-iris-3.70.0 \
  /nix/store/jgpnrk737d2cjhw779clj9vh03xj8l32-mopidy-iris-3.70.0-dist \
  /nix/store/0zipk9bx5nz7k02msy8glis22d0vhwrv-mopidy-jellyfin-1.0.6 \
  /nix/store/zydf0rzf0gx9w787zsglnhiqsbw9icfb-mopidy-jellyfin-1.0.6-dist \
  /nix/store/xz4nwfr0f0mz07yg1sa7mr7r8gihnb71-mopidy-listenbrainz-0.3.0 \
  /nix/store/cfjmc6pyg9yzjn9xlrkk9cd571kkrpah-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/ms9i9p5r7yc5kbkrv3cx62hzpgk5njqx-mopidy-local-3.3.0 \
  /nix/store/l8vacb5cvh4wnzkzhpkp2dws1lk40w0c-mopidy-local-3.3.0-dist \
  /nix/store/81z6m1ppfgxrkikvvzk2b2dmqfrcjnvm-mopidy-mopify-1.7.3 \
  /nix/store/bia4ck304wpn41ajxw6llpvld3i4lx90-mopidy-mopify-1.7.3-dist \
  /nix/store/gadqbyqzlivqnivpzqy9fzzshygdmhwa-mopidy-mpd-3.3.0 \
  /nix/store/15kv2nbgzmspraaamng19cb5w2lihdvv-mopidy-mpd-3.3.0-dist \
  /nix/store/2jppb67sbv9jgbxpkil4yiccdzklf87g-mopidy-mpris-3.0.3 \
  /nix/store/vj7nhy4rmwp6jjcn866swzazd8sn4r6j-mopidy-mpris-3.0.3-dist \
  /nix/store/xmriisak6smdxcpbpj46h9xx8khm05ca-mopidy-muse-0.0.33 \
  /nix/store/09cprxnxvj96mfw01qv57c0wc4zr48wf-mopidy-muse-0.0.33-dist \
  /nix/store/6zslr5qdjgpfmqnjlksy387mwjpb7m07-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/g4ik3c4kqbnzamqcrk913ayxhpd2skhw-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/jm5d9nfy2ky03w6kvz7fimnlvwhjljsd-mopidy-notify-0.2.1 \
  /nix/store/a8jirb09wh0lkb5h5w71hmmng8ksw44x-mopidy-notify-0.2.1-dist \
  /nix/store/y17q67l9kpbm31srp27iwc9b9wnhsmqa-mopidy-podcast-3.0.1 \
  /nix/store/ncdnfdc5p8svag4ippafgycxmpng3pza-mopidy-podcast-3.0.1-dist \
  /nix/store/pm35zjrfqs3r0a2qhjafci9bj1lff1pm-mopidy-scrobbler-2.0.1 \
  /nix/store/5nfhrm4fdwv5sj8saj8bsb65idp3r090-mopidy-scrobbler-2.0.1-dist \
  /nix/store/njfa6gw0hrmz1k8i7f2r1p6802rmc16z-mopidy-somafm-2.0.2 \
  /nix/store/da6wpq2l2y1r2mmxi5pdss6y4y5nld05-mopidy-somafm-2.0.2-dist \
  /nix/store/bb79jhg8ajidsv8i6njazqiswb3c1nqp-mopidy-soundcloud-3.0.2 \
  /nix/store/zx3598z0yvs3hiz37ajy0s691k3wb6bs-mopidy-soundcloud-3.0.2-dist \
  /nix/store/fccxwlrnx3bkh77varyjjjprsybfh4rr-mopidy-spotify-5.0.0a3 \
  /nix/store/y55m1285sh5bm4p8b690wyz52sk3ih30-mopidy-spotify-5.0.0a3-dist \
  /nix/store/jjn3va6gv7sdvdnbwlprmmr8pfj8svr3-mopidy-subidy-1.0.0 \
  /nix/store/wwy3m92bajm9i8n0y1hyhxq027m91q5w-mopidy-subidy-1.0.0-dist \
  /nix/store/28agc1phz379iinz7hmq7dzc98r91f54-Mopidy-Tidal-0.3.11 \
  /nix/store/hf49jnnqlwzcnz4wpcivh68bawmns22s-Mopidy-Tidal-0.3.11-dist \
  /nix/store/c5pkk892wv5yqz8m2vvscvy5l9kx7c2h-mopidy-tunein-1.1.0 \
  /nix/store/zn9hcnq23fknvj9dfghmyfk3gca1yair-mopidy-tunein-1.1.0-dist \
  /nix/store/80sdfwf6qkxp01n8aj1mpnppw6cm7vzz-mopidy-youtube-3.7 \
  /nix/store/c6bp7ny7hwwhafs8a37jqzk47zwz6zfy-mopidy-youtube-3.7-dist \
  /nix/store/hf0bkgznh3y062i6cy1gvjpwf4czcwsx-mopidy-ytmusic-0.3.9 \
  /nix/store/csyzqwvl15lb11ysf2l8df6k9bk9d1ww-mopidy-ytmusic-0.3.9-dist \
  /nix/store/dh5s3i0sxcdjr11y6af0292bgwlvnm2c-nwg-displays-0.3.26 \
  /nix/store/8c5mri3r2w44pzv6cfi2s44py3f73rq6-nwg-displays-0.3.26-dist \
  /nix/store/pajwkl2wz44h2xb2jpmn2c7nzgzj71pa-orca-48.6 \
  /nix/store/wngjifrk7imljymzhr88109g1fqwg0zz-elementary-session-settings-8.0.1-unstable-2025-09-15 \
  /nix/store/glkn5j8y7qcbq0ws6y5sfp78xbgk0m5r-pitivi-2023.03 \
  /nix/store/jv0ii557q5mpznbgd7ccixzkw4c716qs-python3.12-beetcamp-0.22.0 \
  /nix/store/71hzc3bbsw0n3w5lbq9fd935n74fmw5k-python3.12-beetcamp-0.22.0-dist \
  /nix/store/b5z8fn6w97rlxgll21bwzpib6j4qbb99-python3.12-beets-alternatives-0.13.4 \
  /nix/store/05370ra9q87xcqhkm2l7rza3q4ka4syi-python3.12-beets-alternatives-0.13.4-dist \
  /nix/store/295cxrfirbpqvbysaxhza9wplz1pym38-python3.12-beets-audible-1.1.0 \
  /nix/store/jdzcjfrxdbf08lh77r6vcwv8s54nk3ym-python3.12-beets-audible-1.1.0-dist \
  /nix/store/0x23ayk3hni2fx7k6rq7h3qyxrbxf1fa-python3.12-beets-2.5.1 \
  /nix/store/r9skbalhw3l5g2r87nc1l709k5v4r6d8-python3.12-beets-2.5.1-dist \
  /nix/store/vrk740x9xp0ccr2p04k4z5sbf8rqphg8-python3.12-beets-2.5.1-doc \
  /nix/store/8rhbrckjs3nq51dyks76zf0bzzjy2vgg-python3.12-beets-2.5.1-man \
  /nix/store/6l5svi7i6z5y68ksysiz1963bdrd955s-python3.12-beets-2.5.1 \
  /nix/store/195gk3cr56avj8mhsdc3kahw57x2prmg-python3.12-beets-2.5.1-dist \
  /nix/store/p81chi19jq7nx186fjfrv97cr6c3bj1c-python3.12-beets-2.5.1-doc \
  /nix/store/8bh8w941yzl5sk3y5wk51r8qaz3mbb37-python3.12-beets-2.5.1-man \
  /nix/store/78ca0rh6ny6xqb6m8wv8rgx04769lpg7-python3.12-gst-python-1.26.0 \
  /nix/store/cwkb04i33si37w98xm6p3h8f8bvpbrml-python3.12-gst-python-1.26.0-dev \
  /nix/store/693k8s0zria1nz1kwrgpwidpd5x17c9n-python3.13-beetcamp-0.22.0 \
  /nix/store/h0cfasc9py7rflb4nqlh1nd44wff54vl-python3.13-beetcamp-0.22.0-dist \
  /nix/store/0d9f4r8agq99vd36h2v5532c6cr2c6yh-python3.13-beets-alternatives-0.13.4 \
  /nix/store/3aczmxxyi8lcj074lc5m53xcgh68vkf7-python3.13-beets-alternatives-0.13.4-dist \
  /nix/store/sdzxqs9jmxsvzjg8rjja12sfqsxmdzfh-python3.13-beets-audible-1.1.0 \
  /nix/store/53c2rixdiip1gfvf3axjbcfbmidb529j-python3.13-beets-audible-1.1.0-dist \
  /nix/store/wqznb65i8rniajmzgz5pb7qj4r8ha9nd-python3.13-gst-python-1.26.0 \
  /nix/store/jhdsy4qi4s64zvrmwc711spajimimfyp-python3.13-gst-python-1.26.0-dev \
  /nix/store/8wdqrqbjjbrxk13iczky34p74y6wq63r-quodlibet-full-4.7.1 \
  /nix/store/sg24klmdbcxzd12v14bfbs0a1i1h6af7-quodlibet-full-4.7.1-dist \
  /nix/store/rq69cs2sd7516xwwqi0qaap80f5xflm1-quodlibet-full-4.7.1-doc \
  /nix/store/i2zb7afal2rrbx2b4x9nqh04qqjdcf67-quodlibet-without-gst-plugins-4.7.1 \
  /nix/store/va49jkwxkfwryw6kjqhafmfs9sanxh17-quodlibet-without-gst-plugins-4.7.1-dist \
  /nix/store/qd5mfv9p2j047702bifp02larcjq60ch-quodlibet-without-gst-plugins-4.7.1-doc \
  /nix/store/zzxcb1ldv5yi5wg7nf8gb8ddns4ryqqm-quodlibet-4.7.1 \
  /nix/store/vlza08wmisa8bdscjym7l0n058a7n5pg-quodlibet-xine-full-4.7.1 \
  /nix/store/l33d3rjmp0b95nvcig2lmgk23dg3hpij-quodlibet-xine-full-4.7.1-dist \
  /nix/store/9nybcsqn41xzbv92x90djhcl2px7nrl6-quodlibet-xine-full-4.7.1-doc \
  /nix/store/wsllca0pw2z9phrdpgkis6wr5qqih29w-quodlibet-xine-4.7.1 \
  /nix/store/m29ibn8wzddmgrvp24my6vcly7i5sg3z-quodlibet-xine-4.7.1-dist \
  /nix/store/s2i949ss6xx7bs7bmj29v6nplimmcbbg-quodlibet-xine-4.7.1-doc \
  /nix/store/z4j1hzj0ddwvgkn8y81sd6cdcm11pv7v-quodlibet-4.7.1-dist \
  /nix/store/hvnr17k27zmx2171vfhys245s22vxpai-quodlibet-4.7.1-doc \
  /nix/store/6nih6mp31hb8z9sfk1i3x2la11gvdz83-soundconverter-4.0.6 \
  /nix/store/8bj7ibyadg35al2yqwpx4p3ci0m40kzi-soundconverter-4.0.6-dist \
  /nix/store/siqwlr9m2d10vrkxq6dizhr69wmgn84d-supergee-0-unstable-2023-11-21 \
  /nix/store/91lh4im1wj6f2mckscjqrdf8vknzr4ay-x11docker-7.6.0-unstable-2024-04-04 \
  /nix/store/3r151s7z4khi76xmck626pbsb1irh2c2-xpra-6.3.4 \
  /nix/store/m4zrpcdw8sw5q44s5lq7w7x7bb4aqxzs-xpra-6.3.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456547-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/x8mndlwgvndrwgav5s0ppg6rkic65zvw-python3.13-beets-2.5.1 \
  /nix/store/b75v70hd9wi6gv3p8ndh7pqrz1fm5ixc-python3.13-beets-2.5.1 \
  /nix/store/b85xqhhilgn35b1gfdn9n98slb4wbhjb-python3.13-beets-2.5.1-dist \
  /nix/store/8clq2km63m6wbpjic7sxmnnnjpcjs32n-python3.13-beets-2.5.1-doc \
  /nix/store/kvy5szjssz6sl9aiqr76m0c7dihb6zky-python3.13-beets-2.5.1-man \
  /nix/store/yxr22xkii24lnbfdqmfzx9rjf2kgvzvd-python3.13-beets-2.5.1-dist \
  /nix/store/rmdqn43s3sf0f498zrcpqvdrm7cpsk6l-python3.13-beets-2.5.1-doc \
  /nix/store/dr2r6dcshc9kd1nhgldnqkv3w7am5q43-python3.13-beets-2.5.1-man \
  /nix/store/3w33zdg9w84w4j4n7qq7a0m3h7khggdy-cobang-1.7.1 \
  /nix/store/xzqjwi6l7ffhz67h1ib7cqr5k5cwzk7i-cosmic-greeter-1.0.0-beta.4 \
  /nix/store/fg2x6wvqx6hlgqbfxfc8b5zyxsjzj2s6-exaile-4.2.0 \
  /nix/store/l8dkljhkc6086ki5j5kidd1qb0r69x6l-gtg-0.6 \
  /nix/store/jqyc300arsqshyqf2p25h7rjdjgy3bws-mediagoblin-0.14.0 \
  /nix/store/bj54pn2zb8ajsx6q124bz86jhh2f4k52-mediagoblin-0.14.0-dist \
  /nix/store/15pzjq62c7znmczky41alc9xdxlj2wd2-mopidy-bandcamp-1.1.5 \
  /nix/store/5ww4z0flj7fvdiqlzjjgnhxsr4ad3468-mopidy-bandcamp-1.1.5-dist \
  /nix/store/5k1xdn67z3wp7xac1vww4g48h8g8bnpn-mopidy-iris-3.70.0 \
  /nix/store/pdxqjpq9z8x218271yg9wzm76yyjb6fl-mopidy-iris-3.70.0-dist \
  /nix/store/x24ip1xkpl868fl0pdw89cfb84vyvgff-mopidy-jellyfin-1.0.6 \
  /nix/store/wc0zzi6zlczyyagqa1gsk2mpl8nyp9rj-mopidy-jellyfin-1.0.6-dist \
  /nix/store/a43sl45bf3998pjiiv4qcavkg4944w8x-mopidy-listenbrainz-0.3.0 \
  /nix/store/rvfh7b2g8hbcn4nrdia4n3ss71xihy17-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/cvbf5j0kyxkf7y53z22zba1sss0njgsw-mopidy-local-3.3.0 \
  /nix/store/48q32kqrm0l62nanbyw2xgdyhl58r8wp-mopidy-local-3.3.0-dist \
  /nix/store/lwqjl6cd70r3jdq6bvsrn48gwwc0gggg-mopidy-mopify-1.7.3 \
  /nix/store/nxd3vrznarpjq4mqi1wch2pskqpk1vyf-mopidy-mopify-1.7.3-dist \
  /nix/store/cxra1pf48p13v360cri8v2kp5yh4fdb5-mopidy-mpd-3.3.0 \
  /nix/store/namycis9dqicpqsa6r70jbws3kfq8lkm-mopidy-mpd-3.3.0-dist \
  /nix/store/v724gi6sn81dg43yrvzmd5mxhznidc39-mopidy-mpris-3.0.3 \
  /nix/store/l1dwzxxnmbk3c7ar8gpizybxviw8ncch-mopidy-mpris-3.0.3-dist \
  /nix/store/39didkqmabw317w3h5h1cf69xff6gj5s-mopidy-muse-0.0.33 \
  /nix/store/6q78xzw4ix9kyr5ijz6scsw5pjlh1s4s-mopidy-muse-0.0.33-dist \
  /nix/store/awp8lk0zpiv6dmqsy7x18pzfrg1gx59j-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/c0sk60a1q8lyg57d2qihnx6jj593iq0a-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/pynj7nmv7vljjkg3i9nd2j0zfrjwip8r-mopidy-notify-0.2.1 \
  /nix/store/pamqd0cazyn5ifgqjpf6vix4mgf53236-mopidy-notify-0.2.1-dist \
  /nix/store/zp6zazz0065dkahdzvwdnvv7ar09481h-mopidy-podcast-3.0.1 \
  /nix/store/cg791gzknzvyjpal20whl4n0lj6dnba5-mopidy-podcast-3.0.1-dist \
  /nix/store/av8dfr2n75hcc4jfiys09i042dc5qh1j-mopidy-scrobbler-2.0.1 \
  /nix/store/1fx96lxygvfr03y8n2m3y460hvg9wrqf-mopidy-scrobbler-2.0.1-dist \
  /nix/store/9gf5apf8ly7b0m5hzw9f7pyllifbvqvg-mopidy-somafm-2.0.2 \
  /nix/store/9g60l4pzl8fn2yvfzpqqmv088zl89cmp-mopidy-somafm-2.0.2-dist \
  /nix/store/jdal7x8hxk9q2z7p4ymnm0zwnpa3qnjb-mopidy-soundcloud-3.0.2 \
  /nix/store/csg88bxdw6xab1d81pgk7cq0l6691pay-mopidy-soundcloud-3.0.2-dist \
  /nix/store/bxh1bsx61lckcs0r2ddp3ywvlq13bah2-mopidy-spotify-5.0.0a3 \
  /nix/store/g1k1rxw2n4j9hyyyrkn8gway6w6k1bcw-mopidy-spotify-5.0.0a3-dist \
  /nix/store/wsg9a11lxrgffrcws41p1g63dcj0bb60-mopidy-subidy-1.0.0 \
  /nix/store/ja90n9q6wba9h3lkqgglm88jk97vk7h5-mopidy-subidy-1.0.0-dist \
  /nix/store/m7n2s6szcj51cq4gp3i7a0532b431srl-Mopidy-Tidal-0.3.11 \
  /nix/store/c4a843xvln07n9xbd4pa9w24g1dc7b78-Mopidy-Tidal-0.3.11-dist \
  /nix/store/kl1y3y1zk8j67b2klbwdwi0bs1ss4q0g-mopidy-tunein-1.1.0 \
  /nix/store/llhyrsf5wxj1zxzzlmk126drs878wlca-mopidy-tunein-1.1.0-dist \
  /nix/store/rf1xkis8bf8ylydnh162hgsyclw593hn-mopidy-youtube-3.7 \
  /nix/store/xwnrww6y1r09z4r68xhpl14z864zcv5i-mopidy-youtube-3.7-dist \
  /nix/store/qvwpncp7gzlprnnsnwlqjdnzh9jw2hgh-mopidy-ytmusic-0.3.9 \
  /nix/store/0pr4hrnsrrlr36fdl5996j2khwm1cqaf-mopidy-ytmusic-0.3.9-dist \
  /nix/store/jcq078wqlrswwcv5i8v500vnkwydzxdk-nwg-displays-0.3.26 \
  /nix/store/5x5dy757lijy16dals3xxjqw5zm8s5ky-nwg-displays-0.3.26-dist \
  /nix/store/m9bzy5p27xivyb7cxpk75p3fz3g794lh-orca-48.6 \
  /nix/store/844649xbwb4mz6l2jk7kknn9nj3w4qg9-elementary-session-settings-8.0.1-unstable-2025-09-15 \
  /nix/store/mjqivdy9z6g1vrwjhfa1g5mnxvy49pnz-pitivi-2023.03 \
  /nix/store/3287lysa2k42g1lkviqkwkismj41k5fd-python3.12-beetcamp-0.22.0 \
  /nix/store/m9ldm11v8d9vrh83hwdyyabmr3vk0k8h-python3.12-beetcamp-0.22.0-dist \
  /nix/store/pfl32px7gw4zrqyq919lg907yg0067cy-python3.12-beets-2.5.1 \
  /nix/store/dn7j5f6wnzrj2fbxywyx94z2m1q1wyjr-python3.12-beets-alternatives-0.13.4 \
  /nix/store/5mp05hna1b12k2yl4d8vln82k5636j2b-python3.12-beets-alternatives-0.13.4-dist \
  /nix/store/7lvbrh7xjf6zx2nb3rgrjag862c1j686-python3.12-beets-audible-1.1.0 \
  /nix/store/li8xkhrjgg2rdbc71wi68qbb5bmnv88m-python3.12-beets-audible-1.1.0-dist \
  /nix/store/v5yhz30d7c6qbvz0749sg6d1isf41zcw-python3.12-beets-2.5.1 \
  /nix/store/1wh2qwbvghz72gsrh2d2hpnx3q64qpmm-python3.12-beets-2.5.1-dist \
  /nix/store/adggmr2c4s2kc04n1hxji1gfyvjr8f5k-python3.12-beets-2.5.1-doc \
  /nix/store/nmc09q8i85b8pg2lcb6qbzi0ambgnjf1-python3.12-beets-2.5.1-man \
  /nix/store/2wyrxakc00saki817gvv19mkwpsnjqbw-python3.12-beets-2.5.1-dist \
  /nix/store/xr9xc33ybw6cza69q3phigsi54a7zxps-python3.12-beets-2.5.1-doc \
  /nix/store/9fngj569vq289x30a66w3hdsz7kafvrx-python3.12-beets-2.5.1-man \
  /nix/store/gmw2dw5bwskyrr2lg1x3ijx1m7fqc6ah-python3.12-gst-python-1.26.0 \
  /nix/store/4yhfcgqhdw5zwq7jnxhal1ayg7b95968-python3.12-gst-python-1.26.0-dev \
  /nix/store/gn6bqnshz5rkk0m8yblzn5g291rg9k63-python3.13-beetcamp-0.22.0 \
  /nix/store/pbsjg1y1a0li3dc6f70ah60g6ydgrmpd-python3.13-beetcamp-0.22.0-dist \
  /nix/store/xfbd7c8chyppsnmcy1bl09sd3wjw8m0b-python3.13-beets-alternatives-0.13.4 \
  /nix/store/j4gl7hzbmgwx43w3vacyirlww6x74xlp-python3.13-beets-alternatives-0.13.4-dist \
  /nix/store/isf2vyhrxicbg6kzjgwcv8jpjad9zal3-python3.13-beets-audible-1.1.0 \
  /nix/store/24p407wpx64k9fdir6z2jmc457x7cpz8-python3.13-beets-audible-1.1.0-dist \
  /nix/store/n3p4xcwk5dk3am0y3zfj2gma91q9r9ja-python3.13-gst-python-1.26.0 \
  /nix/store/mj0wx0rc9k1b832kfwbwj4hvl92mn72a-python3.13-gst-python-1.26.0-dev \
  /nix/store/m2xby31fnpqndj55m1z3n9znpyqqyajr-quodlibet-4.7.1 \
  /nix/store/p8wlfwjdk5ccczk44lcpkssii3wfvy9y-quodlibet-full-4.7.1 \
  /nix/store/5iqgv9vzzjhi9kzwhjy0hmhk07zzi4m9-quodlibet-full-4.7.1-dist \
  /nix/store/jk6q24kp0capc9kcyc54rf80va9dld42-quodlibet-full-4.7.1-doc \
  /nix/store/psw7rg7sgzv94pz6afwb94mkv73mhvnm-quodlibet-without-gst-plugins-4.7.1 \
  /nix/store/jy31mycnlmgd1rxmd793iiamnhq7l8x2-quodlibet-without-gst-plugins-4.7.1-dist \
  /nix/store/b62sarkyrwcgxdsh0v98s58dcr429f94-quodlibet-without-gst-plugins-4.7.1-doc \
  /nix/store/m0q2g9c5q1lb4iqh676lpszckg296fnq-quodlibet-xine-4.7.1 \
  /nix/store/ilqc49v91wf80hcxbj18g7c0vfp0ryw7-quodlibet-xine-full-4.7.1 \
  /nix/store/fif664l1jzzzbw9n3ay1dyg4567bz6jp-quodlibet-xine-full-4.7.1-dist \
  /nix/store/60wi5jg33crhf7q000abh1xx9flpvwsc-quodlibet-xine-full-4.7.1-doc \
  /nix/store/01my9hbvywk6kzw6ldzaxwqampvxp2g0-quodlibet-xine-4.7.1-dist \
  /nix/store/w0z0jayfgdfhk6i1nrq1mb58bwdshis0-quodlibet-xine-4.7.1-doc \
  /nix/store/rif4byv0vw12r4z35c16khr1a5faj4az-quodlibet-4.7.1-dist \
  /nix/store/kkzsm3y7014hjgc5b1g3banwdz3lhb4n-quodlibet-4.7.1-doc \
  /nix/store/vxqdlfcdv6v83zjpagxz1y6d7hyzywll-soundconverter-4.0.6 \
  /nix/store/rzyplr9i4rajch1yabjjqbblbv20mcfb-soundconverter-4.0.6-dist \
  /nix/store/9acifmxxcxil2gl4nls93wravz7nbk60-supergee-0-unstable-2023-11-21 \
  /nix/store/jgg420zfgilmy46jk9gy15713cjcibsi-x11docker-7.6.0-unstable-2024-04-04 \
  /nix/store/yanfpx4qyjzhsrgbxiaqnz4wfmvhvi5n-xpra-6.3.4 \
  /nix/store/j7fw0nmysblni2vnkkrf4461d565ijc8-xpra-6.3.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456547-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/zcmdpgw86nb6sjyvamgbibl5f4r64q80-python3.13-beets-2.5.1 \
  /nix/store/svnbz0l8brbl63jdk8p3vwvlcp3p2sjb-python3.13-beets-2.5.1-dist \
  /nix/store/46n2vsywnc67gxldim4ilmq0a4i12yqz-python3.13-beets-2.5.1-doc \
  /nix/store/igs4r5cjkyv22pcqn6yb7mmgj0wfwyr1-python3.13-beets-2.5.1-man \
  /nix/store/nz660x79823w8z5g3j2kqxz04mbm146d-python3.13-beets-2.5.1 \
  /nix/store/5jp7ggvjvfgil7ai7dr050fa0yxacc5h-python3.13-beets-2.5.1-dist \
  /nix/store/1vkdkh2sqasfhb7ks53mkxp6xnvjg7y8-python3.13-beets-2.5.1-doc \
  /nix/store/zrjl5pssyy9dbxp0cz05dv61b7bm2qan-python3.13-beets-2.5.1-man \
  /nix/store/8z6j4vqgr9db2a0qn1h9igr9cjfxsbmk-mediagoblin-0.14.0 \
  /nix/store/a70iv9a44x2phpaw6v2nyxrmw1dxvsr2-mediagoblin-0.14.0-dist \
  /nix/store/b3dnlyklvr7dynzwidzwk0kfdjnaab7d-mopidy-bandcamp-1.1.5 \
  /nix/store/m484zhpfibl1h6sllyba5wbn1b9dj5ys-mopidy-bandcamp-1.1.5-dist \
  /nix/store/dwmi1svxf4fnqgi27myg8bcj3s02ydnv-mopidy-iris-3.70.0 \
  /nix/store/xvfm1z8xsnfp5bqpajmkfvwmjgwz34ny-mopidy-iris-3.70.0-dist \
  /nix/store/cfmmzrbvh2maablw3l7ga1ml36fgirzd-mopidy-jellyfin-1.0.6 \
  /nix/store/7a9da61gq02yxzb62fwx7w6065grym0n-mopidy-jellyfin-1.0.6-dist \
  /nix/store/rckxxwjkm66c95ffy06xl87b72m5ixqp-mopidy-listenbrainz-0.3.0 \
  /nix/store/bn8f03b215aqksc0yy77wv68rh3rmkac-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/pzvwh60q3dlgsmny7hgaadd1am2605kl-mopidy-local-3.3.0 \
  /nix/store/c1b535r58dzh0a1a9lfjip6saddqq6s2-mopidy-local-3.3.0-dist \
  /nix/store/s8f8nf9vidc5iz2hbz1gk2br82mdckk0-mopidy-mopify-1.7.3 \
  /nix/store/p3blvmxl3q7pl9sazxxr34gl64dpz2pj-mopidy-mopify-1.7.3-dist \
  /nix/store/2pjadm0llpasg5i1wq893k5c8c06gz42-mopidy-mpd-3.3.0 \
  /nix/store/jh5ivzqnww29qgqqq6hcjl90snfapyx5-mopidy-mpd-3.3.0-dist \
  /nix/store/52lck6ssl2v50bv0axr0syz2gykjpj6k-mopidy-mpris-3.0.3 \
  /nix/store/6yimq167dwa6d6skglyr8n9dk3iijfnh-mopidy-mpris-3.0.3-dist \
  /nix/store/kgfhz0lh0zcbwkgg8d73gmazhnpv4mb8-mopidy-muse-0.0.33 \
  /nix/store/56xscdaqw4r0sb83qa4x3drmrhvh8q0a-mopidy-muse-0.0.33-dist \
  /nix/store/nlfwf9j5ksgwfbynwd78v8sxcmn41dbs-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/avsr9ivshr669fdhvhmax4makh5d1rv7-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/yl9irhc2hazi0ijyikjydclwxv4021ix-mopidy-notify-0.2.1 \
  /nix/store/s1f5plf74j5m4ydmrjjaz171p28n9hxl-mopidy-notify-0.2.1-dist \
  /nix/store/h4sa5x4dqzlsmirvsk0fw00spbrmalva-mopidy-podcast-3.0.1 \
  /nix/store/7qybznnfsqd3clgqzxzhqfzysip440ji-mopidy-podcast-3.0.1-dist \
  /nix/store/kqnxhaiyyrjdh2d5wqs4kvqdmcncg3j5-mopidy-scrobbler-2.0.1 \
  /nix/store/sxmsfm4f68jkn4zkhbfm8s0j049blf7b-mopidy-scrobbler-2.0.1-dist \
  /nix/store/vkydcz81ah7iwd6qiyv05lmhhkrb527n-mopidy-somafm-2.0.2 \
  /nix/store/24ybahsd0qakgsiamm5x5gzmrxj06i2w-mopidy-somafm-2.0.2-dist \
  /nix/store/fc6ipz0d3h76mn392ffg30m435x1my3b-mopidy-soundcloud-3.0.2 \
  /nix/store/bkny2w10b5mk19fyf5b78laj7n00d3qj-mopidy-soundcloud-3.0.2-dist \
  /nix/store/0z48hsgp4z36mj89fdxjfmi5b7312zgl-mopidy-spotify-5.0.0a3 \
  /nix/store/sb007cylix4k92s14a160gq04d4yc4c0-mopidy-spotify-5.0.0a3-dist \
  /nix/store/68zchd03ip8lj6h8jw4hqq20ab6371jk-mopidy-subidy-1.0.0 \
  /nix/store/2rypmkp10z57wpwyknf19ghbzlxp8lh2-mopidy-subidy-1.0.0-dist \
  /nix/store/aqw3n7v06526l5snjrkif2q5q5ar2ksf-Mopidy-Tidal-0.3.11 \
  /nix/store/8hyfz8r1ii3jrcy7rgfn781mljfp57bi-Mopidy-Tidal-0.3.11-dist \
  /nix/store/hvsncnvd4swshkw63djdqiqdbvnjd18b-mopidy-tunein-1.1.0 \
  /nix/store/7qywkbw6m30fq6ap19ajf75ps0yi8cgi-mopidy-tunein-1.1.0-dist \
  /nix/store/hsgl7p3qrfcg7afjxk10rpc1r4l74069-mopidy-youtube-3.7 \
  /nix/store/i3kxxpm8f9cvkrgarb4i7raky4mfzx2w-mopidy-youtube-3.7-dist \
  /nix/store/v5kbcgbc66rp0qmj4fczmvlk1s2y7g85-mopidy-ytmusic-0.3.9 \
  /nix/store/6z4s54wzp2l8p74kdn28bxxvj2swlzb1-mopidy-ytmusic-0.3.9-dist \
  /nix/store/yhd2hfdbghaami066b5ygrmq82rdn3wk-python3.12-beetcamp-0.22.0 \
  /nix/store/qgiyqy7q4y78pwbnhbkd5xgfikv0pbj3-python3.12-beetcamp-0.22.0-dist \
  /nix/store/kjl2591cg94x177jz9zysl1xw8wphh7y-python3.12-beets-alternatives-0.13.4 \
  /nix/store/aaxkayfqfgc566xfcmxyn0p75ns1zv6m-python3.12-beets-alternatives-0.13.4-dist \
  /nix/store/zyf56ga4yca64z7ac95p1ljn1rp6y5jf-python3.12-beets-audible-1.1.0 \
  /nix/store/d09m16m38ww3ci3zfnggrkpczq2bfc08-python3.12-beets-audible-1.1.0-dist \
  /nix/store/vxsiskh35ygxkd7wv547vg5gxlg8blr1-python3.12-beets-2.5.1 \
  /nix/store/42qgw56c6jdv4i0srmha3d3bddwz9qh2-python3.12-beets-2.5.1-dist \
  /nix/store/rac9xx9b6663gdfz9rvvlg24rig8n0aa-python3.12-beets-2.5.1-doc \
  /nix/store/a423crvrfn84pa8572idawpd46iggmrb-python3.12-beets-2.5.1-man \
  /nix/store/knbkk5d57c65m0paixv4rm1r7mqgzvr0-python3.12-beets-2.5.1 \
  /nix/store/afcrchlxw164yshx3g041asnb2wzscha-python3.12-beets-2.5.1-dist \
  /nix/store/vagskv5w4n5agb73f5x1v95961zy4zi1-python3.12-beets-2.5.1-doc \
  /nix/store/iy5a9z4lg8ms9ncw7k77rsk65isxf741-python3.12-beets-2.5.1-man \
  /nix/store/szqqqglnkgh0vw6mb7w4mjmnqsf4k87n-python3.12-gst-python-1.26.0 \
  /nix/store/diw6r5yggy81b00i9bc0hsajyy89jpy5-python3.12-gst-python-1.26.0-dev \
  /nix/store/gsr5w2dhrp0742xafvl2xjiki72acjpv-python3.13-beetcamp-0.22.0 \
  /nix/store/ld8xz0mxf29qkh9dnrx85l55a1mc1gd5-python3.13-beetcamp-0.22.0-dist \
  /nix/store/q60bg9c18q7378di5aw1mni29f1b7q9f-python3.13-beets-alternatives-0.13.4 \
  /nix/store/fhc6q69gz5srrrh8v8y87g0yp69g5240-python3.13-beets-alternatives-0.13.4-dist \
  /nix/store/v2nxhz49pd944az258caydh8gh83ls19-python3.13-beets-audible-1.1.0 \
  /nix/store/k40rd1ffc2mxirq9hjccw5bsf0d2d350-python3.13-beets-audible-1.1.0-dist \
  /nix/store/14sxy22j60a9qbb0mi49qd06wz7rvfir-python3.13-gst-python-1.26.0 \
  /nix/store/5wz392a1wg3v9wzql1cjcy1rssld5mzn-python3.13-gst-python-1.26.0-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456547-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/y7w7x0m220v822n50cm35czkpfffvf9y-python3.13-beets-2.5.1 \
  /nix/store/9k3gmg079dlrywj0agjqwg5rdgq14xr3-python3.13-beets-2.5.1 \
  /nix/store/0gx0jk424w688b7z7n83d2qqkiix5ss9-python3.13-beets-2.5.1-dist \
  /nix/store/df9b429bsg7zq7gjch4nwrgkhcvbml39-python3.13-beets-2.5.1-doc \
  /nix/store/0a7fdiflhyq945n0jfbrpfyn023vqxh0-python3.13-beets-2.5.1-man \
  /nix/store/immvnvgf2acsvqpj3qa3xc8alaknwhb6-python3.13-beets-2.5.1-dist \
  /nix/store/2yk1wgkwwbw0hb9g0v55p17kbdg2ls7a-python3.13-beets-2.5.1-doc \
  /nix/store/0wxhwi6k5kv26l54lfiwxds37wlqdax0-python3.13-beets-2.5.1-man \
  /nix/store/aa7k4mfidmr2lan46aqw0x8bhn6865pk-mediagoblin-0.14.0 \
  /nix/store/z0dv2hjin98zh32z06s5pzf0g1y0bhhl-mediagoblin-0.14.0-dist \
  /nix/store/74irzx8pc6x9isv91c5l0gz1rcbfngbj-mopidy-bandcamp-1.1.5 \
  /nix/store/a1z368q4i4dd5z03ak11lf4icsqc51y1-mopidy-bandcamp-1.1.5-dist \
  /nix/store/l2sh7pz87bkbzw7m147bnap54cfmfxj6-mopidy-iris-3.70.0 \
  /nix/store/jbv4yg2mpa4k87wvcld77fcn6dwj43vz-mopidy-iris-3.70.0-dist \
  /nix/store/4fs5cy7bglq91jxdik17vh3df1xii2v8-mopidy-jellyfin-1.0.6 \
  /nix/store/ixl9v36zx47yvwqv60xacbbrwvd34g7m-mopidy-jellyfin-1.0.6-dist \
  /nix/store/hyrxqajh0l1a2mkmm8gax863g7m47c3i-mopidy-listenbrainz-0.3.0 \
  /nix/store/wyzs54wp10q4xl0igngcvpqjs3jk8b91-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/yknbdx27qrmwlqjb5s692dmas63hqgn0-mopidy-local-3.3.0 \
  /nix/store/hz9iw8yhipf08kf16cgdwrw86ka89aff-mopidy-local-3.3.0-dist \
  /nix/store/9xwx1pnxsyw527dwb5r8sjpcn25w5q49-mopidy-mopify-1.7.3 \
  /nix/store/7y114h0ir7b15xwb9gzj6w8fwqvmvq3g-mopidy-mopify-1.7.3-dist \
  /nix/store/m401vh2fm6rjplqbqqp1cmkbcb0xg5j2-mopidy-mpd-3.3.0 \
  /nix/store/6nrv61rrrzsql3k6m9kh8y7a60znqlbk-mopidy-mpd-3.3.0-dist \
  /nix/store/d1f9iw1y9hyhmhnmxwmaw8d5gs8wx8b4-mopidy-mpris-3.0.3 \
  /nix/store/a2qmz0kzmjxhsaiycdgaq7priq930ams-mopidy-mpris-3.0.3-dist \
  /nix/store/4ywiw827px4sv5bfg1zkhfasijy65czw-mopidy-muse-0.0.33 \
  /nix/store/q61pn4cl6w0q46xzqy13iq8lbln38mp1-mopidy-muse-0.0.33-dist \
  /nix/store/1vvmamsx0m8j70mz4h7yskax0pld3cd8-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/k14y7gbrazs7b2nzyzbkyr8pzzjjphzl-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/46v8xa4z93x4rw7vsvdyqm2a8mlfsvpr-mopidy-notify-0.2.1 \
  /nix/store/8mhch32z8zpnhkd7wczi3xx027w4f6ps-mopidy-notify-0.2.1-dist \
  /nix/store/9nybgqrp1qdyas70c494k08s7krb973a-mopidy-podcast-3.0.1 \
  /nix/store/pyb3pdvanh6ls8gdlma8j7ak53rvw333-mopidy-podcast-3.0.1-dist \
  /nix/store/pb4fg346g615wak3ayxjrbyjqvgdabmq-mopidy-scrobbler-2.0.1 \
  /nix/store/20smws4bd3s2kiqlmkdi0b3pwifpa5f5-mopidy-scrobbler-2.0.1-dist \
  /nix/store/5ld0d4kdq27bw309ajgzh70zzb8pmrld-mopidy-somafm-2.0.2 \
  /nix/store/vxr7k436fzpmvbm5625i04mdqskwgfbr-mopidy-somafm-2.0.2-dist \
  /nix/store/6d7gkqm280h1hgh1q16gi3yn3mvfnb29-mopidy-soundcloud-3.0.2 \
  /nix/store/plp96j1nfziq9fz9661m3s5knwldjd9x-mopidy-soundcloud-3.0.2-dist \
  /nix/store/9lg2dhygj1nq7vw5qhyqism6602gaflb-mopidy-spotify-5.0.0a3 \
  /nix/store/l9gplwbi0n1kz0c01mv5q441fm3y8a9c-mopidy-spotify-5.0.0a3-dist \
  /nix/store/84lss756rzw983ian68236h85dwga3nq-mopidy-subidy-1.0.0 \
  /nix/store/n4q0w6db3xh4szxyqqlpfjwn8kc3zsmp-mopidy-subidy-1.0.0-dist \
  /nix/store/k0pvaxd9kfj49ca2zxc9ph60whh840dq-Mopidy-Tidal-0.3.11 \
  /nix/store/dmpnxrvb63riyw303b5fy07i2xr67r7r-Mopidy-Tidal-0.3.11-dist \
  /nix/store/0sa1yiqslsibzpja35dmp0lpf4c23v70-mopidy-tunein-1.1.0 \
  /nix/store/gzwksdnmvrnf0kghrlrng74b54z5drl3-mopidy-tunein-1.1.0-dist \
  /nix/store/09n1syp2v9a9qcpqm141vi1sa37nhbg9-mopidy-youtube-3.7 \
  /nix/store/1hhpzb39wsgrzbaiilkvfxlh8sh5yylx-mopidy-youtube-3.7-dist \
  /nix/store/n092qpviw4vjli4nyh2vjz76xz7vn78g-mopidy-ytmusic-0.3.9 \
  /nix/store/2yc2bdirfk97xk4j6h31xv1z9y80kksm-mopidy-ytmusic-0.3.9-dist \
  /nix/store/jiv07n6gdf38ygax3f9y7m8092vxsh46-python3.12-beetcamp-0.22.0 \
  /nix/store/cxphvb97zxfk1rg6j5vm95ckm3530ja6-python3.12-beetcamp-0.22.0-dist \
  /nix/store/i80y9dkrrw3jrv9lr5px4yjcwqdv8n73-python3.12-beets-2.5.1 \
  /nix/store/9qxdidjljgdhfwq463rx3rdm9d214id2-python3.12-beets-alternatives-0.13.4 \
  /nix/store/plf83k3hpqll07g4bcbajjjrzjj117ly-python3.12-beets-alternatives-0.13.4-dist \
  /nix/store/bv92zr066hv1annsldcgf65bjrvraph7-python3.12-beets-audible-1.1.0 \
  /nix/store/dfx36zfbh4vr1aac3mhngmsvyhcg99dq-python3.12-beets-audible-1.1.0-dist \
  /nix/store/j8nyg6c4qzlxjhq921fc5psy82fiv9r2-python3.12-beets-2.5.1 \
  /nix/store/zmg9yji38gia58bv40f0qcgd057mznzb-python3.12-beets-2.5.1-dist \
  /nix/store/jpbaq7jn1kmga4fxqis3yz032jzdwkwf-python3.12-beets-2.5.1-doc \
  /nix/store/abcb5x0d3scpfwd9xz4wqkzxbi5qizrh-python3.12-beets-2.5.1-man \
  /nix/store/rwy81frkzpgbgm4wwcc9cgqk8vd1vxzi-python3.12-beets-2.5.1-dist \
  /nix/store/ycjg4rkh7c2rjr2vs30flmazqfy23i3v-python3.12-beets-2.5.1-doc \
  /nix/store/v7wr2ifi9fbbpvyghv76vf547r6z0mbm-python3.12-beets-2.5.1-man \
  /nix/store/w2g8kfg2p2b3h33k0cjn8qjavy0sh1jr-python3.12-gst-python-1.26.0 \
  /nix/store/r2lglyjcf0x0fdvn6mff0cihyq3b7799-python3.12-gst-python-1.26.0-dev \
  /nix/store/ly8lqnhaj0gfb11j33x4vb47p2cqh7n4-python3.13-beetcamp-0.22.0 \
  /nix/store/6pvyk4sdmzqzq32nk7hvpclpljpxh8v7-python3.13-beetcamp-0.22.0-dist \
  /nix/store/hg6jvica7dpb3rprivxqxda8ig89a8g5-python3.13-beets-alternatives-0.13.4 \
  /nix/store/rgqybk2zhgjl7hngkwab80z00nfayskg-python3.13-beets-alternatives-0.13.4-dist \
  /nix/store/79ss5irhx0nkw7jh178sdsgks9z96ynr-python3.13-beets-audible-1.1.0 \
  /nix/store/vb74bq90hn2kbr8llvcn7cd3xymnddih-python3.13-beets-audible-1.1.0-dist \
  /nix/store/vdabjasyp56ibyi5dwrnlsdha5zfnmwg-python3.13-gst-python-1.26.0 \
  /nix/store/lmjy3dcx06dgwbr6myac0r3gfhqm38jr-python3.13-gst-python-1.26.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 107 packages built:

- alpaca
- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- cobang
- cosmic-greeter
- exaile
- gtg
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-bandcamp.dist (mopidyPackages.mopidy-bandcamp.dist)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-iris.dist (mopidyPackages.mopidy-iris.dist)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-jellyfin.dist (mopidyPackages.mopidy-jellyfin.dist)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-listenbrainz.dist (mopidyPackages.mopidy-listenbrainz.dist)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-local.dist (mopidyPackages.mopidy-local.dist)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mopify.dist (mopidyPackages.mopidy-mopify.dist)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpd.dist (mopidyPackages.mopidy-mpd.dist)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-mpris.dist (mopidyPackages.mopidy-mpris.dist)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-muse.dist (mopidyPackages.mopidy-muse.dist)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-musicbox-webclient.dist (mopidyPackages.mopidy-musicbox-webclient.dist)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-notify.dist (mopidyPackages.mopidy-notify.dist)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-podcast.dist (mopidyPackages.mopidy-podcast.dist)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-scrobbler.dist (mopidyPackages.mopidy-scrobbler.dist)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-somafm.dist (mopidyPackages.mopidy-somafm.dist)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-soundcloud.dist (mopidyPackages.mopidy-soundcloud.dist)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-spotify.dist (mopidyPackages.mopidy-spotify.dist)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-subidy.dist (mopidyPackages.mopidy-subidy.dist)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-tunein.dist (mopidyPackages.mopidy-tunein.dist)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-ytmusic.dist (mopidyPackages.mopidy-ytmusic.dist)
- nwg-displays
- nwg-displays.dist
- orca
- pantheon.elementary-session-settings
- pitivi
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-alternatives
- python312Packages.beets-alternatives.dist
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets-minimal
- python312Packages.beets-minimal.dist
- python312Packages.beets-minimal.doc
- python312Packages.beets-minimal.man
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev
- quodlibet
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- quodlibet.dist
- quodlibet.doc
- soundconverter
- soundconverter.dist
- supergee
- x11docker
- xpra
- xpra.dist

---
### `aarch64-linux`

  :white_check_mark: 106 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- cobang
- cosmic-greeter
- exaile
- gtg
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-bandcamp.dist (mopidyPackages.mopidy-bandcamp.dist)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-iris.dist (mopidyPackages.mopidy-iris.dist)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-jellyfin.dist (mopidyPackages.mopidy-jellyfin.dist)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-listenbrainz.dist (mopidyPackages.mopidy-listenbrainz.dist)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-local.dist (mopidyPackages.mopidy-local.dist)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mopify.dist (mopidyPackages.mopidy-mopify.dist)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpd.dist (mopidyPackages.mopidy-mpd.dist)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-mpris.dist (mopidyPackages.mopidy-mpris.dist)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-muse.dist (mopidyPackages.mopidy-muse.dist)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-musicbox-webclient.dist (mopidyPackages.mopidy-musicbox-webclient.dist)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-notify.dist (mopidyPackages.mopidy-notify.dist)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-podcast.dist (mopidyPackages.mopidy-podcast.dist)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-scrobbler.dist (mopidyPackages.mopidy-scrobbler.dist)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-somafm.dist (mopidyPackages.mopidy-somafm.dist)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-soundcloud.dist (mopidyPackages.mopidy-soundcloud.dist)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-spotify.dist (mopidyPackages.mopidy-spotify.dist)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-subidy.dist (mopidyPackages.mopidy-subidy.dist)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-tunein.dist (mopidyPackages.mopidy-tunein.dist)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-ytmusic.dist (mopidyPackages.mopidy-ytmusic.dist)
- nwg-displays
- nwg-displays.dist
- orca
- pantheon.elementary-session-settings
- pitivi
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-alternatives
- python312Packages.beets-alternatives.dist
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets-minimal
- python312Packages.beets-minimal.dist
- python312Packages.beets-minimal.doc
- python312Packages.beets-minimal.man
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev
- quodlibet
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- quodlibet.dist
- quodlibet.doc
- soundconverter
- soundconverter.dist
- supergee
- x11docker
- xpra
- xpra.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 76 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-bandcamp.dist (mopidyPackages.mopidy-bandcamp.dist)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-iris.dist (mopidyPackages.mopidy-iris.dist)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-jellyfin.dist (mopidyPackages.mopidy-jellyfin.dist)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-listenbrainz.dist (mopidyPackages.mopidy-listenbrainz.dist)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-local.dist (mopidyPackages.mopidy-local.dist)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mopify.dist (mopidyPackages.mopidy-mopify.dist)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpd.dist (mopidyPackages.mopidy-mpd.dist)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-mpris.dist (mopidyPackages.mopidy-mpris.dist)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-muse.dist (mopidyPackages.mopidy-muse.dist)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-musicbox-webclient.dist (mopidyPackages.mopidy-musicbox-webclient.dist)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-notify.dist (mopidyPackages.mopidy-notify.dist)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-podcast.dist (mopidyPackages.mopidy-podcast.dist)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-scrobbler.dist (mopidyPackages.mopidy-scrobbler.dist)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-somafm.dist (mopidyPackages.mopidy-somafm.dist)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-soundcloud.dist (mopidyPackages.mopidy-soundcloud.dist)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-spotify.dist (mopidyPackages.mopidy-spotify.dist)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-subidy.dist (mopidyPackages.mopidy-subidy.dist)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-tunein.dist (mopidyPackages.mopidy-tunein.dist)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-ytmusic.dist (mopidyPackages.mopidy-ytmusic.dist)
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-alternatives
- python312Packages.beets-alternatives.dist
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets-minimal
- python312Packages.beets-minimal.dist
- python312Packages.beets-minimal.doc
- python312Packages.beets-minimal.man
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 76 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-bandcamp.dist (mopidyPackages.mopidy-bandcamp.dist)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-iris.dist (mopidyPackages.mopidy-iris.dist)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-jellyfin.dist (mopidyPackages.mopidy-jellyfin.dist)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-listenbrainz.dist (mopidyPackages.mopidy-listenbrainz.dist)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-local.dist (mopidyPackages.mopidy-local.dist)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mopify.dist (mopidyPackages.mopidy-mopify.dist)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpd.dist (mopidyPackages.mopidy-mpd.dist)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-mpris.dist (mopidyPackages.mopidy-mpris.dist)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-muse.dist (mopidyPackages.mopidy-muse.dist)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-musicbox-webclient.dist (mopidyPackages.mopidy-musicbox-webclient.dist)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-notify.dist (mopidyPackages.mopidy-notify.dist)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-podcast.dist (mopidyPackages.mopidy-podcast.dist)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-scrobbler.dist (mopidyPackages.mopidy-scrobbler.dist)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-somafm.dist (mopidyPackages.mopidy-somafm.dist)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-soundcloud.dist (mopidyPackages.mopidy-soundcloud.dist)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-spotify.dist (mopidyPackages.mopidy-spotify.dist)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-subidy.dist (mopidyPackages.mopidy-subidy.dist)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-tunein.dist (mopidyPackages.mopidy-tunein.dist)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-ytmusic.dist (mopidyPackages.mopidy-ytmusic.dist)
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-alternatives
- python312Packages.beets-alternatives.dist
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets-minimal
- python312Packages.beets-minimal.dist
- python312Packages.beets-minimal.doc
- python312Packages.beets-minimal.man
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev
