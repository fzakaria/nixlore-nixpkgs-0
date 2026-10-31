From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zope-proxy: 7.1 -> 7.4
Date: Sat, 31 Oct 2026 14:58:15 +0000
Message-ID: <475537.c6545046445@nixpkgs.nixlore.dev>
In-Reply-To: <475537@nixpkgs.nixlore.dev>
References: <475537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475537#issuecomment-6545046445
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 475537`
Commit: [`1b1bbbf4adfd1c36228ba72cfdaffa75de3f1d0c`](https://github.com/NixOS/nixpkgs/commit/1b1bbbf4adfd1c36228ba72cfdaffa75de3f1d0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b1bbbf4adfd1c36228ba72cfdaffa75de3f1d0c..pull/475537/head))
Merge: [`51b7d739eec4c9f32288dbd0d116883b294abc1e`](https://github.com/NixOS/nixpkgs/commit/51b7d739eec4c9f32288dbd0d116883b294abc1e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41206906649/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ihi9nmshc87n6mlkxfgxkzazlp6y86g-python3.13-zope-index-8.0-dist \
  /nix/store/f34q5hg5j34rji18qy6a0mvakxqjvh66-python3.14-zope-index-8.0-dist \
  /nix/store/x5nk2n2hy2jdg9kbrjg463lblav8ksj6-python3.13-zope-security-8.3-dist \
  /nix/store/8b4kkwzwaq1618100xg2by8cw1cy6xp1-python3.13-zope-size-6.0 \
  /nix/store/ydi9j1yqn0xbrvkppz2r75p0aqijbldm-vulnix-1.12.5 \
  /nix/store/hrybhq98zchdcpnd5vjr8c4mny6j5znr-python3.13-zope-deferredimport-6.0-dist \
  /nix/store/qj0gq37zsqjrvna6j7yawjhps4cll8g5-python3.14-zope-size-6.0 \
  /nix/store/fx3k58vkrqx8nnl6md3fxj33ism1bwck-python3.14-zodb-6.3-dist \
  /nix/store/g2ylbfqr3mdf6njfdxbbndlz83049qsg-python3.14-zope-security-8.3-dist \
  /nix/store/jg5n1b3dxghxcbz064rl9pf58xzqa9fr-vulnix-1.12.5-man \
  /nix/store/hyg176sr6imbw8ghf1467yg420x4nay5-python3.13-zope-location-6.0 \
  /nix/store/mwlpzn7wkzi8r3kynla9ygh63h9mfx7j-python3.14-btrees-6.5-dist \
  /nix/store/6mimx2mfaxkiw2sxd3abhgrs8jsnrdvw-python3.14-zodb-6.3 \
  /nix/store/5z1z08nhwrdlihzczkgvddmmm6bnrgp3-python3.13-zope-deferredimport-6.0 \
  /nix/store/m4lwyl6339hw4b9irkf3n8n2csdxzid8-python3.14-zope-copy-6.0 \
  /nix/store/wdyfca9lvmm7z2hx2gjnnq1zbxm52782-python3.14-zope-size-6.0-dist \
  /nix/store/qsk4vw1xzm7pks8bpsbh4hpgjixzaz19-python3.14-zope-deferredimport-6.0-dist \
  /nix/store/gcm0xi94aq2495imyarmg9l5r8vljg2v-python3.14-zope-security-8.3 \
  /nix/store/9hwb3si9llk2mbi8yhihvi4bv3xn9c32-python3.14-zope-index-8.0 \
  /nix/store/9ncx3hpc4gsd1l5yv47g1n2l21mwf3aq-python3.14-persistent-6.8 \
  /nix/store/cmv8lcv2d4mi7hnazkpwmrcpgb49n7h0-python3.13-zope-index-8.0 \
  /nix/store/5hbpdahvmm0jf747d8hm6fi1kjmhzfaf-python3.13-zodb-6.3 \
  /nix/store/yvk6rx8h15lbk2hrmc0155bvrwxwc4yf-python3.13-zodb-6.3-dist \
  /nix/store/nhxgv6rds96f7h3vgqdixblkj72wys2j-vulnix-1.12.5-doc \
  /nix/store/ss13bwdqq4akmgvs91rs3wjy2d5gjww1-python3.13-zope-location-6.0-dist \
  /nix/store/9s0a7v57aic4zs77pdr7zzsh7m9yw08z-python3.14-zope-proxy-7.3 \
  /nix/store/nkzpx34qmbizhm0ky7kk6qqalfmkdbjl-python3.13-zope-proxy-7.3 \
  /nix/store/sr57rhx764vn0xn8ln3y4n1n7yqb9xan-vulnix-1.12.5-dist \
  /nix/store/qmd4rw1r88mj6xr6cwzq0c13k23nlf7k-python3.14-btrees-6.5 \
  /nix/store/wij6qdlycx7cvqin85nis0lv8nhyfyfp-python3.13-zope-proxy-7.3-dist \
  /nix/store/1nhr7y2ycv3gcyvczkkqbccdrlvqr7zn-python3.13-zope-copy-6.0 \
  /nix/store/nbwzki7ga24m442dil4asvdxlrxg23lg-python3.13-btrees-6.5-dist \
  /nix/store/cblpsyzjzsb5l69a6m9avqm8jx3bn17y-python3.14-zope-proxy-7.3-dist \
  /nix/store/syvgca2f83sm9rvks704pzd77h54q12j-python3.13-persistent-6.8 \
  /nix/store/bxkrfyi67kqysmsarr0rl22g3g7llr15-python3.13-zope-size-6.0-dist \
  /nix/store/2x1v47xfmp5jivq4rrmrbjajdcjxz7nw-python3.13-zope-copy-6.0-dist \
  /nix/store/g9w34k9vnps29wfd7dwcahc27f8f1dhm-python3.14-persistent-6.8-dist \
  /nix/store/iqw1n6v2d7dymq7xqqrfdk9pxmjr6rab-python3.13-btrees-6.5 \
  /nix/store/s805ihyjqnypcqwjk5m16951z1vprmgx-python3.14-zope-deferredimport-6.0 \
  /nix/store/045r3i3gal63m096yxmz9hvy69l9hga1-python3.13-persistent-6.8-dist \
  /nix/store/946d0nbkdkcq809nj0z1v9v1ip4y3rph-python3.14-zope-location-6.0-dist \
  /nix/store/h54hb1irwi2c5hv0f4lh0mi1f9gyrmvp-python3.13-zope-security-8.3 \
  /nix/store/5sf1m4bp1wiqp0ak7xrpayw5yq0y084c-python3.14-zope-copy-6.0-dist \
  /nix/store/8zl33kgix9a7hini5hf8a238xwg3yqsj-python3.14-zope-location-6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i87jfbrjjkdiglnv7xply87qd8wifp6w-python3.13-zope-copy-6.0 \
  /nix/store/vf894q521bxmvfcy15fznbv4yh2v1ig3-python3.14-persistent-6.8-dist \
  /nix/store/gqdsqjxis7irll0fdsy4gvbz40z7c6mv-vulnix-1.12.5 \
  /nix/store/4vwxlpwzyg8nflgaag10bdfx58mp3rfh-python3.14-zope-copy-6.0-dist \
  /nix/store/1jsl6hjv0ii6mw9h4hrqzx3cyrvvy00y-python3.13-zope-proxy-7.3 \
  /nix/store/46gmh08lfxmh0qa6grlfn0brciz5px30-python3.13-zope-size-6.0-dist \
  /nix/store/5203xmsxsm8q1l5p2bnppk58xsk9197b-python3.14-btrees-6.5 \
  /nix/store/189yzbgbng1594xiisi9nmzb1d4cji5h-python3.13-zope-location-6.0 \
  /nix/store/81jl7rkadaq1hx5jrii63kgf7p6b8cqq-python3.13-zodb-6.3-dist \
  /nix/store/3dxr8ipcc6lp02m0hkhnc0iyfxcdjs0j-python3.13-zope-size-6.0 \
  /nix/store/wsq2gns65bz83lfgdlzpk1z05gf3bqsp-python3.14-zope-size-6.0-dist \
  /nix/store/wgg381fxvk3gnbd5ppa1n68h7pris6cz-python3.13-zope-security-8.3-dist \
  /nix/store/c9lhyz8da8fa5fiq2bdqmfsyx1v82nng-python3.14-zodb-6.3-dist \
  /nix/store/h70rxy8f6zbp1sk2x6yy4dgdka7jmpcq-vulnix-1.12.5-dist \
  /nix/store/v5vvdpk6i4bsipmcacas10w7k5y3cn9c-python3.13-zope-proxy-7.3-dist \
  /nix/store/h6j0ijinhyk1pyqh9ya7lxbwvf60zgqd-python3.13-btrees-6.5 \
  /nix/store/0dm4wd9svyj7akmkfwkl7cb86zlpm6ja-python3.14-zope-security-8.3 \
  /nix/store/ifg2bg0z3qqi8vcv5rd11kvg40im70qk-python3.13-zope-index-8.0 \
  /nix/store/jl2hq2h1xdf3wszyjrj5477rc11l7xsn-python3.14-zodb-6.3 \
  /nix/store/3c2mf337vyfydqmw01fps4iyf12i61kh-python3.14-zope-size-6.0 \
  /nix/store/453xr0bg1jhcc7w6x0z83b3jw8lrfcj5-python3.14-zope-deferredimport-6.0 \
  /nix/store/0ibyydaw1xnjk9vr8acr1vd6aw55n2w3-python3.13-persistent-6.8-dist \
  /nix/store/57y7jd7vcjmygnl683csr2vy5pdj530m-python3.13-btrees-6.5-dist \
  /nix/store/5na6ljijf5xmns920mw2xkjkp1ypa0y4-python3.14-zope-security-8.3-dist \
  /nix/store/q8zjkvppr1ah3g7lv7c8nw3alcc9kc3x-python3.14-zope-proxy-7.3 \
  /nix/store/jpm3iqliyw1sqgdyfrh7wa7d923yhz67-python3.14-zope-index-8.0-dist \
  /nix/store/b7198jxymk618h36xpxdxxxhh870h4m6-python3.14-zope-copy-6.0 \
  /nix/store/prx3fpap7b4g9fxcbjf3rcwyxwgm1zys-python3.13-zodb-6.3 \
  /nix/store/7qasi3q3zqaqjsx04yq327p80pvgqpfc-python3.13-zope-index-8.0-dist \
  /nix/store/v566xr27czkwjwc6s9glpy69765a9ir4-python3.14-zope-location-6.0-dist \
  /nix/store/4xladwksci045hc72dkagrngm0sy4h08-python3.13-persistent-6.8 \
  /nix/store/5my81d8f8vzczakdsv3ghkamigh2w5al-python3.13-zope-deferredimport-6.0-dist \
  /nix/store/srnxb0xacfnjn41cd6l0jx27z9z544sz-python3.13-zope-security-8.3 \
  /nix/store/s1axvvk44hqvvy3ab9rmj9df57mdasbs-python3.14-btrees-6.5-dist \
  /nix/store/jlwjwam4bwag1vdgra1na8wwmlbmb40y-python3.14-zope-location-6.0 \
  /nix/store/dk7rrxj70w6s2dcyakg4j0acm80ynxk2-python3.13-zope-deferredimport-6.0 \
  /nix/store/c201l57v9zii236xffx2x9pnciyv5hri-python3.14-zope-index-8.0 \
  /nix/store/bf0h06mjrv4qxzssdp7gv5f07yks8hic-vulnix-1.12.5-man \
  /nix/store/pk34c2vzr4gg56idhcbh227na654w34g-python3.14-zope-deferredimport-6.0-dist \
  /nix/store/nkfwvv6ikkpyzczls2ka65jflkqgvm54-python3.14-persistent-6.8 \
  /nix/store/j160ji5lv488pn9zkg7gbisr76pfbiyc-python3.13-zope-location-6.0-dist \
  /nix/store/zk7fckqj7hbdm548hpvnr7msnfi44pi0-python3.14-zope-proxy-7.3-dist \
  /nix/store/99s6si9q384r4ypxgn3ij9w5v5bgmwm0-vulnix-1.12.5-doc \
  /nix/store/pyj3zv15d6irlw4d744a0k1xxi7w4v18-python3.13-zope-copy-6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ym4l5w23r78dj4kxnazz9yb8abcd4glm-python3.13-zope-copy-6.0-dist \
  /nix/store/2aiq5n3klj8fkm8i9lg0khynzhivd55k-python3.14-zope-deferredimport-6.0-dist \
  /nix/store/cl8kzch6zryfsjh2a1838d3hdhih7vjq-python3.13-zope-index-8.0 \
  /nix/store/s26vsgfc7zp6i0gasqyzl043d0xb6fkb-python3.14-btrees-6.5-dist \
  /nix/store/fa25ffvzkc9gn8li2brqzrnpm5w0cm3s-python3.13-zope-deferredimport-6.0 \
  /nix/store/9yi8856nw98zz06gk34m01yv9cznl04j-python3.14-zope-copy-6.0-dist \
  /nix/store/5cf2fa2703ffmd7xrwlhrx8d8dsawhck-python3.13-zope-copy-6.0 \
  /nix/store/dxy9x19vmd7alkq9xxm8fq3i6xvbyypb-vulnix-1.12.5 \
  /nix/store/bjy9yg99hxnbm3bza61hl33np415068k-python3.13-zope-size-6.0 \
  /nix/store/g6v5qwf5prrfq792fapqh3g5rwn84j4b-python3.13-zodb-6.3-dist \
  /nix/store/7874dpril4llmcr1fllycpx5ygvdvpj9-python3.13-zope-security-8.3 \
  /nix/store/kn5fnvka44i77zsya5hx9az3z2g73cqj-python3.14-zope-index-8.0-dist \
  /nix/store/6gzd3yj5bvd29g7l13jy66gywxv6310m-python3.14-zodb-6.3 \
  /nix/store/1dix06nd4v4wxxfdd2cfi3wa7bpcrva9-python3.14-zodb-6.3-dist \
  /nix/store/6s10hsgw1gvxq5hrlwmrchrd5w46qjpv-python3.14-zope-security-8.3 \
  /nix/store/193i5v5sj5rcrckn87654xzx1wccqj18-python3.14-zope-size-6.0 \
  /nix/store/0mn0l8cg0n57vb1v0pyg8ypkg6jbjivr-python3.14-zope-copy-6.0 \
  /nix/store/sa586rm75krdabcjk2zlay6pad7jyqfv-python3.13-zope-proxy-7.3-dist \
  /nix/store/1w7bvc9hcfbyy04q5237rqgn074b1cdr-python3.14-btrees-6.5 \
  /nix/store/2hz4s4nqxmpffc6abdvi2862hh9fvsx3-python3.13-zope-location-6.0-dist \
  /nix/store/cpqxn8pi98m7gxdb6dragnwh9xlp15yd-python3.14-persistent-6.8-dist \
  /nix/store/kvpczyn70xi2a7jcb6kvq8ddivhpwlwv-python3.14-zope-security-8.3-dist \
  /nix/store/lmwzaf82ibxvyvsqjjicyd6q5hfr9ldv-vulnix-1.12.5-doc \
  /nix/store/9r3ya8vgpxz7rlmal4wdk9a4xpakwpm5-python3.13-btrees-6.5-dist \
  /nix/store/q90lf6rd84gjaw25w0xs9j5qr86gckxw-python3.14-zope-location-6.0-dist \
  /nix/store/h8z9j4m4a0c0bhfdgq572j0cvg5xdfxl-python3.13-zope-deferredimport-6.0-dist \
  /nix/store/1maps0flsnrkwbmxaa2z6if25ll87xnk-python3.13-persistent-6.8 \
  /nix/store/38195y0qv7bq76vn77k04q40n71a4qnf-python3.13-btrees-6.5 \
  /nix/store/ihlynzysppqgcky6gjvzwk7d3b1bziw1-python3.13-zope-security-8.3-dist \
  /nix/store/rq3yh4zxxa1j4zbbi50zlvg8hz54mk8d-python3.13-zope-proxy-7.3 \
  /nix/store/glyy8ffay2x6ka2674gkizfzgv2dl2fa-vulnix-1.12.5-dist \
  /nix/store/36kaspcyxfqvrchxhsg7xz25irdnxvcx-python3.13-zope-size-6.0-dist \
  /nix/store/06kvj39hs80v1zp2cfj4pz76ynan0j3r-python3.13-zope-index-8.0-dist \
  /nix/store/vrr7b0gl8k2i189v3vifcwb3gphqbbmr-python3.14-zope-proxy-7.3-dist \
  /nix/store/rskaz835cdvacc51rzngb2radjz460xw-python3.13-persistent-6.8-dist \
  /nix/store/d0phfgi9y1c6z25vadvhvpi32pasf0n6-python3.14-zope-size-6.0-dist \
  /nix/store/g1n2b88p6w8dr6jhnw9jflq0rrm5acjj-python3.13-zope-location-6.0 \
  /nix/store/m1qh5jzhry1d7w4fc31kwry12lgr8zl8-python3.14-zope-location-6.0 \
  /nix/store/q1i16xxfpx1kmihvzaixfjds2zd68pmq-python3.14-zope-deferredimport-6.0 \
  /nix/store/qf28zd4nq5wn0msxc76885c9xar4zy16-python3.14-zope-index-8.0 \
  /nix/store/7g2js3zsmas2yw8yil728nck5pc3si4r-python3.14-persistent-6.8 \
  /nix/store/lhfb06j6cy476025pyynj3dx8ilcwym0-python3.14-zope-proxy-7.3 \
  /nix/store/p50x3bh02v0zjp6nv6zk4jdyvzhp47qx-python3.13-zodb-6.3 \
  /nix/store/dvsz2qjnad84xaincgar328dipd4748y-vulnix-1.12.5-man
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- sbomnix
- python314Packages.dedupe
- python313Packages.dedupe

  :white_check_mark: 21 packages built:

- python313Packages.persistent
- python313Packages.btrees
- python313Packages.zope-copy
- python313Packages.zope-deferredimport
- python313Packages.zope-index
- python313Packages.zope-location
- python313Packages.zope-proxy
- python313Packages.zope-security
- python313Packages.zope-size
- python313Packages.zodb
- python314Packages.btrees
- python314Packages.persistent
- python314Packages.zodb
- python314Packages.zope-copy
- python314Packages.zope-deferredimport
- python314Packages.zope-index
- python314Packages.zope-location
- python314Packages.zope-proxy
- python314Packages.zope-security
- python314Packages.zope-size
- vulnix

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- sbomnix
- python313Packages.dedupe
- python314Packages.dedupe

  :white_check_mark: 21 packages built:

- python313Packages.btrees
- python313Packages.persistent
- python313Packages.zodb
- python313Packages.zope-deferredimport
- python313Packages.zope-index
- python313Packages.zope-location
- python313Packages.zope-proxy
- python313Packages.zope-copy
- python313Packages.zope-security
- python313Packages.zope-size
- python314Packages.btrees
- python314Packages.persistent
- python314Packages.zodb
- python314Packages.zope-copy
- python314Packages.zope-deferredimport
- python314Packages.zope-index
- python314Packages.zope-location
- python314Packages.zope-proxy
- python314Packages.zope-security
- python314Packages.zope-size
- vulnix

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.dedupe
- python314Packages.dedupe
- sbomnix

  :white_check_mark: 21 packages built:

- python313Packages.btrees
- python313Packages.persistent
- python313Packages.zodb
- python313Packages.zope-copy
- python313Packages.zope-deferredimport
- python313Packages.zope-index
- python313Packages.zope-location
- python313Packages.zope-proxy
- python313Packages.zope-security
- python313Packages.zope-size
- python314Packages.btrees
- python314Packages.persistent
- python314Packages.zodb
- python314Packages.zope-copy
- python314Packages.zope-deferredimport
- python314Packages.zope-index
- python314Packages.zope-location
- python314Packages.zope-proxy
- python314Packages.zope-security
- python314Packages.zope-size
- vulnix
