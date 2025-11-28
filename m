From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyogrio: 0.11.1 -> 0.12.1
Date: Fri, 28 Nov 2025 09:50:06 +0000
Message-ID: <465840.c3588603295@nixpkgs.nixlore.dev>
In-Reply-To: <465840@nixpkgs.nixlore.dev>
References: <465840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465840#issuecomment-3588603295
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465840`
Commit: [`4e70ca00920c4d594c3fd48d98153407ba1edf24`](https://github.com/NixOS/nixpkgs/commit/4e70ca00920c4d594c3fd48d98153407ba1edf24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e70ca00920c4d594c3fd48d98153407ba1edf24..pull/465840/head))
Merge: [`f40f736be2d4d6f621db7a9ebe3f6a1f6494fbd6`](https://github.com/NixOS/nixpkgs/commit/f40f736be2d4d6f621db7a9ebe3f6a1f6494fbd6)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19758289598

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465840-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/asa92wwy4dvdf5yyiq5hsw300ywx9l63-python3.12-bsuite-0.3.5 \
  /nix/store/6kibb1sdnl1w6flpb58y2qwi5b1hwvhs-python3.12-bsuite-0.3.5-dist \
  /nix/store/bc1xppbzxaqd11ixj7lkqjna2xa38vcy-python3.12-folium-0.20.0 \
  /nix/store/m8qxsx1wy12grv37i50az149qfdy1qvn-python3.12-folium-0.20.0-dist \
  /nix/store/kwyjy8fncnhpjam1qg8i1qwig2wdb0iw-python3.12-geoarrow-pyarrow-0.2.0 \
  /nix/store/j8b8fxsjbf9fkqaf5h7wfg6y1ahgdacw-python3.12-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/pwc6xz403bj23880i2k7s8048ay5z8gx-python3.12-geodatasets-2024.8.0 \
  /nix/store/si5xxd1jk7hjx5i4qc6g5kdww3jyy2kd-python3.12-geodatasets-2024.8.0-dist \
  /nix/store/sycszqgp8w14jn82j0sdqap4dmnbgd09-python3.12-geopandas-1.1.1 \
  /nix/store/cqsn6xk3alcvmllm1ai71a58w5fspwi2-python3.12-geopandas-1.1.1-dist \
  /nix/store/yazdqmc36rgdddrp0lryc96g4hq7yl7v-python3.12-geoparquet-0.7.5 \
  /nix/store/9njb8xh0n9iip4sl4vmns1mqil973476-python3.12-geoparquet-0.7.5-dist \
  /nix/store/q9c04kmvnfgqha3q0j6c1328ndcljkjb-python3.12-inequality-1.1.2 \
  /nix/store/1dm1q5v76aidpjk9656k77dpxswkdfbw-python3.12-inequality-1.1.2-dist \
  /nix/store/a6iw2m3anzihianqk4g6indbrzn6iwla-python3.12-libpysal-4.13.0 \
  /nix/store/8m32rk4b1d3zfkl3wfx75ji6sgczsw5m-python3.12-libpysal-4.13.0-dist \
  /nix/store/2kxbjv9z5mk48c03lyp1nwd4lgig8qpq-python3.12-lida-0.0.14 \
  /nix/store/v1gm4rl5zvv9gn30hms7xbbcyi45lfnr-python3.12-lida-0.0.14-dist \
  /nix/store/kkmazf17xi1qw00ccainnn47bw9bbvfp-python3.12-mapclassify-2.10.0 \
  /nix/store/hm1q6sgwnla81bdn3gnzy4bn9hx5axnn-python3.12-mapclassify-2.10.0-dist \
  /nix/store/dpj5hjmj2snnfajdb2ryx2jv1x4xyfjf-python3.12-momepy-0.10.0 \
  /nix/store/cbm6q77ccishdlfljhzpqbylpgc6l7ij-python3.12-momepy-0.10.0-dist \
  /nix/store/1crsd85jl0p9r7s12ixrgcmqpxaq2kcs-python3.12-msticpy-2.17.2 \
  /nix/store/w89ald7mcy9s601q68n6fqgzwn3r0lpj-python3.12-msticpy-2.17.2-dist \
  /nix/store/k0lb7n1rmjq9gi4pjzxpifh9wv97hqml-python3.12-odc-geo-0.4.10 \
  /nix/store/9ai15pnplbw0qlqzd69qq3jblclzhx7x-python3.12-odc-geo-0.4.10-dist \
  /nix/store/b4a45ldch8jrp89f6aqzjbblxhj2hh69-python3.12-odc-loader-0.5.1 \
  /nix/store/86phpmajqmpiaxrn0l2xq1dv4yd9i78y-python3.12-odc-loader-0.5.1-dist \
  /nix/store/67z7ynwh54gb5ylcwha858szznbg8id3-python3.12-odc-stac-0.4.0 \
  /nix/store/f0vf2dj45z1j6hfpd9v8v33js0yrikj7-python3.12-odc-stac-0.4.0-dist \
  /nix/store/y4058b08ax7jcb0yi3a7s7vm8vlmd6hb-python3.12-osmnx-2.0.6 \
  /nix/store/yv6sf45xri1xrfl49y4fs11506wg9sic-python3.12-osmnx-2.0.6-dist \
  /nix/store/6y4b78gshq2cc6jmzywzy3nxc99ah3aj-python3.12-pandera-0.27.0 \
  /nix/store/qhjgid11dmcqnnd5vn08afwz0clg38b9-python3.12-pandera-0.27.0-dist \
  /nix/store/g2qy06jhh42dakg3avkp8nk79f1ss5vk-python3.12-plotnine-0.15.1 \
  /nix/store/dpp6w42sjwnxlq7lrd5yswwssf32pb3w-python3.12-plotnine-0.15.1-dist \
  /nix/store/dx4wa2d4jcciv625rcxl6mazlr6fkfh5-python3.12-pyogrio-0.12.0 \
  /nix/store/41gzaa1illiklpb4dggdwb4vjzbfx2b0-python3.12-pyogrio-0.12.0-dist \
  /nix/store/zk19g9xzlf5vk8xjv5s70znsjbnrynrv-python3.12-shimmy-2.0.0 \
  /nix/store/fddzcrmhk6q8c3yfh3j76qgbfgxwlhll-python3.12-shimmy-2.0.0-dist \
  /nix/store/1grna24glncc65ysp9dhpk3pflj44ga9-python3.12-vmas-1.5.2 \
  /nix/store/1rcwqh3a6hwvpf74vvd1q7i6wi4pbdgv-python3.12-vmas-1.5.2-dist \
  /nix/store/s1rmp5gr97sij5i9wzbyq185sczf8zc7-python3.12-wktutils-2.0.0 \
  /nix/store/700w3fsiq372z2kdppzm34znmb9gd451-python3.12-wktutils-2.0.0-dist \
  /nix/store/cndsi9dkvih1cs0xwz03s3zckx4wbgdy-python3.13-bsuite-0.3.5 \
  /nix/store/c5b1pllmx7qniam7pi86xjlkxk7ljs2z-python3.13-bsuite-0.3.5-dist \
  /nix/store/hrp3v5xldlwmc9hh714hlxxgp7kiw928-python3.13-folium-0.20.0 \
  /nix/store/64hmlg3nrcmljscvfdkl6yb4xi1krdpf-python3.13-folium-0.20.0-dist \
  /nix/store/ssnrp20p08ini6c974q61w2h4rwacl34-python3.13-geoarrow-pyarrow-0.2.0 \
  /nix/store/3907xkk058bc8pgj7749p8lvg9rqal3i-python3.13-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/rwa6l8kl0vdqd23xwfxsjhwi6k1c9j6p-python3.13-geodatasets-2024.8.0 \
  /nix/store/xxvgq3vxmjs0byr3cb807026dhylbb2j-python3.13-geodatasets-2024.8.0-dist \
  /nix/store/vn5wf6g1wdx1nkx30raakwa28a8w9vc1-python3.13-geopandas-1.1.1 \
  /nix/store/af92b0g6ywqcxbzzr6x6vahbz4wjxj9b-python3.13-geopandas-1.1.1-dist \
  /nix/store/wazlmraswif2lphr71gn55d29ayhs42p-python3.13-geoparquet-0.7.5 \
  /nix/store/llllafw0673hlijvcd6qj8wwfzbcd97l-python3.13-geoparquet-0.7.5-dist \
  /nix/store/8wnsn2wvw5zhwsnimyrjh16saygid704-python3.13-inequality-1.1.2 \
  /nix/store/cb21yhw3xf8hbkgv8n9y5w449f7zbs55-python3.13-inequality-1.1.2-dist \
  /nix/store/jz0cbc7w79q28rjdm0g0nxf9is9skip3-python3.13-libpysal-4.13.0 \
  /nix/store/i4b9jmg7v4h0azi5mikh5481sqrpv0sr-python3.13-libpysal-4.13.0-dist \
  /nix/store/lj61bqcc7ikldpiy1brvaz4rmk9v7jzp-python3.13-lida-0.0.14 \
  /nix/store/hrx6dsrkrdksw6wk063gl6m6wb1j88s2-python3.13-lida-0.0.14-dist \
  /nix/store/cx2h745r01a8ns8byian17v44n26jymx-python3.13-mapclassify-2.10.0 \
  /nix/store/imvw4cs8yf5r0cxwsb4f1aqkgx2zq1g2-python3.13-mapclassify-2.10.0-dist \
  /nix/store/q3rgp9yrpg3k7y9ip7mrsb7rzmay8yxp-python3.13-momepy-0.10.0 \
  /nix/store/668rcfh9xk938ig8pjvr81jpnms6r393-python3.13-momepy-0.10.0-dist \
  /nix/store/hsiz6ljqa156r96ml49265myp4sjdnsr-python3.13-msticpy-2.17.2 \
  /nix/store/fkslmrqxw4z1p3k2nn11b9v7v9vfjvwx-python3.13-msticpy-2.17.2-dist \
  /nix/store/cyxwxxgbjbp313bvaih05121lq0d3qv2-python3.13-odc-geo-0.4.10 \
  /nix/store/0j4qb8dv6ly1qv2f0qqp61fkkqc1g3lc-python3.13-odc-geo-0.4.10-dist \
  /nix/store/60v5wjc7xrs5k6frqiqzvlb5kk2q055s-python3.13-odc-loader-0.5.1 \
  /nix/store/drszjzyipm5pgj1s1f6wmy39znyjwv2f-python3.13-odc-loader-0.5.1-dist \
  /nix/store/q94c4g79yyfynhsjwwm5cnwl1rycsc15-python3.13-odc-stac-0.4.0 \
  /nix/store/vsky2642fn6bf6mw75pschzzqjc35jfq-python3.13-odc-stac-0.4.0-dist \
  /nix/store/axlirz4rnpp6l545ybha2a896b6h13sq-python3.13-osmnx-2.0.6 \
  /nix/store/4p48yf82acj6sqyl7sfxmacc73jq3ppi-python3.13-osmnx-2.0.6-dist \
  /nix/store/dzcqj9c0w5ki551rc4b4xdr9lw69b47s-python3.13-pandera-0.27.0 \
  /nix/store/sbc49dmxjdhw1n3bcy3ihr72jl1db1mz-python3.13-pandera-0.27.0-dist \
  /nix/store/m8ai6p00shmypmlv1xdlrrl9p8xbihy1-python3.13-plotnine-0.15.1 \
  /nix/store/prl3rcvdasf34z9ch1bi1b21avvc4m1p-python3.13-plotnine-0.15.1-dist \
  /nix/store/jqn1nknqpf749my2m2in1qac8spld7v2-python3.13-pyogrio-0.12.0 \
  /nix/store/444am9ma20h2i6r25xh6jbznvp2pwnyn-python3.13-pyogrio-0.12.0-dist \
  /nix/store/rzgzjhzaxwwhd5bgwb34m4bd9pl5gqws-python3.13-shimmy-2.0.0 \
  /nix/store/69dk7xnczi2k770r2gvgwkar15jvd4yn-python3.13-shimmy-2.0.0-dist \
  /nix/store/1sydsc3764ryl8yzgk560am6dg15d0jq-python3.13-vmas-1.5.2 \
  /nix/store/rfc5k2hkhmy6b698ppp6qcl6fjsvlpvy-python3.13-vmas-1.5.2-dist \
  /nix/store/x8s8f9c9jmfj1xgd57iyvbp89n51i7pb-python3.13-wktutils-2.0.0 \
  /nix/store/6sb4qa0cr6v9rs56jadihrrzd44ki2bm-python3.13-wktutils-2.0.0-dist \
  /nix/store/ag626796g5xd5k980jmj54lh3rs216k3-supercell-wx-0.5.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465840-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/v35z0wdc2dcq32hhk2ymzhb92c6cs67g-python3.12-bsuite-0.3.5 \
  /nix/store/lry4qys1im6xchny4xaqj8lank0if4qx-python3.12-bsuite-0.3.5-dist \
  /nix/store/6hf923lx7x7k1lyci9jslq0m656n3sx8-python3.12-folium-0.20.0 \
  /nix/store/gg3lw78934ql9h9sls6d6ra7cwlbcf5b-python3.12-folium-0.20.0-dist \
  /nix/store/gg7j0l9gkpbs32qikkz60q0392ajfg9i-python3.12-geoarrow-pyarrow-0.2.0 \
  /nix/store/5b2gm8la9wxaraqsjcl7f5ysx8ql33vb-python3.12-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/fjdiw691s6kmpqnaylx8skagci1vr1sr-python3.12-geodatasets-2024.8.0 \
  /nix/store/cpnyilbmwy8ccvszpzwa823w3f3vrxf2-python3.12-geodatasets-2024.8.0-dist \
  /nix/store/gsjlhrq0yffyfk81namg3i5m3piv3ikj-python3.12-geopandas-1.1.1 \
  /nix/store/n8qk1x099ahb8lxrpn16jzb825hnlx3q-python3.12-geopandas-1.1.1-dist \
  /nix/store/8clsl4y1sd9gww2bg92fi6qzhvnx2yg0-python3.12-geoparquet-0.7.5 \
  /nix/store/dpp81bvhbm4brfdhckkj4ynqd3klpcx6-python3.12-geoparquet-0.7.5-dist \
  /nix/store/3mfih6w3kg7pihzzs69m4fcagbj7mzfy-python3.12-inequality-1.1.2 \
  /nix/store/4gnblxdgjbglpymglxbhbbwcj74hm0h5-python3.12-inequality-1.1.2-dist \
  /nix/store/f9ja58gs21irmxik7z1hczn18b0jm3gv-python3.12-libpysal-4.13.0 \
  /nix/store/an32zz1g25dqfsy2w13nr4paa7hakwmj-python3.12-libpysal-4.13.0-dist \
  /nix/store/1k7zzbk1j6kvzsm2z68ykv2826rs6f5z-python3.12-lida-0.0.14 \
  /nix/store/pj09n3ks3nf6hpwfmzlwys5mw13pgr01-python3.12-lida-0.0.14-dist \
  /nix/store/15ci07mr2kiidn6297lc8fm17x85qszb-python3.12-mapclassify-2.10.0 \
  /nix/store/yxyqjjcv5406bj4w5sn8ksq6h70jxjk6-python3.12-mapclassify-2.10.0-dist \
  /nix/store/gcjyjdndny644rsvf7yi8ggal0mh8386-python3.12-momepy-0.10.0 \
  /nix/store/gj05v5m4vi8bcs38i6bpiljb0a5y4gmg-python3.12-momepy-0.10.0-dist \
  /nix/store/r23r211vm4k7irki7g9nk3zccq1mciqg-python3.12-msticpy-2.17.2 \
  /nix/store/9njrbd8cgq7v6nczxxg2nzz9rn3ak690-python3.12-msticpy-2.17.2-dist \
  /nix/store/yxd5ngk0vjjlnnspar6qdgq8hd4z9lsb-python3.12-odc-geo-0.4.10 \
  /nix/store/shdpskimi9p9hj0drxyi2ymsrc388ipq-python3.12-odc-geo-0.4.10-dist \
  /nix/store/jd649wwp0zh9l9i4l4ajnbmlr5k714lj-python3.12-odc-loader-0.5.1 \
  /nix/store/j6d6blidzwqf0cm5c3535ix4vqbhwrjv-python3.12-odc-loader-0.5.1-dist \
  /nix/store/nn5ssdcfw2x2jxx5p5gq7g3gbz56mz7r-python3.12-odc-stac-0.4.0 \
  /nix/store/mm1xgkk97s43cgr7wydv0vccq54h4znk-python3.12-odc-stac-0.4.0-dist \
  /nix/store/9mjp2r0di7awh0d9mp20s1hr25lyv2vy-python3.12-osmnx-2.0.6 \
  /nix/store/8dsal4bg7bcbryvvyq16hzl68wlqlpzn-python3.12-osmnx-2.0.6-dist \
  /nix/store/jgjxmc2b5zn648h5s0ld4r4v9jsicfnw-python3.12-pandera-0.27.0 \
  /nix/store/1dm9fb3an578jl0npabscrbdd2yh7nx5-python3.12-pandera-0.27.0-dist \
  /nix/store/hvqmjxh96c811wyfmxh9yaqx2w8gnbkk-python3.12-plotnine-0.15.1 \
  /nix/store/qjjmazs3swlkgm5l6p1kzw51k6ydpvyy-python3.12-plotnine-0.15.1-dist \
  /nix/store/hdjim5vlyf8wggsybfhqcyiz3igdkv4g-python3.12-pyogrio-0.12.0 \
  /nix/store/hz8239awszk0yi30qc9s7kz4x7xarb08-python3.12-pyogrio-0.12.0-dist \
  /nix/store/9mcxqmxc4ayilwzqjvjfzw4g97m4rcim-python3.12-shimmy-2.0.0 \
  /nix/store/nmmw22rzc5kgr164y55zfqkzcjajga7f-python3.12-shimmy-2.0.0-dist \
  /nix/store/pvwd59grb14g7ycvvj0j8m1d9c0zcjly-python3.12-vmas-1.5.2 \
  /nix/store/0lgsv3dnyrlw9gdfibv2cpjym9qx36zp-python3.12-vmas-1.5.2-dist \
  /nix/store/ajw5l2ivi4brrml3mx397sm08plrvkq6-python3.12-wktutils-2.0.0 \
  /nix/store/cxcnzx20xm4pga3x37ibgzyvs8bkljn9-python3.12-wktutils-2.0.0-dist \
  /nix/store/vc3r8nb9zypski4k2wya9y9x4m8q111m-python3.13-bsuite-0.3.5 \
  /nix/store/6g60qhz17z115km4li5z3pa7lyd7528h-python3.13-bsuite-0.3.5-dist \
  /nix/store/2ik1m0x9k90ybdp3yn3i5r9ymj8qrxfd-python3.13-folium-0.20.0 \
  /nix/store/3yglmcjrhfnjabysnc7md6km1wddfrwg-python3.13-folium-0.20.0-dist \
  /nix/store/rqxa0h223vkf9x8782h6qfdraz4l374g-python3.13-geoarrow-pyarrow-0.2.0 \
  /nix/store/rldl684rlyhkg55lbnlh6xvprb5qcmkb-python3.13-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/5gg2hq0q7chsgsqpdmddf506m9ghkvvx-python3.13-geodatasets-2024.8.0 \
  /nix/store/qwjx4nv1hvhfp35vahv5npnibh803i2l-python3.13-geodatasets-2024.8.0-dist \
  /nix/store/lbqfvagc6fx3qywwwxg6pjd9z2p45fp6-python3.13-geopandas-1.1.1 \
  /nix/store/nyw7yvc2wp67yvjd48ha8iir6lff48n4-python3.13-geopandas-1.1.1-dist \
  /nix/store/yk6fgfqac27q9lmv182vfvzzyca30m1p-python3.13-geoparquet-0.7.5 \
  /nix/store/nx7fhrcjg8z966ab5dy1k55byd5jf0s8-python3.13-geoparquet-0.7.5-dist \
  /nix/store/nnb9f6ak4h0cgz33bglbnvxzr064j0jv-python3.13-inequality-1.1.2 \
  /nix/store/6sl1ciylszjiyvch524p33x606jrbclx-python3.13-inequality-1.1.2-dist \
  /nix/store/da70w00cn39v39rc9njpf9kzdvsyjw2l-python3.13-libpysal-4.13.0 \
  /nix/store/1zdmykzrm1rb2fr5rivm4r3ryn3nl7vp-python3.13-libpysal-4.13.0-dist \
  /nix/store/7js3bnbim1zx2wm6c0l0cm9n89vgxaav-python3.13-lida-0.0.14 \
  /nix/store/zp5s7ri71hrysqch5krqmzgaqrpxlmxx-python3.13-lida-0.0.14-dist \
  /nix/store/aglvr99fsm4cnam5pn5sfgv6s488dq3w-python3.13-mapclassify-2.10.0 \
  /nix/store/ybl4vlm3qm7dkgdbj6bb7avmbcps7by0-python3.13-mapclassify-2.10.0-dist \
  /nix/store/0h1p3rj4722x7c8p38qynzcr56ywas61-python3.13-momepy-0.10.0 \
  /nix/store/iz9kw6harxrpfiwac9lyiaas9rvck24w-python3.13-momepy-0.10.0-dist \
  /nix/store/kn2jli20hnzd4fcdyvvi3ksyqrsg58d7-python3.13-msticpy-2.17.2 \
  /nix/store/gxs4qzk7jirbvjk1kmz7b94r464b9m8c-python3.13-msticpy-2.17.2-dist \
  /nix/store/p0vny7273gnn1qmqc08q97ylh8vvkrb6-python3.13-odc-geo-0.4.10 \
  /nix/store/2qm3pgv2brl4j3nh2f3sxjbx3jsdmp4x-python3.13-odc-geo-0.4.10-dist \
  /nix/store/3nqc2k266vs21blff93miav50p80qw1v-python3.13-odc-loader-0.5.1 \
  /nix/store/28q5m83a25yns3dd3jmhxs9pn9bs18in-python3.13-odc-loader-0.5.1-dist \
  /nix/store/9yabbfisyni1a4xk7mrmahq9v4738xmw-python3.13-odc-stac-0.4.0 \
  /nix/store/lxl89j399n16jpd2w1c6p6m7bk9qza92-python3.13-odc-stac-0.4.0-dist \
  /nix/store/icy1a0mvvcrm4ii03kdz9q8cnzj92bh3-python3.13-osmnx-2.0.6 \
  /nix/store/fgv0wbcyz1an0xxf7gaqrasmyx1p8zly-python3.13-osmnx-2.0.6-dist \
  /nix/store/m4zl05306b08jlrfav270r9dfx2m2m5f-python3.13-pandera-0.27.0 \
  /nix/store/2z4wzaz4b6711kdydfgvdc1fcysq41qz-python3.13-pandera-0.27.0-dist \
  /nix/store/sywdwhslx5najdcma10pljab34v4x3yd-python3.13-plotnine-0.15.1 \
  /nix/store/ccpwjzskydv0c17q9v1w929kn5f7mcg5-python3.13-plotnine-0.15.1-dist \
  /nix/store/7z7xyhmlmn3ahy11w1c81myhj26p5fv7-python3.13-pyogrio-0.12.0 \
  /nix/store/90g3vxnp4k1hi6s2m74s4lfnywjcz6dm-python3.13-pyogrio-0.12.0-dist \
  /nix/store/hykqrhkzhl0y1srybmlqhwr9lnhnj2mk-python3.13-shimmy-2.0.0 \
  /nix/store/yv3qbydlii42qrrp73y49n7p02zv5hjn-python3.13-shimmy-2.0.0-dist \
  /nix/store/dcg8s20d7vq1jmrlq0p06pxirzjf7swh-python3.13-vmas-1.5.2 \
  /nix/store/nq3l3lzzpgj7f0l0vplqys13a7240lrk-python3.13-vmas-1.5.2-dist \
  /nix/store/zghc61aqpskv770ymgqzvhxcyx82vq1s-python3.13-wktutils-2.0.0 \
  /nix/store/khgiqg83cjwp1zffn815wq0bpja1gy3v-python3.13-wktutils-2.0.0-dist \
  /nix/store/2w216vy72cry6kq06zd2pvkhpn3zv1z2-supercell-wx-0.5.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465840-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/cxgsz8wkhb99flvh9afcyzf8kq025a2f-python3.12-bsuite-0.3.5 \
  /nix/store/2vxg677ym9grwkbgbng4sw2bhb8y9zg3-python3.12-bsuite-0.3.5-dist \
  /nix/store/9hd2wsgk004b3iwb2qqpxlyg1f5wan7w-python3.12-folium-0.20.0 \
  /nix/store/y9wfhi1mfik3nkiwj9lschb3b5qr92np-python3.12-folium-0.20.0-dist \
  /nix/store/fmysqb4hhnl2h1cprx0d2rrm1yk0w6x8-python3.12-geoarrow-pyarrow-0.2.0 \
  /nix/store/hiami2bxp0c6cwfd1506fbmjgphj5bmk-python3.12-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/vgvczf430bs69dcwzvmh1aiyj8kdgz6g-python3.12-geodatasets-2024.8.0 \
  /nix/store/kcnvz387baa99hbvfqlagkrmdq5lxapw-python3.12-geodatasets-2024.8.0-dist \
  /nix/store/4jgx984kfc85awcx3g3lmgfv8s9302f7-python3.12-geopandas-1.1.1 \
  /nix/store/rdnzk9diz2xyhp0n5ry4jmb7fi5nfl6j-python3.12-geopandas-1.1.1-dist \
  /nix/store/k9p24vxrbjbs9pah7qiiy1ixl238kcia-python3.12-geoparquet-0.7.5 \
  /nix/store/d0msgxizwvj7qy9z2wvmq22x4r6077dy-python3.12-geoparquet-0.7.5-dist \
  /nix/store/vin9xr2jb3h1qlr8x28n6hrzyqk5w7kr-python3.12-libpysal-4.13.0 \
  /nix/store/5s4j1c0cm9yjp349iaibm6ya1wwhha3v-python3.12-libpysal-4.13.0-dist \
  /nix/store/l4zb143ca7lg7wb40vpa4illgzd5mpql-python3.12-msticpy-2.17.2 \
  /nix/store/v0na75klpy149sqrpx9sy4jznyw7zlh3-python3.12-msticpy-2.17.2-dist \
  /nix/store/7hdj4778cfvzvqdv129ynb5qa8h7is6a-python3.12-odc-geo-0.4.10 \
  /nix/store/04k49ajr3s35g99l1ig55xrhrb77v16h-python3.12-odc-geo-0.4.10-dist \
  /nix/store/ia4yfkgg6p7yl1fnm7agrx9899jykmb2-python3.12-odc-loader-0.5.1 \
  /nix/store/lfinbyv4j5cr9aaf46r4nlxr68q8p51b-python3.12-odc-loader-0.5.1-dist \
  /nix/store/qwx8gl6kzf6112ypdzvydv8wmkw1n0qs-python3.12-odc-stac-0.4.0 \
  /nix/store/cmv0gbpip54cr4l5mws3aq471sa32xz9-python3.12-odc-stac-0.4.0-dist \
  /nix/store/6z1n4sdxnk2fwh5a5m64k6grf8c61dyj-python3.12-osmnx-2.0.6 \
  /nix/store/g3nnl9blsqi9n6z66hcfh6jdv7vah7hs-python3.12-osmnx-2.0.6-dist \
  /nix/store/x8z0aym5dkb3c6hixz6mvi8qd05sfy39-python3.12-pandera-0.27.0 \
  /nix/store/ms9n217fk2hp4lb4bc8xy1qsm9grgdz6-python3.12-pandera-0.27.0-dist \
  /nix/store/zi4mi5krgid4jxb842f7b9nf0jdgkjf0-python3.12-plotnine-0.15.1 \
  /nix/store/5zba5s15znr6qhnglgsrwkpv3lcqdv5c-python3.12-plotnine-0.15.1-dist \
  /nix/store/sf9xlzzm5mbzrpcnbn3rmqiwfakc95l0-python3.12-pyogrio-0.12.0 \
  /nix/store/y1bq6qq6g22c2jv4ynq00745a295xzd6-python3.12-pyogrio-0.12.0-dist \
  /nix/store/n5brw2sq6bbsh951dzciwsnh5vg42743-python3.12-wktutils-2.0.0 \
  /nix/store/8iwa496p05psss52zq5qjzc46z4psxvk-python3.12-wktutils-2.0.0-dist \
  /nix/store/disr7ym6hqiw1cg0j9rvh7m4dxqfbfgi-python3.13-bsuite-0.3.5 \
  /nix/store/7q0ygc31v8lkl8hkxjn2s4046qy1s05v-python3.13-bsuite-0.3.5-dist \
  /nix/store/flv6db2bz74n6hzqn19cq9x13kxvjrq3-python3.13-folium-0.20.0 \
  /nix/store/vc1q1s4b2rd5sr9f99ba0h2x4s9d7ycg-python3.13-folium-0.20.0-dist \
  /nix/store/95lfs596w61hai0l0g2y3jgcbw6ahi7c-python3.13-geoarrow-pyarrow-0.2.0 \
  /nix/store/5aym1kzrjryhcp36n25cpfjdn2iy6z1f-python3.13-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/x5sgc4akfh42yi69lag4m7vgd828w85d-python3.13-geodatasets-2024.8.0 \
  /nix/store/lh29np1gymbmawgy5liz1cj4x2pxgb46-python3.13-geodatasets-2024.8.0-dist \
  /nix/store/5aibrmd8f0p4kifknwamyfl80blbzp8n-python3.13-geopandas-1.1.1 \
  /nix/store/6rhi41x3dq5k75bl5q2z210bmkajr0fv-python3.13-geopandas-1.1.1-dist \
  /nix/store/81c0kfqpqz0w5nxdh3b9vk787s82qy5d-python3.13-geoparquet-0.7.5 \
  /nix/store/5dfmdgmrv3dakd10264r23bjfq1mr0l9-python3.13-geoparquet-0.7.5-dist \
  /nix/store/4snckcrmb9zpszwlhxcybbs9aakcmd8d-python3.13-libpysal-4.13.0 \
  /nix/store/frw2sbk045cmqykg6lzs27wp7d3gf2bk-python3.13-libpysal-4.13.0-dist \
  /nix/store/lj8kscdw8rislpig7byq1q7jrag2habs-python3.13-msticpy-2.17.2 \
  /nix/store/8q61fdrvv10bia8zmrbny5bvdyz2ad34-python3.13-msticpy-2.17.2-dist \
  /nix/store/3hzbxgq37825m61lv95swcmfjqv7ddgs-python3.13-odc-geo-0.4.10 \
  /nix/store/8ybpxvbgxvgd41mw1hj47i4cv1idzdd7-python3.13-odc-geo-0.4.10-dist \
  /nix/store/r45sr9k2r7j8i4piskciz5x3kp45nr1l-python3.13-odc-loader-0.5.1 \
  /nix/store/pmhjy9g6dnsljbxsynxl379q259ava6b-python3.13-odc-loader-0.5.1-dist \
  /nix/store/5yz5grd2ldvk3nbwph30xxhcf862k75m-python3.13-odc-stac-0.4.0 \
  /nix/store/axr5xmnmjqbiqj3nafjpdxsajcy8l9dj-python3.13-odc-stac-0.4.0-dist \
  /nix/store/pkvwcai8ydvv5g2f32h9vryz4rdkjz7p-python3.13-osmnx-2.0.6 \
  /nix/store/dq33ll059q6nb9p92f98ipcxag0qd91b-python3.13-osmnx-2.0.6-dist \
  /nix/store/vx502f1h1lpmixmc0imf1i7p5arv90bj-python3.13-pandera-0.27.0 \
  /nix/store/6nblsa8wn3yd5v7r4ld6rmjxbyivliyn-python3.13-pandera-0.27.0-dist \
  /nix/store/fgdzyhfmd0bifrddr948rhz762nffb9w-python3.13-plotnine-0.15.1 \
  /nix/store/k5ihz29h3hkrmy5znyipmba9anx1k3hj-python3.13-plotnine-0.15.1-dist \
  /nix/store/bhirbfrr2p3skx3njjvqrd03zyxfld4c-python3.13-pyogrio-0.12.0 \
  /nix/store/r7fra569wjj4wqyx2py5bhzadp4547h9-python3.13-pyogrio-0.12.0-dist \
  /nix/store/vcwm7kry8rr2pk3cwaf1ka81qpaya576-python3.13-wktutils-2.0.0 \
  /nix/store/aq710hjf97vvdz4wrhp6y6nxgsgrqsqj-python3.13-wktutils-2.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465840-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/y1gkqi4s1j2m155sg9zpsp2qggs0pg5y-python3.12-bsuite-0.3.5 \
  /nix/store/8lgg1p1lhmha8bb5dhnivf43kff2a4w8-python3.12-bsuite-0.3.5-dist \
  /nix/store/4xm9mp1gls7jsdk1r7l7xsw99lag5czc-python3.12-folium-0.20.0 \
  /nix/store/ji0rrn7rq5zwd42937vild4mjgcin1hs-python3.12-folium-0.20.0-dist \
  /nix/store/dskfq28q28grxl1m6zvxrsgp2lrw3fxr-python3.12-geoarrow-pyarrow-0.2.0 \
  /nix/store/52lnx1c5930cf92f3kz5c1wzffc8wzda-python3.12-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/7wcy38nzyhlsy6k64hdx0pgzam1f6757-python3.12-geodatasets-2024.8.0 \
  /nix/store/d85yqpm6b9nslfksm876lc9q432q2bm3-python3.12-geodatasets-2024.8.0-dist \
  /nix/store/0bmakcq5sfqwhm7na5j09kznql8zsaj8-python3.12-geopandas-1.1.1 \
  /nix/store/kmkl09zrgr513hbnd8f3jgw927wxsr1k-python3.12-geopandas-1.1.1-dist \
  /nix/store/p4pfkra531fdkvihpwbygm9nib1gj7fd-python3.12-geoparquet-0.7.5 \
  /nix/store/nr0ldvj8x3cj6l08rplmqprix9nd0xhx-python3.12-geoparquet-0.7.5-dist \
  /nix/store/zq9ycv5m5n0ilra5kldd85sngzafilyk-python3.12-libpysal-4.13.0 \
  /nix/store/arb2xq6s263b22c3zsw3ybmmgvcvdvgq-python3.12-libpysal-4.13.0-dist \
  /nix/store/vxb5nxc9dcyccc7n0wx1vak1gbrlwjak-python3.12-msticpy-2.17.2 \
  /nix/store/gc7naqswk2wzybnbrp6wdxm24s54vcy3-python3.12-msticpy-2.17.2-dist \
  /nix/store/zjwpf7abn7pw7z7f6r0if7f6agcjn14j-python3.12-odc-geo-0.4.10 \
  /nix/store/zarp831gl44v0lm6wq86xvwj9zmdbdfz-python3.12-odc-geo-0.4.10-dist \
  /nix/store/kg5z7mgb86b4sqmpr9nf0gh4ki5j59ys-python3.12-odc-loader-0.5.1 \
  /nix/store/xfbicncasip4hi0dw5r9ca0h3z1w0kvh-python3.12-odc-loader-0.5.1-dist \
  /nix/store/ply8m9gwf015ncirc87b4284s467155b-python3.12-odc-stac-0.4.0 \
  /nix/store/giz92cvyzw2h140k1xlzl83pvk4rf6wz-python3.12-odc-stac-0.4.0-dist \
  /nix/store/b19jvpw5amnylxlayssxybhmc9lf4ijv-python3.12-osmnx-2.0.6 \
  /nix/store/7j0h1i545ks7vj1gmr1nk00qnhrxsxp1-python3.12-osmnx-2.0.6-dist \
  /nix/store/pa1fnnza4j0qnn97a01lppyhds504s3b-python3.12-pandera-0.27.0 \
  /nix/store/ajkgdff4v28mx67y074n8wi0a3qmiadm-python3.12-pandera-0.27.0-dist \
  /nix/store/3v9ddpzlzw2zkk3pb88i6xi8xnjzmm00-python3.12-plotnine-0.15.1 \
  /nix/store/xnzy7brpx43867hfinp70z2w2023v254-python3.12-plotnine-0.15.1-dist \
  /nix/store/hi7mymvgzblf1nxfrv3gzlggxqd1rf3g-python3.12-pyogrio-0.12.0 \
  /nix/store/7rsdbp97xxwrfz1crq7hqppap7zyls0y-python3.12-pyogrio-0.12.0-dist \
  /nix/store/qsrn3ggpqxav0a67fw5fmjbc0byrsg3b-python3.12-wktutils-2.0.0 \
  /nix/store/aa2kq620sxgd3hsk9cdb6k9x1lqmhsxq-python3.12-wktutils-2.0.0-dist \
  /nix/store/ncld5ny8vgsmc9vsgch7b4zqw4a4rm1z-python3.13-bsuite-0.3.5 \
  /nix/store/9bxnmdymp7sxx3qn4clx61i8hvda510i-python3.13-bsuite-0.3.5-dist \
  /nix/store/3s3i38pdwgmvln6ml4l20cd2sflliy0y-python3.13-folium-0.20.0 \
  /nix/store/341rr6chcyy1zb6zni289l04xsnp03gp-python3.13-folium-0.20.0-dist \
  /nix/store/j6v767a035jpq6x0v818qvml1kpp46mf-python3.13-geoarrow-pyarrow-0.2.0 \
  /nix/store/qlp9zdi7rfac0kxlxywc1p5dsqsphrn9-python3.13-geoarrow-pyarrow-0.2.0-dist \
  /nix/store/ldlk1v0br3rhsmihjv34wyd5fsyh7q81-python3.13-geodatasets-2024.8.0 \
  /nix/store/pnqbxy12m92d6lpfyr0q9ylp9agga03v-python3.13-geodatasets-2024.8.0-dist \
  /nix/store/az6z0m64686zr38fcl0ap5i9kp5jv03z-python3.13-geopandas-1.1.1 \
  /nix/store/mk2zpa8v2w8lyzpkr6kc45xkvwby0l64-python3.13-geopandas-1.1.1-dist \
  /nix/store/z4srrpr9y4407c442v3lyjfbcz0snlh5-python3.13-geoparquet-0.7.5 \
  /nix/store/qbxjxja97r43dqypwcksmv67300412ly-python3.13-geoparquet-0.7.5-dist \
  /nix/store/lwd1hhdy4m1dk7n6zw3lfb1xshszw2kq-python3.13-libpysal-4.13.0 \
  /nix/store/gvb3cmz6v6pqzzpz4jl4wd9h3fbqh1ka-python3.13-libpysal-4.13.0-dist \
  /nix/store/p5m1kafbrydhi970zmwfy0742iwzziha-python3.13-msticpy-2.17.2 \
  /nix/store/m9pdc5qrsmyi1wvxmlrk1pddxs465mzk-python3.13-msticpy-2.17.2-dist \
  /nix/store/hpwaf5srrlc356rwrh1jyx7vl0vzxxb8-python3.13-odc-geo-0.4.10 \
  /nix/store/xgr65hshvx0zhsds7jqvg44glb5i19vq-python3.13-odc-geo-0.4.10-dist \
  /nix/store/xwngdaqja4c5055y8c8123vihqq8ckia-python3.13-odc-loader-0.5.1 \
  /nix/store/6h2ig2abkijhjl73adq8ymb3nifs1af1-python3.13-odc-loader-0.5.1-dist \
  /nix/store/i5z6x0ms48mb8qg67v6sndhh89724nan-python3.13-odc-stac-0.4.0 \
  /nix/store/b28k38fbva3b10hfxi8p0cafjkx7b7vs-python3.13-odc-stac-0.4.0-dist \
  /nix/store/51pyhhzaddd8n9ggpnhg31phrydnjm9z-python3.13-osmnx-2.0.6 \
  /nix/store/g66lzx4rpw73b7lpac4d1i7xi558y89l-python3.13-osmnx-2.0.6-dist \
  /nix/store/8wrx1qx38gchbkg4wzma7m59vr9r3075-python3.13-pandera-0.27.0 \
  /nix/store/y653qddlvl8xl154hgi8qak1h6qf0yw4-python3.13-pandera-0.27.0-dist \
  /nix/store/cazn0119b4b6yrpv3xccdzbhbsz19hv4-python3.13-plotnine-0.15.1 \
  /nix/store/l374jcvy5blpvya363zkci24lc3ca2y7-python3.13-plotnine-0.15.1-dist \
  /nix/store/9lmymzz4b196k0hw7wdrvyxwqp049j1i-python3.13-pyogrio-0.12.0 \
  /nix/store/ks25an2laaail2cwamaxhsk5rbgm6k2r-python3.13-pyogrio-0.12.0-dist \
  /nix/store/76lnqx96h4pycym8ndj50hhihk768rpa-python3.13-wktutils-2.0.0 \
  /nix/store/2bfb20pxwx9d3w44wgw58avxln6w5i21-python3.13-wktutils-2.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 89 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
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
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- supercell-wx

---
### `aarch64-linux`

  :white_check_mark: 89 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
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
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- supercell-wx

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist

  :white_check_mark: 64 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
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
- python313Packages.libpysal
- python313Packages.libpysal.dist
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
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist

---

Error logs: `x86_64-darwin`

python312Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
====== 24 failed, 60 passed, 2 deselected, 8 warnings in 86.38s (0:01:26) ======</pre>

python313Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
====== 24 failed, 60 passed, 2 deselected, 8 warnings in 63.07s (0:01:03) ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist

  :white_check_mark: 64 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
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
- python313Packages.libpysal
- python313Packages.libpysal.dist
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
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist

---

Error logs: `aarch64-darwin`

python312Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 13.73s ===========</pre>

python313Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 8.36s ============</pre>
