From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wasmtime: fix darwin shared library path
Date: Sat, 16 May 2026 23:10:49 +0000
Message-ID: <521114.c4468491147@nixpkgs.nixlore.dev>
In-Reply-To: <521114@nixpkgs.nixlore.dev>
References: <521114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521114#issuecomment-4468491147
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521114`
Commit: [`f20ec255e73c67e066c90781b6e0ab910ca79600`](https://github.com/NixOS/nixpkgs/commit/f20ec255e73c67e066c90781b6e0ab910ca79600) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f20ec255e73c67e066c90781b6e0ab910ca79600..pull/521114/head))
Merge: [`8af095da583278192db1927996c6656cd74a46ad`](https://github.com/NixOS/nixpkgs/commit/8af095da583278192db1927996c6656cd74a46ad)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/25975204551

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521114-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/x3rv21mhsg8zll2f29pvncn3msgraf6s-python3.13-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/4fncj99fkd095cppagjz8g3i209d74g9-python3.13-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/41z46pqq4pgyx9dd7wwzglr6p1rq7siq-python3.13-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/00cx26h6d53rirlkqw75sbibhzxlyrgb-python3.13-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/xichvyn7620aqcmxr7y6491rn9scr5yi-python3.13-itkwasm-downsample-1.8.1 \
  /nix/store/8p33aqbhj7y1hg4pwqxzj1xrp7y8d9kh-python3.13-itkwasm-downsample-1.8.1-dist \
  /nix/store/sxjdddlihhvplpr3f5ybj4zhn9j0cbin-python3.13-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/vgq7sp8acnf5rn64h1lzs8gmx5sfa2i9-python3.13-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/rkhcsg6vlqivvy2xlnw3d3wzmyg6wrz3-python3.13-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/phm803sn2rpjk3pxd69w9cz0xw9733ci-python3.13-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/k0kvmdia046zf1nk3qj6rnc3wqgqadz4-python3.13-itkwasm-image-io-1.6.1 \
  /nix/store/dzip6zi8vjwlqmajzb9mls29v2l4jgiq-python3.13-itkwasm-image-io-1.6.1-dist \
  /nix/store/gp7j2jfz3r1i236m5k3wn5l770c2xa2k-python3.13-itkwasm-1.0b195 \
  /nix/store/ym46j59yi4zfcgk2xnwrn5qpfd76kfwy-python3.13-itkwasm-1.0b195-dist \
  /nix/store/smka70nmzdqhqmya79jidv98rfsldsm1-python3.13-multiscale-spatial-image-2.1.0 \
  /nix/store/byh5akj0rq7qndp8jsxy6qn1gnsj42wf-python3.13-multiscale-spatial-image-2.1.0-dist \
  /nix/store/iaqww27wvbcrsg3pscdyjc56a0fnkw95-python3.13-ngff-zarr-0.34.0 \
  /nix/store/pglk0hw6lndsr482p9kry1x942rn91z3-python3.13-ngff-zarr-0.34.0-dist \
  /nix/store/7bf2a6z3bm2j15nbxqz1jv1r6hmq0sxd-python3.13-wasmtime-44.0.0 \
  /nix/store/ndb56ag2j5k39k5faqha6sriaiskfr36-python3.13-wasmtime-44.0.0-dist \
  /nix/store/faadwh7jbf3xx1ryrd664qlha855mmg3-python3.14-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/fzxlx42nlfylwdmr9ghfr7dz0ck4210f-python3.14-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/gqjjzx6yhdgf6xj9ci7a96rmxh0k5azr-python3.14-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/dvk58crjp9sfwjznc64ybj8748sv2sf1-python3.14-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/75ifsryn34k7cibmxjp4ivxj7c1kc07w-python3.14-itkwasm-downsample-1.8.1 \
  /nix/store/bcq8dv787h58rkaakch5i99arpc69hrw-python3.14-itkwasm-downsample-1.8.1-dist \
  /nix/store/vc0nx1c9jhkj4ykixwns2swxz0zacj78-python3.14-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/8jpxwppd5rdjrdnpi73mkgndfcyac8pn-python3.14-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/nr2h6zsgccsbpvc9hidma8k2kj8gr5wp-python3.14-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/q277sjx08mz93c34y6iaf469aj3phwrb-python3.14-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/bzzmwkl47kzq33imslwsjl1hzqys92l5-python3.14-itkwasm-image-io-1.6.1 \
  /nix/store/lramjb61hrr70ahpbyj836mynyn17h70-python3.14-itkwasm-image-io-1.6.1-dist \
  /nix/store/v7z7si64x7b9m7mz4922bchz0iy47p3a-python3.14-itkwasm-1.0b195 \
  /nix/store/z1wy8k1lzk8rz8z0296a0s3hcik59djh-python3.14-itkwasm-1.0b195-dist \
  /nix/store/qwicavsf37ycwl3iswjmnjcq40x0wbck-python3.14-multiscale-spatial-image-2.1.0 \
  /nix/store/fhds2v6nn619palh5y0kp1x786akavjh-python3.14-multiscale-spatial-image-2.1.0-dist \
  /nix/store/haxm7c7daiznsniydnzywlzh6qy3j65j-python3.14-ngff-zarr-0.34.0 \
  /nix/store/pk9yi11wqb9sxnwz419by5r4lqgcyqy1-python3.14-ngff-zarr-0.34.0-dist \
  /nix/store/kciglcq52dgq61gphpg9c7zc7fklbwhs-python3.14-wasmtime-44.0.0 \
  /nix/store/c73jhnrvyamsgyg5wg4m1wb1fc88vsw8-python3.14-wasmtime-44.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521114-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/l5j4whs9mx8ljrxfnxf9n92mwgw0068k-python3.13-itkwasm-1.0b195 \
  /nix/store/k7v90m9z9n7j1y62m3d1y8z9bx64dcfx-python3.13-itkwasm-downsample-1.8.1 \
  /nix/store/1k9h96wm3vab04nsfv67xrivlx459jaw-python3.13-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/948rcddwl7ym78cc50q8h33w5spk6qs1-python3.13-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/da43xisn24cd7fc80si09nv0y02344ah-python3.13-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/g54wnh2g6bxbv03gqsv6khrd3ih3mxsm-python3.13-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/kphbi82rvjxwkk36islh9gcg6hir6kwr-python3.13-itkwasm-downsample-1.8.1-dist \
  /nix/store/hf85hly94ypl6h5ch0kn1z242vjb6gzh-python3.13-itkwasm-image-io-1.6.1 \
  /nix/store/134bd0rr9b9jzv1hkq26i2ain234hxp6-python3.13-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/ar7d8rr7s37263qj6ml11wd23rngw5aw-python3.13-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/xkbm1aa38a8rmln76d41ii3ccnjxb288-python3.13-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/q9flg8wx04l3rh7hl8n15plzvhqzx0fm-python3.13-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/zfhrpw0l338i6ik45ic2d6kwih3h2pb1-python3.13-itkwasm-image-io-1.6.1-dist \
  /nix/store/014pvkqbva1i2gnlfmfw104c8w0xyz2x-python3.13-itkwasm-1.0b195-dist \
  /nix/store/ghpad90psnwbxrrssfkb6ya0scij7r3k-python3.13-wasmtime-44.0.0 \
  /nix/store/99msm5p05mwqjspmdsfphbaz5pm81325-python3.13-wasmtime-44.0.0-dist \
  /nix/store/snqkrdwghd3cj5yj5xmikx1ak8yj5g47-python3.14-itkwasm-1.0b195 \
  /nix/store/pb3qcp3skl2zzysyxw9f3ihmgyrkn72s-python3.14-itkwasm-downsample-1.8.1 \
  /nix/store/l80yqdy2z84dyigikghzkndzswf0anf0-python3.14-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/8p58lhkd7sdxayvw0gjx6iqax1h0b73l-python3.14-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/z7sjcngdwnsk8rnis6am23y32s6s15r4-python3.14-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/2npdw7gvvacyxnpvv0bqsb928d94b15l-python3.14-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/x4vl7yvzq6lspnb1b4gjksfng7020xsl-python3.14-itkwasm-downsample-1.8.1-dist \
  /nix/store/vnh57cwdfxg63n810m5a9l9cdhp842bc-python3.14-itkwasm-image-io-1.6.1 \
  /nix/store/jv91r6kr3zzk34bkanp460mzk38p1nxd-python3.14-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/dhap66x4kza9knaxrnb6hxd65kdq7a1r-python3.14-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/wj5giqaiiv9r3smv1lr752p6lcc4c196-python3.14-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/za307hlzhjc5fhcj03mlsxq0l9qs08vw-python3.14-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/k6gnr1dhbvklwsy72rc2qgcv113cgdgz-python3.14-itkwasm-image-io-1.6.1-dist \
  /nix/store/d95mpv30kwqzy8y4apychfwwga0plfls-python3.14-itkwasm-1.0b195-dist \
  /nix/store/56lnnc3aw5v8g15nnfbi6fha30pa5wc0-python3.14-wasmtime-44.0.0 \
  /nix/store/7w0lkc86h4dvfflbmbhr03fnsrcv6vpc-python3.14-wasmtime-44.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521114-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/690zskzy9pwn85kh2nn3rlk9wqdbmvgk-python3.13-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/wv7d2wwiljvpmqs79mnasnqs53zrb0pk-python3.13-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/9gr1llwhin1xwb729vbnhs8xrrmcpf8k-python3.13-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/n8gnay9cpc9m3vd4pvwcpdbsfsxglcqz-python3.13-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/8p5wx70z7bjsx9qyww4jxh0jkrrga333-python3.13-itkwasm-downsample-1.8.1 \
  /nix/store/gfmhhxadmy9drika1nl0jk66sja0hxh5-python3.13-itkwasm-downsample-1.8.1-dist \
  /nix/store/97iypzl6pvpqi9aixnan1x83fbdjmxnc-python3.13-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/vslg2sk06qiaacszc36v4xm6d9szzgx1-python3.13-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/58wacqjagqivw0zmvb9xabh8d7b6wxyp-python3.13-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/bh9rl2i3glvzpvbhcvq0bqwqd66j76iy-python3.13-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/j91mpbzhlil1ppihag25qwiib5qdb5f7-python3.13-itkwasm-image-io-1.6.1 \
  /nix/store/mdwwrvqr667dv6flq7c96zf00xh2cm12-python3.13-itkwasm-image-io-1.6.1-dist \
  /nix/store/paxlydkwd5vszad40yhjg8a9vj6jgrd6-python3.13-itkwasm-1.0b195 \
  /nix/store/qjvvqzysknxsil7ki275j4f36v4s4m2w-python3.13-itkwasm-1.0b195-dist \
  /nix/store/6y7qivcp41v56v95jv6vsg5r6rg2z5xn-python3.13-wasmtime-44.0.0 \
  /nix/store/s9pvlflf49af6m4a40m3cmhrv791jlkz-python3.13-wasmtime-44.0.0-dist \
  /nix/store/yig58v3gfxc7vn47r9pmqxxpl8ws5l7w-python3.14-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/maxxlxz2y0c1yib4l7kg9zkxxyqddnyk-python3.14-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/z2zhdwcw1x1qq3y4ykdsdm554hq59xfw-python3.14-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/wxp0jp13br0lgw8akq5lszadv1sx7m49-python3.14-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/bs41spp7da5x6h8czkka6kn79i71745p-python3.14-itkwasm-downsample-1.8.1 \
  /nix/store/6qa38rnsyzi8hzjz505365jnxcqmlz4p-python3.14-itkwasm-downsample-1.8.1-dist \
  /nix/store/yr1zih9gsj8r0wlpvfwflzwdb0lfaflr-python3.14-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/qsvlldgn6i266r9albfyri1qw0qkljf0-python3.14-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/dfs1yfamnjwi1nhiyb44mybsijzcfqlz-python3.14-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/acxhm61pjvfa3ckv8j2pdgwm1ay7b8cg-python3.14-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/gvajgnh88skagmrhls7gp4p6n2mcy0nf-python3.14-itkwasm-image-io-1.6.1 \
  /nix/store/xjcm94pblycd4ipgnf5f19ldxy25xajr-python3.14-itkwasm-image-io-1.6.1-dist \
  /nix/store/raaiycfckkq5kps51jzplf38rcz50cvw-python3.14-itkwasm-1.0b195 \
  /nix/store/ryr238aq8gvzy6vpwid0csdizd3jw8lb-python3.14-itkwasm-1.0b195-dist \
  /nix/store/07k6fpr18l6v2gz9sr60ssry6zv18msb-python3.14-wasmtime-44.0.0 \
  /nix/store/lbpb02jla31nllnjw49sgxm1rl67lidv-python3.14-wasmtime-44.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521114-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/h1frxxi6457zq6kv67s6qzz9kpxivk68-python3.13-itkwasm-1.0b195 \
  /nix/store/5qclla0q3x9k59zkjacbpsdg67xpdzkj-python3.13-itkwasm-downsample-1.8.1 \
  /nix/store/6mhc5q47g2r6cr4i121c7n1ld1na774d-python3.13-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/lcm32s3bhn0iyrvzkj9j33p4h8yn6dbp-python3.13-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/qlbrmrym49kgfswd8wjzrrbrmj4gz7qb-python3.13-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/gl93p8a64mzy6j5m84rjgimlg0gm0hcw-python3.13-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/4zjrh8l9zrwc9ag2ca4r2mfcvn43m7my-python3.13-itkwasm-downsample-1.8.1-dist \
  /nix/store/9vhp093587pyw4gh1pya58yidikqn4x7-python3.13-itkwasm-image-io-1.6.1 \
  /nix/store/v7cn0fwd152v295bwzxykhqgdqdakj06-python3.13-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/z0q8zsfap5rlaapv938qvh3kqp6nmfpf-python3.13-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/n2x9q13c1xhka2bqlnr5jynfczhw3jsz-python3.13-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/z2fda1y7qk98mfsicvyhwjawl1fkpsp9-python3.13-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/0ls2a52l78xhm07jiyxknhqalxig2kwq-python3.13-itkwasm-image-io-1.6.1-dist \
  /nix/store/ybpwh5va1k5pakd1dl4piqqiw5mg7ik5-python3.13-itkwasm-1.0b195-dist \
  /nix/store/4c3lnrh93qxkv143rx73ninb5jarrzpy-python3.13-wasmtime-44.0.0 \
  /nix/store/vs0cghj3r0aj6z01jc3lm6d7cn2alvym-python3.13-wasmtime-44.0.0-dist \
  /nix/store/3ba4s1yxblyb1pq51d4kgwbfric5xrbj-python3.14-itkwasm-1.0b195 \
  /nix/store/801mm6p2vbildzd5nbpw2kypkzcz79qm-python3.14-itkwasm-downsample-1.8.1 \
  /nix/store/l45bzn9dlw3ihwi4w3a2wzcfraf85zh6-python3.14-itkwasm-downsample-emscripten-1.8.1 \
  /nix/store/9sd8zpw6276rd9d1wn028yfs6k7d2lc5-python3.14-itkwasm-downsample-emscripten-1.8.1-dist \
  /nix/store/k6vvg4lvwnc5wnl4wi8h79rsp1wyyn61-python3.14-itkwasm-downsample-wasi-1.8.1 \
  /nix/store/dib0s38aiy28mipln79i4sldszknkrm7-python3.14-itkwasm-downsample-wasi-1.8.1-dist \
  /nix/store/ghhc0b9vxyj6mxwd13wam0v047njh895-python3.14-itkwasm-downsample-1.8.1-dist \
  /nix/store/9asf6naj4gr2xpxhi5rhdc938m170iw1-python3.14-itkwasm-image-io-1.6.1 \
  /nix/store/wcimadvw0i3jr2d9bp2bar5894arszk6-python3.14-itkwasm-image-io-emscripten-1.6.1 \
  /nix/store/ggrrcrzl5ig29lpig922pv12n0wfribb-python3.14-itkwasm-image-io-emscripten-1.6.1-dist \
  /nix/store/rx2mm8sr731bp6cg30wvbrm1dwas7c41-python3.14-itkwasm-image-io-wasi-1.6.1 \
  /nix/store/sb4wn4gfqgi200rq371l2n5bnpmwklkd-python3.14-itkwasm-image-io-wasi-1.6.1-dist \
  /nix/store/y3yxjxkvlm95haszb9xkzlpg4scwhwj2-python3.14-itkwasm-image-io-1.6.1-dist \
  /nix/store/3jfhfj6482nxxsfm87m317wsqyy5yas1-python3.14-itkwasm-1.0b195-dist \
  /nix/store/j8bj6v9mv25zvk79ywyzl2jyx31c84fx-python3.14-wasmtime-44.0.0 \
  /nix/store/dhmmhaznrqh9pvw5w8cw8s52lmmkk4qg-python3.14-wasmtime-44.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 40 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-emscripten.dist
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-downsample-wasi.dist
- python313Packages.itkwasm-downsample.dist
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-emscripten.dist
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io-wasi.dist
- python313Packages.itkwasm-image-io.dist
- python313Packages.itkwasm.dist
- python313Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image.dist
- python313Packages.ngff-zarr
- python313Packages.ngff-zarr.dist
- python313Packages.wasmtime
- python313Packages.wasmtime.dist
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-emscripten.dist
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample-wasi.dist
- python314Packages.itkwasm-downsample.dist
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-emscripten.dist
- python314Packages.itkwasm-image-io-wasi
- python314Packages.itkwasm-image-io-wasi.dist
- python314Packages.itkwasm-image-io.dist
- python314Packages.itkwasm.dist
- python314Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image.dist
- python314Packages.ngff-zarr
- python314Packages.ngff-zarr.dist
- python314Packages.wasmtime
- python314Packages.wasmtime.dist

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-emscripten.dist
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-downsample-wasi.dist
- python313Packages.itkwasm-downsample.dist
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-emscripten.dist
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io-wasi.dist
- python313Packages.itkwasm-image-io.dist
- python313Packages.itkwasm.dist
- python313Packages.wasmtime
- python313Packages.wasmtime.dist
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-emscripten.dist
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample-wasi.dist
- python314Packages.itkwasm-downsample.dist
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-emscripten.dist
- python314Packages.itkwasm-image-io-wasi
- python314Packages.itkwasm-image-io-wasi.dist
- python314Packages.itkwasm-image-io.dist
- python314Packages.itkwasm.dist
- python314Packages.wasmtime
- python314Packages.wasmtime.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 32 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-emscripten.dist
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-downsample-wasi.dist
- python313Packages.itkwasm-downsample.dist
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-emscripten.dist
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io-wasi.dist
- python313Packages.itkwasm-image-io.dist
- python313Packages.itkwasm.dist
- python313Packages.wasmtime
- python313Packages.wasmtime.dist
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-emscripten.dist
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample-wasi.dist
- python314Packages.itkwasm-downsample.dist
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-emscripten.dist
- python314Packages.itkwasm-image-io-wasi
- python314Packages.itkwasm-image-io-wasi.dist
- python314Packages.itkwasm-image-io.dist
- python314Packages.itkwasm.dist
- python314Packages.wasmtime
- python314Packages.wasmtime.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 32 packages built:

- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-emscripten.dist
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-downsample-wasi.dist
- python313Packages.itkwasm-downsample.dist
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-emscripten.dist
- python313Packages.itkwasm-image-io-wasi
- python313Packages.itkwasm-image-io-wasi.dist
- python313Packages.itkwasm-image-io.dist
- python313Packages.itkwasm.dist
- python313Packages.wasmtime
- python313Packages.wasmtime.dist
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-emscripten.dist
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-downsample-wasi.dist
- python314Packages.itkwasm-downsample.dist
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-emscripten.dist
- python314Packages.itkwasm-image-io-wasi
- python314Packages.itkwasm-image-io-wasi.dist
- python314Packages.itkwasm-image-io.dist
- python314Packages.itkwasm.dist
- python314Packages.wasmtime
- python314Packages.wasmtime.dist
