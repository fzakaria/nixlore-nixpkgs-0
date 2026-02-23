From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: 1.1.1 -> 1.1.2
Date: Mon, 23 Feb 2026 10:12:29 +0000
Message-ID: <492427.c3943825251@nixpkgs.nixlore.dev>
In-Reply-To: <492427@nixpkgs.nixlore.dev>
References: <492427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492427#issuecomment-3943825251
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492427`
Commit: [`83f6c9390f3c893aafb932a147766baec955d52c`](https://github.com/NixOS/nixpkgs/commit/83f6c9390f3c893aafb932a147766baec955d52c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83f6c9390f3c893aafb932a147766baec955d52c..pull/492427/head))
Merge: [`5b719eb3e538ac15bc598f3d00f5dd75120a55ce`](https://github.com/NixOS/nixpkgs/commit/5b719eb3e538ac15bc598f3d00f5dd75120a55ce)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/22299496201

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492427-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/irn5vrn3b6i2xg09zvsjr753biqah2k2-python3.13-bsuite-0.3.5 \
  /nix/store/a24l492kw35wz00addxjl7ij3aznyahx-python3.13-bsuite-0.3.5-dist \
  /nix/store/hb1bdszz38m17sxdim4znf1w2bxvidii-python3.13-folium-0.20.0 \
  /nix/store/4s2wpwxkbjnhmd8r0ydlymwsap0vahhk-python3.13-folium-0.20.0-dist \
  /nix/store/1s3dshshiffvqx9vy3ldpyx272mhlyrw-python3.13-geoarrow-pyarrow-0.2.0 \
  /nix/store/k13s18xd2k2kgpkqwwisyhy9jgk09lhg-python3.13-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/03a7xl22yq88igynnp2zd2bpwf81y87j-python3.13-geodatasets-2026.1.0 \
  /nix/store/qags189fihs3y4dl1fn1nrdlznhl61g3-python3.13-geodatasets-2026.1.0-dist \
  /nix/store/hhjgimhwcy5mkwa9w2n5f0b6an1y032p-python3.13-geopandas-1.1.2 \
  /nix/store/14z93airpasfrhl21x685nmcgpazd48z-python3.13-geopandas-1.1.2-dist \
  /nix/store/sz81v3bgsj79rycq82bwfipr6zl1xc0g-python3.13-geoparquet-0.7.5 \
  /nix/store/mjfqqiy44c0yix8s36l3r1apalsy2a8k-python3.13-geoparquet-0.7.5-dist \
  /nix/store/67gkxzi9ggjrpsazz840nizxwksdqwcd-python3.13-inequality-1.1.2 \
  /nix/store/j0lbjh73hdylm6cvs9vkmcdvjpg2wm67-python3.13-inequality-1.1.2-dist \
  /nix/store/gjrknnqpsdj22sc2ffv7fh6r6m9aqxkv-python3.13-libpysal-4.14.1 \
  /nix/store/swl5p9byf5hpvq9y81qqycb19fkydmk4-python3.13-libpysal-4.14.1-dist \
  /nix/store/45n2vaclmlcdkyrhxyb7v1q9kvj30wqk-python3.13-lida-0.0.14 \
  /nix/store/a83sxj1gpcwz4lvmmp1p9nh875vf5lrq-python3.13-lida-0.0.14-dist \
  /nix/store/0d3djmlxy64d497c4wdaywkn398ac6yg-python3.13-mapclassify-2.10.0 \
  /nix/store/65vnbj6fkrd6rjrgsb913gza9imzw5bk-python3.13-mapclassify-2.10.0-dist \
  /nix/store/crkvafraa0ygd3cwg5ny5px86nb2dya7-python3.13-momepy-0.10.0 \
  /nix/store/lbh968znp1jv7hlhql8dq38iirsf32k1-python3.13-momepy-0.10.0-dist \
  /nix/store/xxvbyy109j8cn5bj68i645k7d72i9z1y-python3.13-msticpy-2.17.2 \
  /nix/store/aj927ymx8xkdln6dm0a49fnfy7if5cjz-python3.13-msticpy-2.17.2-dist \
  /nix/store/bv63j25yc7c9l1gq4xvvbwr5185k04d4-python3.13-osmnx-2.1.0 \
  /nix/store/4sh32807zyrcgkwmc25v3k3176j160fn-python3.13-osmnx-2.1.0-dist \
  /nix/store/qwjjdqd801y856mdz1zc77a9s7lcc2ij-python3.13-pandera-0.27.1 \
  /nix/store/j6lamvw840jvw88dqkkpjkljz1kffdz0-python3.13-pandera-0.27.1-dist \
  /nix/store/nk9yza8h2hd4lwph70rkbzzb3s42fpsk-python3.13-plotnine-0.15.3 \
  /nix/store/dcfaqpw5shn2s23rpcjmf5ahfrbx1lsw-python3.13-plotnine-0.15.3-dist \
  /nix/store/5q4gs2xwp8c7pvpszqqc54rrx9cvs8zx-python3.13-shimmy-2.0.0 \
  /nix/store/50qnhwz672qh628im9hqlsg7nq6fgl4s-python3.13-shimmy-2.0.0-dist \
  /nix/store/0yzrnwicx515nvzxyclr1aqwwxa8xw8n-python3.13-streamlit-folium-0.26.1 \
  /nix/store/zjz004zfgdvmpawzi5c9xgc6yyn412vp-python3.13-streamlit-folium-0.26.1-dist \
  /nix/store/6g6nplkax44afwha03rjxmbvx8blgyix-python3.13-vmas-1.5.2 \
  /nix/store/1w2crariz9cahv05s1lrwpr3fbyamqbb-python3.13-vmas-1.5.2-dist \
  /nix/store/f77syhp7ab99kwncs47bpb215c916dq1-python3.13-wktutils-2.0.0 \
  /nix/store/4qx9xjimyz48haa58j6zcgz9bmk2r9wb-python3.13-wktutils-2.0.0-dist \
  /nix/store/kysjp3h0dv2n6v84x91p45swf2s5dxvw-python3.14-bsuite-0.3.5 \
  /nix/store/hm27bh3zl8d0aydqqh78vkqfm34908w0-python3.14-bsuite-0.3.5-dist \
  /nix/store/zkbdpljr0caxw7x0giv4wkghvivj1h1r-python3.14-folium-0.20.0 \
  /nix/store/10g9rw4ic23wksabi5nhsmb22kz076ln-python3.14-folium-0.20.0-dist \
  /nix/store/18fybl55dh24rkb9a4wdjkwzlf8bj1z1-python3.14-geoarrow-pyarrow-0.2.0 \
  /nix/store/i0ig424d88g8198y6gbdcmdybqhsx2f7-python3.14-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/7rjxw4yrs86ngbgmca3ckq98irlwv4wl-python3.14-geodatasets-2026.1.0 \
  /nix/store/lscr5afzsbxvwiq0ichiyyw4761xxfyf-python3.14-geodatasets-2026.1.0-dist \
  /nix/store/rxnxhdsgs812dpb3q6gpq990mwpdgn59-python3.14-geopandas-1.1.2 \
  /nix/store/gy27ya7l2y4203pjmm0qfin1pa87yrcz-python3.14-geopandas-1.1.2-dist \
  /nix/store/g3i028kvchffkyaxd7bsy39r2w7mnvcn-python3.14-geoparquet-0.7.5 \
  /nix/store/gm095s5cy0ipd80wx4rf6wg6nrgd7ja7-python3.14-geoparquet-0.7.5-dist \
  /nix/store/48fimq7kzjy5jhji39183maw498fzljy-python3.14-inequality-1.1.2 \
  /nix/store/9kzc905pa132ygq6mppjylrvdp9rmkp4-python3.14-inequality-1.1.2-dist \
  /nix/store/f6k9war5brw2f9ay4l80lc2cwzqz8nsi-python3.14-libpysal-4.14.1 \
  /nix/store/mz8n1i8ya9hy203rpys9dykg2mzd2sya-python3.14-libpysal-4.14.1-dist \
  /nix/store/g8r1xg0066sbj02lsicpr1fln1rhqsx6-python3.14-lida-0.0.14 \
  /nix/store/09l01ah8ljbzh1wv5ck5dmwi24qqj386-python3.14-lida-0.0.14-dist \
  /nix/store/hg92x5jw3l68c9pn4pk52ybai3sf5b32-python3.14-mapclassify-2.10.0 \
  /nix/store/d3zyncrxff5pp5d1hbm6cl9jrbjf35l9-python3.14-mapclassify-2.10.0-dist \
  /nix/store/dlwccpdlsn28k10li3bhv9vmswfg3g07-python3.14-momepy-0.10.0 \
  /nix/store/cbafxp4p46zk69xhh4j3anpvxiw28qji-python3.14-momepy-0.10.0-dist \
  /nix/store/caifrlic6pxw805gcrz2sc2ql1bpivix-python3.14-msticpy-2.17.2 \
  /nix/store/84xqrxcgazh13c28miv4h8s5p8c1x8x0-python3.14-msticpy-2.17.2-dist \
  /nix/store/4dkrvw0xccn4ia60qb26n8drharc0p4f-python3.14-osmnx-2.1.0 \
  /nix/store/macqrcl2xs2gy0k9x4b7ivpmgbyd7jrk-python3.14-osmnx-2.1.0-dist \
  /nix/store/f2c6nmqjj6qqxyc8bbwy3zpc748w9rs5-python3.14-pandera-0.27.1 \
  /nix/store/qdw3dcc7pvg8wwglv8rg3s4v3120f13i-python3.14-pandera-0.27.1-dist \
  /nix/store/1y1lv4wssxz5zfcxzlb8d9jqa77fahsj-python3.14-plotnine-0.15.3 \
  /nix/store/x6jn35lvl4s4lr6sanr376zjyxak6fzh-python3.14-plotnine-0.15.3-dist \
  /nix/store/4c700fdd47xmp3d5gmr0vpkhc4g2pfnc-python3.14-streamlit-folium-0.26.1 \
  /nix/store/zfi07z6hyjzrgqbbmkigwyqb8np30kpw-python3.14-streamlit-folium-0.26.1-dist \
  /nix/store/0mfr5g0nhml3fbr6f4h0jhdhdkg64s8a-python3.14-wktutils-2.0.0 \
  /nix/store/zg2263bs6alvh1831kw9pazqm7cvqabs-python3.14-wktutils-2.0.0-dist \
  /nix/store/jxswi1y603g7hdgd8cisg4b9rq48xjjf-supercell-wx-0.5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492427-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/gabpbi0gnx49cv7kcz2mfzia88ili9nc-python3.13-bsuite-0.3.5 \
  /nix/store/b2cxvkniyxq7sp7ls33c44qqr96x09vn-python3.13-bsuite-0.3.5-dist \
  /nix/store/iv88f051a0czygcmvq85arkly5p8bazi-python3.13-folium-0.20.0 \
  /nix/store/aa8g3xy9qv7n6ir97w4as8b752vrkxpw-python3.13-folium-0.20.0-dist \
  /nix/store/sh5q9d3bkrbkybj3z4l7a1y1qkqivi7i-python3.13-geoarrow-pyarrow-0.2.0 \
  /nix/store/7irlh7aclmdwisac82d7zza08havxpb4-python3.13-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/xpvwrs5k5zli8dl2kdhcyfl8l7mn0ns1-python3.13-geodatasets-2026.1.0 \
  /nix/store/bgvz6pny3rbp5d7mjr0kg4disska2a5j-python3.13-geodatasets-2026.1.0-dist \
  /nix/store/16ivxkm09wy9zrqf651bhkyix7ml456v-python3.13-geopandas-1.1.2 \
  /nix/store/fl0brprpalyxninmq6r3izpmfrlsdsaf-python3.13-geopandas-1.1.2-dist \
  /nix/store/ka25x1abvgrvcklximxra4y9mdbi0cvh-python3.13-geoparquet-0.7.5 \
  /nix/store/5a1qap71idazqcadsmamc1lybz06bp7k-python3.13-geoparquet-0.7.5-dist \
  /nix/store/qzp9sgv0rnhc6nhp1pfjp0615biinjn8-python3.13-inequality-1.1.2 \
  /nix/store/zirmah7q2x8s80va9hlvn2fk9kzqy68w-python3.13-inequality-1.1.2-dist \
  /nix/store/hib9gz4a96mdhjsfbcz4vx0kk0vcn6ip-python3.13-libpysal-4.14.1 \
  /nix/store/71nsrgc5ajk8awd8nnmxn3kxcxndxknf-python3.13-libpysal-4.14.1-dist \
  /nix/store/kzg1j4ci266vqqq97j155i7ngww6b16j-python3.13-lida-0.0.14 \
  /nix/store/fmjmiwjw35y7pzilj4qa6r1s1cszlldj-python3.13-lida-0.0.14-dist \
  /nix/store/3a354f3wznxai28nh4lxnkzf9r7g7fg2-python3.13-mapclassify-2.10.0 \
  /nix/store/1zy60vzr96yahy6s6lsd1a27iclk1kdg-python3.13-mapclassify-2.10.0-dist \
  /nix/store/wi09lsgw4h8jx27a11vys1a2mjsqczpj-python3.13-momepy-0.10.0 \
  /nix/store/9qnsqpvhywpzwry4kkxif2f1h27i55kr-python3.13-momepy-0.10.0-dist \
  /nix/store/0iqqigj682vwy4mibbnfzb5ll7ljpc5b-python3.13-msticpy-2.17.2 \
  /nix/store/79ir60xyi6zvrf8i6iwz7sq6lsv412mm-python3.13-msticpy-2.17.2-dist \
  /nix/store/mi9vc11q075bgh5p7zj6k8jgqxsjxirm-python3.13-osmnx-2.1.0 \
  /nix/store/mibxmly6hawr9sfgnvwfqmh88dz3sb40-python3.13-osmnx-2.1.0-dist \
  /nix/store/b9vnx2nb49ad56j6vmi40jix3lyr781d-python3.13-pandera-0.27.1 \
  /nix/store/fyaya6alp84dyjadjf45na18wr4ymgzl-python3.13-pandera-0.27.1-dist \
  /nix/store/4b3nh85czyx2lppl1kz3afr6wi8w3g3q-python3.13-plotnine-0.15.3 \
  /nix/store/zqzm3pbpm4q8d7w7bwbk99qz2d2li82m-python3.13-plotnine-0.15.3-dist \
  /nix/store/v28gfq283rwqr7j7pmknrk1lqh5f9lbf-python3.13-shimmy-2.0.0 \
  /nix/store/i21agx7p81y768ndcw53ky5kj2cs04cn-python3.13-shimmy-2.0.0-dist \
  /nix/store/7yy7px6m8s60545169r1xcqdq8qgac64-python3.13-streamlit-folium-0.26.1 \
  /nix/store/3shi90kkn3jc9l29zqq3d1nilqz2g7cj-python3.13-streamlit-folium-0.26.1-dist \
  /nix/store/wb8ygr00ivrinigfj8kkv74xbr660r9l-python3.13-vmas-1.5.2 \
  /nix/store/328yaf1k3y47bmdswqgw1cncc14r0nkc-python3.13-vmas-1.5.2-dist \
  /nix/store/9f8rzgnfgf1xmyszrq0w5knqz0q53a9f-python3.13-wktutils-2.0.0 \
  /nix/store/9wkpn46lq5icf55abl7cmsg8a2lgqyyn-python3.13-wktutils-2.0.0-dist \
  /nix/store/ywhhgrmfjb4b4hnph40ywz4lqdc0dhyp-python3.14-bsuite-0.3.5 \
  /nix/store/nxxswzxz67hpfwcyczfv7ldds5r3528l-python3.14-bsuite-0.3.5-dist \
  /nix/store/2468b4lwqvkwxj0j9qx3qia5fya8a6j5-python3.14-folium-0.20.0 \
  /nix/store/qrfckrnr6vxndm27gnyxd3f0l8riyqlq-python3.14-folium-0.20.0-dist \
  /nix/store/v5maxcnpi8ka60gja4hc9hsd19094vf7-python3.14-geoarrow-pyarrow-0.2.0 \
  /nix/store/7bffkp7sdrz754c8fg86ny22mqglxbkn-python3.14-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/iglfz8n8z0dh6jl1cglv0rd4331k25a2-python3.14-geodatasets-2026.1.0 \
  /nix/store/fxd0z44brn5d4k7hlvqb3634vx57ksaz-python3.14-geodatasets-2026.1.0-dist \
  /nix/store/gfjmsp2f3gh1ybic4k6jv4awqnynbdsg-python3.14-geopandas-1.1.2 \
  /nix/store/v5w7ipnpk257xx4zhkn0k2ykf93d1d2b-python3.14-geopandas-1.1.2-dist \
  /nix/store/y397v4dav81b1rhqagnr1pdkg8qfc1gx-python3.14-geoparquet-0.7.5 \
  /nix/store/94dfkd1r323990jrsdmxx7wl5ln03p0r-python3.14-geoparquet-0.7.5-dist \
  /nix/store/3bah3cgpv1w30xazzqcbfv6wxvd6y4n0-python3.14-inequality-1.1.2 \
  /nix/store/hyv18ayjqybhdkyqw3a6m3zmp6spqi75-python3.14-inequality-1.1.2-dist \
  /nix/store/kbyszli6k4rjyj4n0i65iqaf86i3li4l-python3.14-libpysal-4.14.1 \
  /nix/store/gqsvhcvg01l4nmhsk5nxy5sgncchpaf8-python3.14-libpysal-4.14.1-dist \
  /nix/store/zkr3r64s8x0bwz1pn2vzy6hxd7w6vzdx-python3.14-lida-0.0.14 \
  /nix/store/02hxhpl87wy55gs312x9dm6ik7c61k75-python3.14-lida-0.0.14-dist \
  /nix/store/cry3vdv8b7qmc3z78sci0lrs4gc8bzpg-python3.14-mapclassify-2.10.0 \
  /nix/store/8lvfsig5gb5yhwq4cd5ljipn4ql9jq5m-python3.14-mapclassify-2.10.0-dist \
  /nix/store/ia7a57ylzcaipk0d75y94660mhpj2h9y-python3.14-momepy-0.10.0 \
  /nix/store/blb1ws1r8kdg8jn62a2x66gd5nq2kprs-python3.14-momepy-0.10.0-dist \
  /nix/store/y7j3l64dd7yjkyxz3w392z6xp7rnb2xv-python3.14-msticpy-2.17.2 \
  /nix/store/z6cwy70whf3svlwk5y3r0fim1n3dkvq1-python3.14-msticpy-2.17.2-dist \
  /nix/store/qzqfsrq5478adyly7rqw66iwlvf4y94z-python3.14-osmnx-2.1.0 \
  /nix/store/3bzlj4d6wjizy5l84226qm9jldplzjfm-python3.14-osmnx-2.1.0-dist \
  /nix/store/ccwikmh5csfrvxvyi2v75hrx0rn5d3gp-python3.14-pandera-0.27.1 \
  /nix/store/xyxkiv9gbwq85jvh36ma99fy2xn573bf-python3.14-pandera-0.27.1-dist \
  /nix/store/7mx7haik0jzlq7w5mn9h3br78bvzmwy6-python3.14-plotnine-0.15.3 \
  /nix/store/jw96fy55hrsvjxx67c6lifj319bsry5x-python3.14-plotnine-0.15.3-dist \
  /nix/store/65vwfndrksfyj2blasm6sc8wxwhhgliz-python3.14-streamlit-folium-0.26.1 \
  /nix/store/5q8vvq69im16lzfqc6fj8c81dy0kl4z1-python3.14-streamlit-folium-0.26.1-dist \
  /nix/store/6f1v8vj65pq7a1r9dnkdqsxswvm9f7qw-python3.14-wktutils-2.0.0 \
  /nix/store/1brn4104fl9jnw9bkf4j02y01dw0shpp-python3.14-wktutils-2.0.0-dist \
  /nix/store/jgl3inadnvm92976x91ha4n93jhm4s6x-supercell-wx-0.5.3
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist

  :white_check_mark: 73 packages built:

- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- supercell-wx

---

Error logs: `x86_64-linux`

python313Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fffa85e78f0&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fffa85e78f0&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 26.64s =</pre>

python314Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fffa45e51f0&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fffa45e51f0&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 26.38s =</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist

  :white_check_mark: 73 packages built:

- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- supercell-wx

---

Error logs: `aarch64-linux`

python313Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719855, 0.0, -1698141.1757159564,\n       0.0, -566047.0585719855, 2264188.234287942)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719855, 0.0, -1698141.1757159564,\n       0.0, -566047.0585719855, 2264188.234287942)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffffc8e9e510&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffffc8e9e510&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 12.02s =</pre>

python314Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719855, 0.0, -1698141.1757159564,\n       0.0, -566047.0585719855, 2264188.234287942)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719855, 0.0, -1698141.1757159564,\n       0.0, -566047.0585719855, 2264188.234287942)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffffc4cdf830&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffffc4cdf830&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 11.70s =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 76 packages failed to build:

- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
