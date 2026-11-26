From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ca-certs-nss: 3.131.1 -> 3.134
Date: Thu, 26 Nov 2026 01:54:59 +0000
Message-ID: <593253.c7180275929@nixpkgs.nixlore.dev>
In-Reply-To: <593253@nixpkgs.nixlore.dev>
References: <593253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593253#issuecomment-7180275929
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593253`
Commit: [`123f108011d39f913e09c12ed7fec11fe4fe93fc`](https://github.com/NixOS/nixpkgs/commit/123f108011d39f913e09c12ed7fec11fe4fe93fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/123f108011d39f913e09c12ed7fec11fe4fe93fc..pull/593253/head))
Merge: [`7bd5a72144a8bfd893cef14cf16d1cf4f2890b67`](https://github.com/NixOS/nixpkgs/commit/7bd5a72144a8bfd893cef14cf16d1cf4f2890b67)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737973384/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyf6zrcqg6q73bhihhgvqzy83phl3rkf-ocaml5.5.2-dns-client-mirage-10.2.7-dev \
  /nix/store/xiymqi0ikxhbrvvx98q6ld7d0p95myv1-ocaml5.5.2-dns-stub-10.2.7 \
  /nix/store/mcva1925hr17kn0d6ik9k0a69gn0cir8-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/16ng3ivjy58liwmfhbjfci16lplii2i5-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/dqi8shrg7xsdgpg1z8z4c0yk2pn3d23p-ocaml5.5.2-dns-cli-10.2.7-man \
  /nix/store/73yx1pw000j6z9famj66frifa60ink9m-ocaml5.5.2-gluten-mirage-0.5.2-man \
  /nix/store/01d0c9inf5y9fhimarfz19hvi80ppc5c-ocaml5.5.2-ca-certs-nss-3.134-dev \
  /nix/store/2lk42g0r5qca6yb5ga3nk1zmf7n6l7l9-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-man \
  /nix/store/3wglh9ibv7ciisxc6adyhzrzarai3jid-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/bc2w4lapyb5f9n363izddklf2w7aavjy-ocaml5.5.2-dns-client-mirage-10.2.7-doc \
  /nix/store/x9kmbpim9ncf3cwnzzl72qi42sny2z39-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/mgp2kq1mms17iq470md17yf1hxqxhhgy-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/rqdh7hryx1n12n8013vm5fwb1ak5jpyc-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/l86wy8zfifqa8wh59p8akbhw5bshbplp-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/kwhlxfyxkfv81xw8z7wkbg544264h776-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-dev \
  /nix/store/zqh3dwzi1giyn3i1yh2xs2yjgiknj0hj-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/sbppjlc10rdp4b4yfv0714bhpaa2h8w7-ocaml5.5.2-conduit-mirage-8.0.0-doc \
  /nix/store/mw4anyg4znk9nq6xmkm8hn882602hxv7-ocaml5.5.2-dns-cli-10.2.7-doc \
  /nix/store/v3lzsyrn0i4dyz660pn9cmkjfwkrxbm6-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/ws4qw6gy0y42aci4czsnw93pxnvlv774-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/4piwd4vwd9a6fpf5wp2as0ycac0bp8wj-ocaml5.5.2-gluten-mirage-0.5.2 \
  /nix/store/y2777ds3ydb78cn02wdxiicj4i4kw3vx-ocaml5.5.2-ca-certs-nss-3.134 \
  /nix/store/506nzg2qvxvgq8dalk6p2x0hf4933646-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/gcyz4jsmicq7vpdc6aw4fbwnfgbr7han-ocaml5.5.2-dns-resolver-10.2.7 \
  /nix/store/z779070azkzv2k8jcsyxdcb0m0prmfpj-ocaml5.5.2-letsencrypt-mirage-2.1.1-man \
  /nix/store/6a7mywkicza3izx930if6s1rm9ska85f-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/6ydmqzx5nypf84alhw7f9h1h3jw4j177-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/89cvkg2cw5dy1ranwqy3fpq8j3nxywqx-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/gyb1xcl5qgx0mxjy3iwsfk96mbnggfwf-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/f6q87sjka2alw1fnq7s6dsgcci6ky0c5-ocaml5.5.2-gluten-mirage-0.5.2-doc \
  /nix/store/jllmd92npm91fbnqz0bzd5fpgvba37an-ocaml5.5.2-dns-stub-10.2.7-doc \
  /nix/store/dyqxvmcv3qjhnwds828w24akhi345ir3-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/1rpsrycm20f44i7v1z2m23m45w8i86zs-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/4nrrv8if7w8gj4pgfka2km7vij306hsv-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/16krqhdw6hrikbp92a9hraqnqbxymglf-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-doc \
  /nix/store/7gqv9m7dp4x75vdhmxrf6zlzdgps2xir-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/4pfczd2xk3dgrc2jcx51nl1qadgmbixs-ocaml5.5.2-gluten-mirage-0.5.2-dev \
  /nix/store/z6ynp6h1y03mdc1kql2rikmz8dfi9s30-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/4f4z5h5pyfx921adg8sf3mn003rfaxbr-ocaml5.5.2-dns-certify-10.2.7-dev \
  /nix/store/x8bpfyxll7jdad26rdp0wvhdjd8ggn8y-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/s9bjfbwk2ba72plsbc4nh5bbjci7vrhp-ocaml5.5.2-conduit-mirage-8.0.0-man \
  /nix/store/5d3nvkc57k9nqhngprwaxkgx02bjjc60-ocaml5.5.2-dns-resolver-10.2.7-doc \
  /nix/store/1bnl6h27ffh5zvl89f44xcp8v6rz36c5-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/gxw7jviampmxqz28d0ll4r97z2bx4j1i-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/0jlkmiwia38awlkgwkmvl3lzg0w0svb3-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/ibsp1ir4fhpwvr424zlxk1rgaiakdrzp-ocaml5.5.2-mimic-happy-eyeballs-0.0.10 \
  /nix/store/2s1i8c3rr3n678ynz2v8gvqiyh2gx0fz-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/hpkxz95m2z05hnq8bk8ngbs01y7mfbw3-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/k0q0rjsp009x8m24fh7wvbw157cxq1s9-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/17layyavckzrxggrfzazs9nkr8kb3w3z-ocaml5.5.2-ca-certs-nss-3.134-doc \
  /nix/store/mw2w8cmdwbihx9s7bm4gykgimpmwyj05-dnsvizor-0-unstable-2026-09-28 \
  /nix/store/c4srb4y3qrsxws2vfk8v1vm96an1asq5-ocaml5.5.2-dns-client-mirage-10.2.7 \
  /nix/store/2irvgisc45ylsdbpbcdqf1y55n64wlb8-ocaml5.5.2-dns-resolver-10.2.7-man \
  /nix/store/wnipga1qnb76zrffa7m4ic7pnd9g987y-ocaml5.5.2-conduit-mirage-8.0.0 \
  /nix/store/908lg1pjb7g5b6xcx3r9gj5xlcfkhxx7-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/j4s2vyrvipa580x90ax1q0f3z4g83swc-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/vha6hl715rjnlfv4i4msqnq671xmbns6-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/afkzsqwqhp9w8zh8ik4myvkgcvg3k66n-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/dlcdlrmlqvia6ckbkqcg47w8il2sxfrb-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/fsndvwl2r1gq7wc0a1nhrmd4573sqni4-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/nvbpfmbyhnycjqfyhlkhywanyv42l3hq-ocaml5.5.2-dns-certify-10.2.7 \
  /nix/store/jph5sfrq1rxhrzfqlbqhq9237slrz431-ocaml5.5.2-conduit-mirage-8.0.0-dev \
  /nix/store/300x1g6c0s1xbm67r9bzj0brd8glnmqn-ocaml5.5.2-dns-cli-10.2.7-dev \
  /nix/store/1i3njr5avlz6hgqgwl1mpqd9qvxfmmhl-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/4l97cpddnkji7nwjp38f7w6q7mvp3xwq-ocaml5.5.2-dns-stub-10.2.7-man \
  /nix/store/jv75463qqzha2n34h1n336qk45s32zld-ocaml5.5.2-ca-certs-nss-3.134-man \
  /nix/store/izf30alcap8j74v838s0mzqwh3l335a3-ocaml5.5.2-dns-cli-10.2.7 \
  /nix/store/bi1qm20xnbmijfa2mh86ai0fwh3m76px-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/ixwjgy8jw0s16ms6cfsrg6rx7i1ckmjy-ocaml5.5.2-dns-client-mirage-10.2.7-man \
  /nix/store/50qacr6mhcaqydp5958hjj9v09v1k5r9-ocaml5.5.2-dns-certify-10.2.7-man \
  /nix/store/v9s8dx62s364sax1qkcdzsns1myxc41q-ocaml5.5.2-dns-certify-10.2.7-doc \
  /nix/store/3vsvrxvg5hvn8y1i9gh6rhpwn0xpbkhb-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/1jj29lx04p6jd6wizyqdmmxr2ppwa4r8-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/s3dfv0nc2rjgr13gpj4kq921yxls6357-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/cqsggb729h8by32yq6nixh6fksplfqc7-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/9i57k470fr7wxwc9k3n78gqqcz8bixlq-ocaml5.5.2-dns-stub-10.2.7-dev \
  /nix/store/3am46y9v45hj6y956mb10ia636i4g3qm-ocaml5.5.2-dns-resolver-10.2.7-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ck3g07b99jzm3l1h9dpznrpqrghg7ng0-ocaml5.5.2-dns-certify-10.2.7 \
  /nix/store/6xmhbfnz9rl36kxxjywrzdmjq5k3wc4n-ocaml5.5.2-letsencrypt-mirage-2.1.1-man \
  /nix/store/vhd4dzgmmzi6vp63zkqmnlgjzwqg1y8c-ocaml5.5.2-dns-client-mirage-10.2.7-dev \
  /nix/store/vpgfxgxrp894f6q58glibfpqs0wi7kw1-ocaml5.5.2-dns-stub-10.2.7 \
  /nix/store/s87g2y05p37lkd4m7z1m8z6xfrns4jqs-ocaml5.5.2-dns-certify-10.2.7-doc \
  /nix/store/vc5l49fjsmmajfa7jv5z8v2dr24ycn63-ocaml5.5.2-gluten-mirage-0.5.2-doc \
  /nix/store/kvnjsm0dy7wrq2x26229vj3v7v1lq5p9-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/zg9j4vrmns659vb7gcay392rh9j9fqng-ocaml5.5.2-dns-client-mirage-10.2.7-doc \
  /nix/store/iv52lpk7b2vsx167bxpjz4vfdhha3d7x-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/6x4xycd1q9rm99mn92110wdm9hna2pid-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/6zm66c82c5kw9ldik95cm09lzb8ri9rd-ocaml5.5.2-dns-client-mirage-10.2.7 \
  /nix/store/889nk5w6xrsa7izmh4fkqsfvwbrwwcbk-ocaml5.5.2-conduit-mirage-8.0.0-man \
  /nix/store/qi8cxmf9lnkiq27bpckh8ji4hvb524hy-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/w6ydyhj0dsbfv2pc870xbgbmvd5dbdpd-ocaml5.5.2-dns-resolver-10.2.7 \
  /nix/store/anvbc8n6vcd7bg8kfyckwgw73gp33m9y-ocaml5.5.2-conduit-mirage-8.0.0-doc \
  /nix/store/7498gjfj8g2zbsmlra2jj8sh0n9mndxa-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/2pa7pisy3ixji6ch6i4y1jf30fn58v4k-ocaml5.5.2-mimic-happy-eyeballs-0.0.10 \
  /nix/store/aiwmd5pf77dgmqf5j3drjk33md7vc0ji-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/177c8f5mppy7lsvc0c5d2dm982s7mywa-ocaml5.5.2-dns-cli-10.2.7-doc \
  /nix/store/7fj70cf60a3brwzhrq5vkwydwm08k5cp-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/dy04y9v5c562m4b2nifchl9d10iwp2mk-ocaml5.5.2-dns-stub-10.2.7-man \
  /nix/store/nimlbxvrgmqdhk0kbczz2rgip4djm3cw-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/bk69m2gk4n5v9vbir1cmdzn2rscq4wwk-ocaml5.5.2-dns-cli-10.2.7-dev \
  /nix/store/3wkbf6rbwm9w5afy5h8nx61l0lzndvph-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/119kmwrld0z00kis95v9n8f1ljizn4sn-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/vdvh5y24z246135mh1wklqcibk67yf5l-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/kmxa2f20hmrhyyicxllg2f249rv6xyq6-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/mpdgl58yqpclx3007ms120igmx4cnxzz-ocaml5.5.2-dns-resolver-10.2.7-man \
  /nix/store/hksc44hzak1i7k4hisxq8s4x1ib0hrpp-ocaml5.5.2-ca-certs-nss-3.134-man \
  /nix/store/kgc7zrgwqr041daa2qf77z2a3np1mvwp-ocaml5.5.2-dns-cli-10.2.7-man \
  /nix/store/x0gxj640krlmgs5izm13ccf4f68dm022-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-dev \
  /nix/store/ghj0cp0jpgvq5phh2440d4kpgd1fdig0-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/xam3rndgv7igydl6ll57dmm9yxa8yz5y-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/fc7lnf75pw3mx9h4ywhp4hqizg5fyv0k-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/s2srqv2127i8jc81drrg04bsksizphvg-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/halawdnrrrmp8snrir8ilvq4zvlci8y9-ocaml5.5.2-dns-resolver-10.2.7-dev \
  /nix/store/1nhg113hrr3arxz5l5wr4rr1wws20agl-ocaml5.5.2-dns-cli-10.2.7 \
  /nix/store/hix01ps6nr3qmwzrbaqrydcnaz2kr3kx-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/9qb0bfp043vckv8wa22r1pl50nzcr2xp-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/j31wlssl351xl08s5wk9krc1w3mf096x-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/98kw32rymj13lb0895gsgdrri9b9afp2-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/0v859rhddg5whn5dsndrbc1y90kj595d-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/ds0ci35igc93fdhrzvm0ydzjmwizbwpy-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/rf01y0iriy7fc9w5rwa92lrxp4mfv5wr-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/m65fwz3jia2yb2g0s2zp7pc3wjny8b6w-ocaml5.5.2-gluten-mirage-0.5.2-man \
  /nix/store/4kcdink9m184m9jm12883aw4qi4639gp-ocaml5.5.2-dns-certify-10.2.7-dev \
  /nix/store/1a8wikh5k2k168ldmaaq62z6s601j5wv-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/nbkzhm2651ca4gpfixzjym5z7y3pzh39-ocaml5.5.2-conduit-mirage-8.0.0-dev \
  /nix/store/70x4cp9cn66v539b9q4hwm6nlaqihy6y-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/5f3kb8nif7fvahwkwz51vqwv474ic7nc-ocaml5.5.2-ca-certs-nss-3.134 \
  /nix/store/hbw20id8njn99nr4kmnar0bbyrxhmg42-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/mr8p6gjwbyij0vc02l93fggdq38hwnl7-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-doc \
  /nix/store/ihk28wxm9g79jhilipryl0ifxz9g8kjs-ocaml5.5.2-dns-stub-10.2.7-dev \
  /nix/store/c8anai47851493xi1zmv2zacawav36dl-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/i7k64dh4334ii21882acxq3vvwagh37q-ocaml5.5.2-dns-stub-10.2.7-doc \
  /nix/store/1n7qslicy8mqbwba40fk690gfvqwww4b-ocaml5.5.2-dns-certify-10.2.7-man \
  /nix/store/d6r6llxklr8qg6dvrc9mz6ssxk05603f-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/rfk600jiij1vh0zfp07p21bq8c8sv51a-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/ljdgiybg6fv5mv0rhwl7asq62mba04pa-ocaml5.5.2-conduit-mirage-8.0.0 \
  /nix/store/x9dgfdfp15xijw3hzdfafagfqw581033-ocaml5.5.2-gluten-mirage-0.5.2-dev \
  /nix/store/g3klxbxbnh2vxb9234d5drlh3dh4ndd5-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/0pqq3k36v28mdwmr7gw91x59hxd7svng-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-man \
  /nix/store/w9cs7ynyfyrr3bjm2xsycvh3qlik4mzv-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/bahbii4qk2bzfgka59wfvd0v7hakf7qm-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/vlmilb79wm46rc149n0wswq3wbmdnrff-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/qrdz31rc6g0saa8fdi6yd53ykyhqpyjh-ocaml5.5.2-dns-client-mirage-10.2.7-man \
  /nix/store/wlhkf039zvnxv9zjrj8wx56c8b4fjn3q-ocaml5.5.2-gluten-mirage-0.5.2 \
  /nix/store/ix52g70v6592s02yc268figsc8rqh09p-ocaml5.5.2-ca-certs-nss-3.134-dev \
  /nix/store/1g4v9bma04n6accwhghajv1aq2vihjg8-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/rrsam154q5wrcjp9cpfqybq05bs7rqiv-ocaml5.5.2-ca-certs-nss-3.134-doc \
  /nix/store/bwwawrqz6d21y374bq3qy4d3n4dk00rs-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/5hkbr9zkfdjwvnvzi817j7ah7n5z5r1f-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/f9nnmrd262izjgmdzyjynqqfkynpvhnq-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/8cfrmz52d7f6gddg3p9lsfbzajc8rpzq-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/lqghwxxfrj5zimvq6jrwbwhg088yrp93-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/xzcaqc6m1448zlalvqcjfcm9lqgxyzjp-ocaml5.5.2-dns-resolver-10.2.7-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vzp5wp51mjmf619jr3p01zspmpky62f-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/946dxi0ykp9i2c0kcmgmyyr5lkkn6vv1-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/biz1wj9v4sj7jzasps0q8jj5bhiqvgnf-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/pwjzlcw85pbz75lc96mblwy2y0izj6gy-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/fv0p1308bznkyp4pnc7nnyg2vkn6r75l-ocaml5.5.2-dns-client-mirage-10.2.7-dev \
  /nix/store/3ms86fl0c9a1bq7fvlffdnx4gdhkid3y-ocaml5.5.2-ca-certs-nss-3.134-dev \
  /nix/store/jbi3s68zrr6bzagsqh8g7sdwi8y69q3f-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-dev \
  /nix/store/08ivqayi7w4j9zxlxamaqra4sda1f7d7-ocaml5.5.2-dns-certify-10.2.7 \
  /nix/store/zgskqc87nfslqklw0vv8fpzabskzr2qz-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/n07d7wx0yad7xwxb1zkffyfv55ra9xfc-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/lm50vvs527czk6g5zvr5db32d14m9i4w-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/7qprhffsqak8g7pfq2pnphpc90mnx9ga-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/g3jgg4r9vsbaynk63a2d9hcm8hwih2v0-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/pwi452d0smhhza9gfrv5awhysr0y7s4a-ocaml5.5.2-ca-certs-nss-3.134-doc \
  /nix/store/wfavhyhd7hx1f47ypsfmfwadic9wa1pw-ocaml5.5.2-dns-client-mirage-10.2.7-doc \
  /nix/store/kxmzjz5msp7hirhcylqvpj96lkkkm8iy-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/k4w15jlgnvsz2f6y0qy1ycwqs58drr2c-ocaml5.5.2-dns-resolver-10.2.7 \
  /nix/store/p93mxm3krvkwg8lard8gy03wzzwjnza8-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/8vrcp1ab0j8z55zf9az9a0j6rmznhgz6-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/b7x76cy85ixndchdam8pd3xhqwil0mc8-ocaml5.5.2-mimic-happy-eyeballs-0.0.10 \
  /nix/store/fbvs71kghqq3n8lzmhvhx31jw9kxra2a-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-doc \
  /nix/store/b7ffihzvmci7nj1j6wckp2nxckb86aj4-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/wn6lgkz67zgjkq1fj9byzrx2gic4mybh-ocaml5.5.2-dns-certify-10.2.7-dev \
  /nix/store/53gvsi6khwrfaxlglkl62g2hghmcvdj0-ocaml5.5.2-dns-resolver-10.2.7-doc \
  /nix/store/0mb42yd40g7khxhx4jqblvj2r7i0b1ci-ocaml5.5.2-conduit-mirage-8.0.0-doc \
  /nix/store/fbhg1zadi7vswsdgihhdy6jwkslsgn3g-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/vixq6zba492rc05691jhp8hsdcz5bp4z-ocaml5.5.2-ca-certs-nss-3.134 \
  /nix/store/8874bhxig7g87lzr95221xrdlyi6ifcb-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/a46ag35pcg3rq7kqjggy15ysvylhljyz-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/7p5q8gdw55zqyldxg4cysp4dn8yk08id-ocaml5.5.2-gluten-mirage-0.5.2-doc \
  /nix/store/xhh427k897d5fvd3if0q7m9f6ilz91yj-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/fa75fmx4q1rpxwf7i308xgg3fddmj4x2-ocaml5.5.2-conduit-mirage-8.0.0 \
  /nix/store/s5mllk95q73v9psm9d3nymdjkh6a4nk5-ocaml5.5.2-dns-cli-10.2.7-man \
  /nix/store/14lgv4q2463810k14gannmpwbvm627c7-ocaml5.5.2-dns-client-mirage-10.2.7 \
  /nix/store/ys959s7hqhg6sqk28vfq9p86ids5fs5r-ocaml5.5.2-dns-stub-10.2.7-doc \
  /nix/store/higw0cxf408rikwg1y3b34hcmdxl2b67-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/2fjp8ad7kjj5havp6099vh37076qywfz-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/yk9d0i8jpaqdng81jcdqk1aijbfsvprw-ocaml5.5.2-conduit-mirage-8.0.0-dev \
  /nix/store/d8dpc0n24724g1pfrszd5zczygc4mipz-ocaml5.5.2-dns-resolver-10.2.7-dev \
  /nix/store/dsa79bfdmbv9s7kcnn2vvghd18kgwi8c-ocaml5.5.2-dns-stub-10.2.7 \
  /nix/store/xx8i17lxj2y6i50l458pjjh8s99rdnda-ocaml5.5.2-dns-certify-10.2.7-doc \
  /nix/store/izwp1k51rrmids7qkmgrmzglxrzz2ykc-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/02gjlwc52vb8x6x99fraxxxpp8b1fyq3-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/7348xl953nyyv0r6hp6s0skxsrxm8pam-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/59mdhvhg1y3d7z74ykkrkhhn8hdm8lgz-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/a7s45x4ncimhbrclbbh58mda7g7amkn8-ocaml5.5.2-gluten-mirage-0.5.2-dev \
  /nix/store/divdxjzjfzzz565mshr9qi3rvswkbg8y-ocaml5.5.2-dns-stub-10.2.7-dev \
  /nix/store/z51kb7m3d42j8rv4m73wl2aswabsh70n-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/6k6z4vk5c5q9zjq221pphvsxr7hyx3xx-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/4d5xyx63vrkymj3k1aay07by5bm53iq9-ocaml5.5.2-dns-cli-10.2.7 \
  /nix/store/yswf38n3xhnljky1zi0sal6vc70mzfbf-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/5v9n9cyi28ngqihj4ghdgqr499dk2nc7-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/7r0i580kifn7b75jzal58qnimhjwqm3v-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/crdr7riv10hbc6y5slbz1c2dlcd1agan-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/kbylkg60yw01cliqrj2ls20iiwkj2xac-ocaml5.5.2-gluten-mirage-0.5.2 \
  /nix/store/y0q0286d1hyilmbk4x2k237w6vssx21x-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-man \
  /nix/store/gdvpm1gy4204xvrplprd24fkyr8x0la1-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/krz7y5ywibr5pbxna6d84cvwdy8y76al-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/1ai55cbg3zbsyqgax7nkl03y4iksy1sg-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/cs4kndjf8pd8zjcrp1wcxq264jpx9agf-ocaml5.5.2-ca-certs-nss-3.134-man \
  /nix/store/gzmcxh3a674vw42a034ylngv59cq0lf2-ocaml5.5.2-dns-client-mirage-10.2.7-man \
  /nix/store/d5cm675175im148jp4sc17f3s2h9nl08-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/wc0xrb7a3lhypmsianb2clv0l9z0qj56-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/gf6ddfr02g9qsc44pq51gvvi5z91xymj-ocaml5.5.2-dns-stub-10.2.7-man \
  /nix/store/i2hw19fmj8sh7q1827cyzvccwg2babvh-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/nckab0r988w2q5nww2agknyknmdqyl9b-ocaml5.5.2-dns-cli-10.2.7-doc \
  /nix/store/5aldxj7aqh0k3axj05asgqhd7gs76lqr-ocaml5.5.2-gluten-mirage-0.5.2-man \
  /nix/store/62876nkjqyb9n199w6r74p8ac0q8q7s1-ocaml5.5.2-conduit-mirage-8.0.0-man \
  /nix/store/3k8x02ykyvvbn9ybkmc3p6pkzg1vh7aq-ocaml5.5.2-dns-resolver-10.2.7-man \
  /nix/store/95yhp3xwrsrw9had4rh98kklxyjx1z4y-ocaml5.5.2-dns-cli-10.2.7-dev \
  /nix/store/6rggvdvcll6wsvg96qhmhqpfndyb05m7-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/964fcg5q14pc8x524bb5wx85xpl1f6bb-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/mgyvj9al0syp0r6i87v30qm74pzxlbbf-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/a19r4ns4dcwjbd7s1yir8xr15gq6iqak-ocaml5.5.2-dns-certify-10.2.7-man \
  /nix/store/yimd7qjnp5r90wyls0zbnack8p83mcfy-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/m0n532iglqn69j3ik8wgf78qln1i1gqq-ocaml5.5.2-letsencrypt-mirage-2.1.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- ocamlPackages.ca-certs-nss (ocamlPackages_latest.ca-certs-nss)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- dnsvizor
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- ocamlPackages.ca-certs-nss (ocamlPackages_latest.ca-certs-nss)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 19 packages built:

- ocamlPackages.ca-certs-nss (ocamlPackages_latest.ca-certs-nss)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
