From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.arp:_4.0.0_=E2=86=92_4.1.0?=
Date: Thu, 28 May 2026 14:13:12 +0000
Message-ID: <525111.c4564889201@nixpkgs.nixlore.dev>
In-Reply-To: <525111@nixpkgs.nixlore.dev>
References: <525111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525111#issuecomment-4564889201
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525111`
Commit: [`71af050348310ccde5f2641159ce931b1c18feff`](https://github.com/NixOS/nixpkgs/commit/71af050348310ccde5f2641159ce931b1c18feff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71af050348310ccde5f2641159ce931b1c18feff..pull/525111/head))
Merge: [`0fc673cc3413ddfea80292e707771183354f3c20`](https://github.com/NixOS/nixpkgs/commit/0fc673cc3413ddfea80292e707771183354f3c20)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/26579607668

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525111-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/0vv0mjmxb9c57rsmy5kv18jcr2w2bdjk-ocaml5.4.1-arp-4.1.0 \
  /nix/store/jrkhjhpn0rc8ivwfqyivwq4wqwhyi7ws-ocaml5.4.1-conduit-mirage-8.0.0 \
  /nix/store/y3fkisasx1nhjylyrsgh6r86383p8kla-ocaml5.4.1-dns-certify-10.2.5 \
  /nix/store/zy6c9pp36d1nmqyiq8ak2z5p5faj1n2z-ocaml5.4.1-dns-cli-10.2.5 \
  /nix/store/fd8qvv3qa8q0pcfxmd9951phghnw15jr-ocaml5.4.1-dns-client-mirage-10.2.5 \
  /nix/store/i9pf509hkhy8jp0s5dnhqjb636h82l7k-ocaml5.4.1-dns-mirage-10.2.5 \
  /nix/store/50vbygkkfiwfzgjs5ir73p1ayr7cwbbm-ocaml5.4.1-dns-resolver-10.2.5 \
  /nix/store/sppmwrc79zxdfdxhihr9xim2lalrvb2z-ocaml5.4.1-dns-server-10.2.5 \
  /nix/store/129nllqrq3df40slqrm5r6cm8lz7l7m7-ocaml5.4.1-dns-stub-10.2.5 \
  /nix/store/dka1pph6ksvrk09j6cj7z7f7dknays3y-ocaml5.4.1-git-mirage-3.18.0 \
  /nix/store/65yk37mwsw90s7wnx7ryvyw1705l3li5-ocaml5.4.1-git-paf-3.18.0 \
  /nix/store/hm0jhs8mhzzzfih2haribm5mlan6qdya-ocaml5.4.1-git-unix-3.18.0 \
  /nix/store/q5b0fcz96znhck2h0yrpg7gr13c7n2wp-ocaml5.4.1-gluten-mirage-0.5.2 \
  /nix/store/ipr37zb5gf24mcsvxy2vfkifabnshi57-ocaml5.4.1-happy-eyeballs-mirage-2.0.1 \
  /nix/store/325ycainwr9qzfwsrrply15prhld9asm-ocaml5.4.1-http-mirage-client-0.0.10 \
  /nix/store/b98h5y2is713p311fkr5h5cyn23r9ks2-ocaml5.4.1-irmin-git-3.11.0 \
  /nix/store/j39xds775v3vhzzvdmspjsamsxw5rg4d-ocaml5.4.1-irmin-graphql-3.11.0 \
  /nix/store/988l2hsnad3q9d5yh5107ggvbqmcrc8k-ocaml5.4.1-irmin-mirage-git-3.11.0 \
  /nix/store/lh1alzhv57nak3smhg74nhb01ilqxmdb-ocaml5.4.1-irmin-mirage-graphql-3.11.0 \
  /nix/store/rrs9npzamsj8c7qk1a88rcjl1cs9dzp1-ocaml5.4.1-letsencrypt-mirage-1.1.0 \
  /nix/store/0zp64qdrl54swfcaqx11l334zrpcrfxg-ocaml5.4.1-mimic-happy-eyeballs-0.0.9 \
  /nix/store/ak5zz8vr4knvkzsks90ikidn9f8451yw-ocaml5.4.1-mirage-nat-3.0.2 \
  /nix/store/3anvn6pfn320hc56sag3akvppg9qrhqc-ocaml5.4.1-mirage-protocols-8.0.0 \
  /nix/store/lfphzxb0qvvdzxyw7afidmpdf9q0yid2-ocaml5.4.1-paf-cohttp-0.8.0 \
  /nix/store/ccmymks93x4xxgmwxiw1swg7g1r5vq2q-ocaml5.4.1-paf-0.8.0 \
  /nix/store/v3k86dadi6hsm0avqpcfl50vrm4f38f4-ocaml5.4.1-plotkicadsch-0.9.0 \
  /nix/store/gwbp27kb5l5mjfmw27ynwvs1i7dyl1s8-ocaml5.4.1-tcpip-9.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525111-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/2i6znf0dvggs9av42yw8mp502vgrvs5m-ocaml5.4.1-arp-4.1.0 \
  /nix/store/1mxf63qwwk0iwzr7jahfpjlg33xccac6-ocaml5.4.1-conduit-mirage-8.0.0 \
  /nix/store/hfiix9slrr9xgqbgb3in12qh8mf3mniy-ocaml5.4.1-dns-certify-10.2.5 \
  /nix/store/c8sqvizbpkgh2mah6s5nfbyzzpb9yrh5-ocaml5.4.1-dns-cli-10.2.5 \
  /nix/store/x534kd0rx859c37386wnw9bdnh7f1mrh-ocaml5.4.1-dns-client-mirage-10.2.5 \
  /nix/store/gr1xi4w03mg4gf7j3vz3rlp8mlh18nqd-ocaml5.4.1-dns-mirage-10.2.5 \
  /nix/store/rs5nivym864bmh1i9bwnq48jfj75b82h-ocaml5.4.1-dns-resolver-10.2.5 \
  /nix/store/lm86nhi9m4i48zym6mha7wf85shay873-ocaml5.4.1-dns-server-10.2.5 \
  /nix/store/8km8j587ygq31k3958zblsnyrc72fjzs-ocaml5.4.1-dns-stub-10.2.5 \
  /nix/store/vf410gnnigbci22g4sx8a8xi2kldva68-ocaml5.4.1-git-mirage-3.18.0 \
  /nix/store/xx71qiahh7984bz7wf1076ij32r568pl-ocaml5.4.1-git-paf-3.18.0 \
  /nix/store/zfk0mkd24m4b3xxqilm1xfn6wb2nlvig-ocaml5.4.1-git-unix-3.18.0 \
  /nix/store/s8n1nq7r3wxs1baglw1isydm9cp2rd64-ocaml5.4.1-gluten-mirage-0.5.2 \
  /nix/store/91gvb5rsys65v4pryy8g5vq5ygzmxx9v-ocaml5.4.1-happy-eyeballs-mirage-2.0.1 \
  /nix/store/prh8ggphmsr9zdnbsm5rw2k3fxp1y5n0-ocaml5.4.1-http-mirage-client-0.0.10 \
  /nix/store/80n9ld0g6c42vc24ppngjk6mgczkfkcr-ocaml5.4.1-irmin-git-3.11.0 \
  /nix/store/q8jbiz48gv263cxd9023yvph10n0hbqm-ocaml5.4.1-irmin-graphql-3.11.0 \
  /nix/store/6145md212wifri1v4b52267jxixi8yds-ocaml5.4.1-irmin-mirage-git-3.11.0 \
  /nix/store/q3ym9594bvwfwskh1q1raf71sf74wrxi-ocaml5.4.1-irmin-mirage-graphql-3.11.0 \
  /nix/store/mfi66490r0jnrk7d3vhj6gr13bkxmp77-ocaml5.4.1-letsencrypt-mirage-1.1.0 \
  /nix/store/m08j193k75snv83805ggzzy55n07a1pi-ocaml5.4.1-mimic-happy-eyeballs-0.0.9 \
  /nix/store/pzx31w1xfrmal20b30mpymc14cc7hq4z-ocaml5.4.1-mirage-nat-3.0.2 \
  /nix/store/r0hhkx11ydxmv1p8cyjpi0bq1fxw5y74-ocaml5.4.1-mirage-protocols-8.0.0 \
  /nix/store/fdg2785s472bi3h02f8l7g8ns2lanh3p-ocaml5.4.1-paf-0.8.0 \
  /nix/store/fswvk8gixnvjr8jlcdrbap75d3wgkbvf-ocaml5.4.1-paf-cohttp-0.8.0 \
  /nix/store/byhj6arshd2lb29rlbsi67jxlr14hvdz-ocaml5.4.1-plotkicadsch-0.9.0 \
  /nix/store/vvc65q8v0zx545jsai6njb6js49pv8bw-ocaml5.4.1-tcpip-9.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525111-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/7s5nipj7dycr2lcw3i5nnkx0hldbsz9n-ocaml5.4.1-arp-4.1.0 \
  /nix/store/pmii76y41nx2y5avmqamylcjgz0m65a7-ocaml5.4.1-conduit-mirage-8.0.0 \
  /nix/store/6krl8ri5mhv75vqyysir5x5zcdvn6g99-ocaml5.4.1-dns-certify-10.2.5 \
  /nix/store/sgw943lrsisgwv74hirsvlfpqyir08xn-ocaml5.4.1-dns-cli-10.2.5 \
  /nix/store/mk87z80gn6z2jj5xj79hqdj00sj597q8-ocaml5.4.1-dns-client-mirage-10.2.5 \
  /nix/store/9f331ffybpr3x2rxz8p5c8ghydz8hfvf-ocaml5.4.1-dns-mirage-10.2.5 \
  /nix/store/z3q82s9liglb5s2l43sdzb8qw80dhyc8-ocaml5.4.1-dns-resolver-10.2.5 \
  /nix/store/h7n2ar1kvyv3jhhy8frinr5pyarkj85r-ocaml5.4.1-dns-server-10.2.5 \
  /nix/store/8hn5k7rzw67rs49p03192gll40dh4f6i-ocaml5.4.1-dns-stub-10.2.5 \
  /nix/store/r1m0ma0zp6rivc2q3wc1idnjbjcil307-ocaml5.4.1-git-mirage-3.18.0 \
  /nix/store/b1mvpgq252ixq8dh74j0rk5ax31p8pg9-ocaml5.4.1-git-paf-3.18.0 \
  /nix/store/phw74lb2wgs3k1y0vg5fp0y635fcvjnj-ocaml5.4.1-git-unix-3.18.0 \
  /nix/store/n46jzmvf4ymgvai9wdg5cjrpdkjgqi0l-ocaml5.4.1-gluten-mirage-0.5.2 \
  /nix/store/0nxadhb6c5y3zz8vvwia2rcbja0y2fsr-ocaml5.4.1-happy-eyeballs-mirage-2.0.1 \
  /nix/store/90llfg4vxlplzc959cq6rvvqwzd6fkyd-ocaml5.4.1-http-mirage-client-0.0.10 \
  /nix/store/39qymvf7sr7mar5wmpck1kgkcv5piq11-ocaml5.4.1-irmin-git-3.11.0 \
  /nix/store/cbhbrmk4pnrlwf7jc7462lwhpnsc76dz-ocaml5.4.1-irmin-graphql-3.11.0 \
  /nix/store/2b06sf4klfm050awx4mmpzgsk5g7v17s-ocaml5.4.1-irmin-mirage-git-3.11.0 \
  /nix/store/qqhj7p4ipsyrfmjyr37099gpi1cbc4rz-ocaml5.4.1-irmin-mirage-graphql-3.11.0 \
  /nix/store/lwk38bf3g44yn55q3wbm8qjwwbarrxd1-ocaml5.4.1-letsencrypt-mirage-1.1.0 \
  /nix/store/61z5fkgm7k0iajmhr1vk4gqk2v5hwgf5-ocaml5.4.1-mimic-happy-eyeballs-0.0.9 \
  /nix/store/96qfg6i5br976rs45pyc66jbdjl8fx2y-ocaml5.4.1-mirage-nat-3.0.2 \
  /nix/store/lhgyldsdg8l9bh0jqhg1pjnxrg7bgn5p-ocaml5.4.1-mirage-protocols-8.0.0 \
  /nix/store/vgv2mg05sqxz3lk4j9hazxvrakw020q0-ocaml5.4.1-paf-0.8.0 \
  /nix/store/wcjp0px6mfba5fp1864zsz1cmz37d1y5-ocaml5.4.1-paf-cohttp-0.8.0 \
  /nix/store/7z1vwj4fvg1a9jllmj2i2mhcdr0r7sfq-ocaml5.4.1-plotkicadsch-0.9.0 \
  /nix/store/j0pwmij3q4vg3w3wryrn4fi3zkcyhcyv-ocaml5.4.1-tcpip-9.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 27 packages built:

- ocamlPackages.arp (ocamlPackages_latest.arp)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

- ocamlPackages.arp (ocamlPackages_latest.arp)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 27 packages built:

- ocamlPackages.arp (ocamlPackages_latest.arp)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
