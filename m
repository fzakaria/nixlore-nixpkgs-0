From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiomisc: 17.9.6 -> 17.9.9
Date: Sun, 23 Nov 2025 06:43:28 +0000
Message-ID: <464022.c3567553118@nixpkgs.nixlore.dev>
In-Reply-To: <464022@nixpkgs.nixlore.dev>
References: <464022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464022#issuecomment-3567553118
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464022`
Commit: [`8e47d541cdda8ddc7f0256ecc79be7f3c42cb53c`](https://github.com/NixOS/nixpkgs/commit/8e47d541cdda8ddc7f0256ecc79be7f3c42cb53c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e47d541cdda8ddc7f0256ecc79be7f3c42cb53c..pull/464022/head))
Merge: [`fa5f833ca661dd9703b567ee233d354cc2ef5f54`](https://github.com/NixOS/nixpkgs/commit/fa5f833ca661dd9703b567ee233d354cc2ef5f54)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606071813

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464022-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/95r8cgjff2v3kvqa8i17calcww4xq66q-homeassistant-test-velbus-2025.11.3 \
  /nix/store/1j3pw67b9mfhxvmq3lf2c5dajvv2cqsy-python3.12-aio-pika-9.5.8 \
  /nix/store/y10qd5krjh10544gl2rrm7isl1kjc0fr-python3.12-aio-pika-9.5.8-dist \
  /nix/store/j0icic6l040g62hsf6f9yzqwhasas61f-python3.12-aiofile-3.8.6 \
  /nix/store/z1x4ajhvpqs02hdhykj6innix27c0m51-python3.12-aiofile-3.8.6-dist \
  /nix/store/kak5wrc6i0s6gib1knmnfm23rndxkggs-python3.12-aiomisc-pytest-1.3.4 \
  /nix/store/gbpmgr1lf68ddr2y901c7f7z6lxknm11-python3.12-aiomisc-pytest-1.3.4-dist \
  /nix/store/8vf6qjz0yxb6q1mid6mk8j7apz08s3w3-python3.12-aiomisc-17.9.9 \
  /nix/store/yw0w8rjnnvc0yknksnln8rvhszgf6slm-python3.12-aiomisc-17.9.9-dist \
  /nix/store/i340kcx5hzans56pp0sqrjfkmqvrcv43-python3.12-aiormq-6.8.1 \
  /nix/store/ryz4z8ddnakqflrf60rjyhpjcmrhy6xc-python3.12-aiormq-6.8.1-dist \
  /nix/store/9zrpzj8xj7v0rcvz0lg16qsh1dr9z9hv-python3.12-caio-0.9.22 \
  /nix/store/hy2bpxq9mkjwd5s558p2d9kr9vwvch2a-python3.12-caio-0.9.22-dist \
  /nix/store/0n36lyyzx80crvzhy64rrc6q4s18gxii-python3.12-niquests-3.15.2 \
  /nix/store/slnykpfhhmm5yqqzk8yf02idd1dvcjnq-python3.12-niquests-3.15.2-dist \
  /nix/store/p1a8jla9r1adb875jchn9yshdi4rivj9-python3.12-nonbloat-db-0.1.4 \
  /nix/store/k7jq4w5bxa0g6q5nwmzlmfdy2fa4gpb4-python3.12-nonbloat-db-0.1.4-dist \
  /nix/store/y01n6ijgs8dpjah6f9zq49n1nqq4mia0-python3.12-urllib3-future-2.14.907 \
  /nix/store/v4wp3bdsl5n84izw5y9xd0kq23pigx9v-python3.12-urllib3-future-2.14.907-dist \
  /nix/store/bv08sn4n80anp0bplmvzy0jz5q0s1aiq-python3.12-velbus-aio-2025.11.0 \
  /nix/store/mrk1dasq4x7gip6p13kq302v0s1md0iw-python3.12-velbus-aio-2025.11.0-dist \
  /nix/store/7kz8fv0z6qrj5a7gfvgxf9r3zrdw4gyg-python3.13-aio-pika-9.5.8 \
  /nix/store/3vk8ddys4d9rdxjpax7a2wmffq1srxqd-python3.13-aio-pika-9.5.8-dist \
  /nix/store/0412mfpjyvna3d15lg97vkwqyrbmvfip-python3.13-aiofile-3.8.6 \
  /nix/store/zlvhl37dka3fh6mjpgsjj9bfrgypg59x-python3.13-aiofile-3.8.6-dist \
  /nix/store/50bxqahnw81h1xzmncw3s6ajlcx2d7a0-python3.13-aiomisc-pytest-1.3.4 \
  /nix/store/cvmlcc64w8lk49563pmmv34wv1inbdlg-python3.13-aiomisc-pytest-1.3.4-dist \
  /nix/store/dpybrnjabs6kwpzia0aflgi2vydfg89g-python3.13-aiomisc-17.9.9 \
  /nix/store/yhn348lng0r9dsxccgqsqa5mx5gl4p63-python3.13-aiomisc-17.9.9-dist \
  /nix/store/29n1dv4zy5s7rncfzss8p0162b6ii4r8-python3.13-aiormq-6.8.1 \
  /nix/store/ajl79fbprcf7kiz0gpwy5jx0w87kz8dj-python3.13-aiormq-6.8.1-dist \
  /nix/store/a9b8d6p44h019y45qpchary2jpp605lx-python3.13-caio-0.9.22 \
  /nix/store/b87hnvfwvx46ljyd0yyjb16r2jrfsgc1-python3.13-caio-0.9.22-dist \
  /nix/store/6mmxsrblwz7qnqcyg44k7accm67j4bak-python3.13-niquests-3.15.2 \
  /nix/store/dfdfdmhqrv6j1c40wabdbif19b478hm4-python3.13-niquests-3.15.2-dist \
  /nix/store/qn27qycvs5y8mm5z1fnvr8hbzi4mkg88-python3.13-nonbloat-db-0.1.4 \
  /nix/store/xbcdr9ph89pbi4k0svdp915wd4qdp3ia-python3.13-nonbloat-db-0.1.4-dist \
  /nix/store/b8a6lnb9awvqz1xf58sl029m21ilsl2v-python3.13-urllib3-future-2.14.907 \
  /nix/store/lb68ir3zpr61px616grzhrfxmyd366w1-python3.13-urllib3-future-2.14.907-dist \
  /nix/store/2320lpq0dhncg6l2y33i9l2hc0azx8d0-python3.13-velbus-aio-2025.11.0 \
  /nix/store/l7mhc4vigrwfzvxrmlb4hh94fgl575ws-python3.13-velbus-aio-2025.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464022-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/csxkbhn2mflimw18frk6rz3gs3cy96yv-homeassistant-test-velbus-2025.11.3 \
  /nix/store/ig955aznzy0dwd9ic407vkka5p7yg33j-python3.12-aio-pika-9.5.8 \
  /nix/store/nbi4zspzdk1ngpi1fmpa3v0wdy73lslb-python3.12-aio-pika-9.5.8-dist \
  /nix/store/qvanys1f1nyamqfy7352lmylnql0pxy9-python3.12-aiofile-3.8.6 \
  /nix/store/vzk3c20jpkdz2hmzd4ig5d8jcfk2n2gl-python3.12-aiofile-3.8.6-dist \
  /nix/store/nyw1r5yw2xvsbdridgq5flsiiwc6xqdj-python3.12-aiomisc-17.9.9 \
  /nix/store/b8fkyrssc2jrh3yj4mlz1iwm9n16w3pd-python3.12-aiomisc-pytest-1.3.4 \
  /nix/store/l4m73s0n12af5s4clzq1kl6fna39ic19-python3.12-aiomisc-pytest-1.3.4-dist \
  /nix/store/dqbhdr8x147fj56izzmgcpvjsynvdf8i-python3.12-aiomisc-17.9.9-dist \
  /nix/store/ps9yqbvwjiqdfn7g2ja1x5wav6p0js9k-python3.12-aiormq-6.8.1 \
  /nix/store/q3lgpk16qy28x84bz8lwkngdm8p1mlcm-python3.12-aiormq-6.8.1-dist \
  /nix/store/vzpj4pm7wf8rm0f67lvpv2ijfbprqg2p-python3.12-caio-0.9.22 \
  /nix/store/kbazxa4q434cz3irii34c444agb5rllb-python3.12-caio-0.9.22-dist \
  /nix/store/w3rr728cb52bsbzfvw797ahqvlpqlr1b-python3.12-niquests-3.15.2 \
  /nix/store/31saki44msaj3p2cgkcdjci1zv47qcz4-python3.12-niquests-3.15.2-dist \
  /nix/store/450b19zba1r6m01ag2hrgj75rz4ff63w-python3.12-nonbloat-db-0.1.4 \
  /nix/store/8wq3rmdm11fcnd95253h9871kx3bc5sz-python3.12-nonbloat-db-0.1.4-dist \
  /nix/store/6lnifdq16xy92kc5vqbzkisgmmv9s7an-python3.12-urllib3-future-2.14.907 \
  /nix/store/wll7c4mb54xnjrzlwpyny3bn7msypgbr-python3.12-urllib3-future-2.14.907-dist \
  /nix/store/z6di8z3w2avgsqq1n4nyjkknw3mpnlsy-python3.12-velbus-aio-2025.11.0 \
  /nix/store/1qybwkrlq4jxlvnahkrlpp1350vnhi1v-python3.12-velbus-aio-2025.11.0-dist \
  /nix/store/migxb6vpz08vj1xd3738rdk92npnzm9g-python3.13-aio-pika-9.5.8 \
  /nix/store/yf83wjrfa0b346w0md17436vnv38m59z-python3.13-aio-pika-9.5.8-dist \
  /nix/store/jdwmg3fx11kq8jg4mi1vf4lcmi2yh5ha-python3.13-aiofile-3.8.6 \
  /nix/store/szvd2gb3lp4g4cys3gcvhfq889lqfz6k-python3.13-aiofile-3.8.6-dist \
  /nix/store/v3qfmymi0vrzwrdchlarbp1mgirfr73y-python3.13-aiomisc-17.9.9 \
  /nix/store/k89czfxz6szkmia98bxa41zqyfrk7l1n-python3.13-aiomisc-pytest-1.3.4 \
  /nix/store/nnzwmsw49r63pwzg4na8n6rg80r0h0pb-python3.13-aiomisc-pytest-1.3.4-dist \
  /nix/store/3rrqiv07gxdfrzcr9dj949xj048z4gi1-python3.13-aiomisc-17.9.9-dist \
  /nix/store/6m9j08pi46bhldhcq628126k1i30lqw0-python3.13-aiormq-6.8.1 \
  /nix/store/xp9j88a5gjxk94gb12qdq69z62w2z27h-python3.13-aiormq-6.8.1-dist \
  /nix/store/0j5rz0x9mdhixpcn8il1kllmxvyd77jx-python3.13-caio-0.9.22 \
  /nix/store/9aw5p4zz4ivna1hk7d73qlvggifhlzss-python3.13-caio-0.9.22-dist \
  /nix/store/66nvpg8l1ih77nbxnfvygkbicgjm07bl-python3.13-niquests-3.15.2 \
  /nix/store/5mah1nfsybf0sm4x5p1z0ic9dlvd79dz-python3.13-niquests-3.15.2-dist \
  /nix/store/vchnxlybv9zjc2jkxi3g17cgmdnlfl2b-python3.13-nonbloat-db-0.1.4 \
  /nix/store/cy7mww6qnkz895npk2v9v23h4zjblq0z-python3.13-nonbloat-db-0.1.4-dist \
  /nix/store/6yqcw7cwlqf0fy0wn59030mc42b06s79-python3.13-urllib3-future-2.14.907 \
  /nix/store/9bsrfvb1mp2a398vhza5if8qg53aq6br-python3.13-urllib3-future-2.14.907-dist \
  /nix/store/5mxr2cyyqh57sd48qa22jadran34nxxw-python3.13-velbus-aio-2025.11.0 \
  /nix/store/ssjkylkhs8l7qd46gq8lp8n9c6jifrjk-python3.13-velbus-aio-2025.11.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464022-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/96r38rm0q2wrllqq7s83w7n9g207lhna-python3.12-aio-pika-9.5.8 \
  /nix/store/i5nrw6lca6zly8v5i9b29i84ja51hqd9-python3.12-aio-pika-9.5.8-dist \
  /nix/store/ycd3gnpx5jsmkvqp0lb5fi8zj80ivsa4-python3.12-aiofile-3.8.6 \
  /nix/store/zpgxwibbhx0b47jk2kqn8y66ryabfvj6-python3.12-aiofile-3.8.6-dist \
  /nix/store/6abph6c86alw3lmxnb5z1p6dbb9diafi-python3.12-aiomisc-pytest-1.3.4 \
  /nix/store/h6ghclfvgnhh506lslrkf2jw3lw3kaiq-python3.12-aiomisc-pytest-1.3.4-dist \
  /nix/store/y7cybpb7zgzypfyc8agcklhry2h4m8hs-python3.12-aiomisc-17.9.9 \
  /nix/store/c8b6zrkk1rcghwd2q5i973mzwb6asil8-python3.12-aiomisc-17.9.9-dist \
  /nix/store/4l4fvbsyx0pslbnkklrpz82p7rjjgf0s-python3.12-aiormq-6.8.1 \
  /nix/store/6jpzs9hbmrqff7xx6f98psw9mh0kvclb-python3.12-aiormq-6.8.1-dist \
  /nix/store/mz69cd6x02iqvr2kcnhc9xwj86fq2d3b-python3.12-caio-0.9.22 \
  /nix/store/fdqamp1sypvhjilzpampxhk2hlfzv3kf-python3.12-caio-0.9.22-dist \
  /nix/store/hb7k60qmf6by7mmc8s4blqflf2ksk4cz-python3.12-nonbloat-db-0.1.4 \
  /nix/store/bg9xr0byyqh62455w5h44jkhf0sv7nf0-python3.12-nonbloat-db-0.1.4-dist \
  /nix/store/1glpkzlr1f2h50crndxgn78rnd5xlfh0-python3.12-velbus-aio-2025.11.0 \
  /nix/store/fz7kvpvbr3j26jlvi4a818yl8h60b40s-python3.12-velbus-aio-2025.11.0-dist \
  /nix/store/zpbrvvz7r2aq566nm9pcad9cxm88w5wd-python3.13-aio-pika-9.5.8 \
  /nix/store/5flglv3bhznz5iz0iw34gdfavkphixmv-python3.13-aio-pika-9.5.8-dist \
  /nix/store/zf1247aic90392jq7sr3w3a6y2mf3hkh-python3.13-aiofile-3.8.6 \
  /nix/store/7yb1rza58hsl3sd6zbvc06xxm4v6jxab-python3.13-aiofile-3.8.6-dist \
  /nix/store/ds161w1y1fzkjg8x0kj9j8888pq9f47l-python3.13-aiomisc-pytest-1.3.4 \
  /nix/store/v9kqs9lqsynf3a4yaf7hx9y5d8ylmgdd-python3.13-aiomisc-pytest-1.3.4-dist \
  /nix/store/7al6n7bwxq0f2jay59rbyqyc0cbplalp-python3.13-aiomisc-17.9.9 \
  /nix/store/b8q5kjm1k5vmnp34kd7z1zkkbvbw3ira-python3.13-aiomisc-17.9.9-dist \
  /nix/store/22qbkjyvs7w9m293z2qvqlf2p6ib2rgl-python3.13-aiormq-6.8.1 \
  /nix/store/8spyvgpg1skpl4qp25jphlzfd01pgc6y-python3.13-aiormq-6.8.1-dist \
  /nix/store/jskzlg00djk91l79cm4h5y4v5ipkkzsx-python3.13-caio-0.9.22 \
  /nix/store/5p84fm4h6s7fca0vgr75qvk10lr6whw9-python3.13-caio-0.9.22-dist \
  /nix/store/49w4azqqi0j8rpw35s9waqlqj6wvh993-python3.13-nonbloat-db-0.1.4 \
  /nix/store/v92q3yzlg5n9akfiyfc0v6y1y7qdvqh6-python3.13-nonbloat-db-0.1.4-dist \
  /nix/store/4m04370bhhwl6ykz40crm1wzx6q2zmqr-python3.13-velbus-aio-2025.11.0 \
  /nix/store/cj0s8sc5kcynb78dild9a61l6bc3izqy-python3.13-velbus-aio-2025.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464022-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nn27kiikfj6s5xpziwp3zy0h7liksq0j-python3.12-aio-pika-9.5.8 \
  /nix/store/gp2bznmp0i00lm6i0r278fj48sds9svp-python3.12-aio-pika-9.5.8-dist \
  /nix/store/3f7gf1w32mzxpnwamaxw882clmfcm3wm-python3.12-aiofile-3.8.6 \
  /nix/store/2vnsvjws5zzl9nz1h15a9crgfc6dz2v5-python3.12-aiofile-3.8.6-dist \
  /nix/store/yrir1hl8a740dib08j1sb2g1vnawg9mn-python3.12-aiomisc-17.9.9 \
  /nix/store/q2b87l55zf4sfa69lcvaxiw2fmwmy2s8-python3.12-aiomisc-pytest-1.3.4 \
  /nix/store/df66gc5q73bkrpny5piz2wnid1g7k545-python3.12-aiomisc-pytest-1.3.4-dist \
  /nix/store/xjx6dmwjby1adpgqgmcvnq8nwzapvhi3-python3.12-aiomisc-17.9.9-dist \
  /nix/store/7gsxmjxlp5yjzbagv45drbvhiaji7ai9-python3.12-aiormq-6.8.1 \
  /nix/store/n8dviaaqh9x8s2i0wpafzbwqr849mr0n-python3.12-aiormq-6.8.1-dist \
  /nix/store/nlm7y4i1dxg9aw5vdwypp2pkw831g9wp-python3.12-caio-0.9.22 \
  /nix/store/ynwdb3k1gk0s9a1c1p7jcpr0ibkmlmhs-python3.12-caio-0.9.22-dist \
  /nix/store/5gciicxswbi5k7vv3bgqilc0xdkq969a-python3.12-nonbloat-db-0.1.4 \
  /nix/store/ard14nbvhw5ddjsd8yq5a3lgyyiby52f-python3.12-nonbloat-db-0.1.4-dist \
  /nix/store/6mggfvg96843nr5xs51vpdm8kin26msz-python3.12-velbus-aio-2025.11.0 \
  /nix/store/lbw2fx52jyakxv20zz3j06hn7h97wy8m-python3.12-velbus-aio-2025.11.0-dist \
  /nix/store/ssqs08l7qkzcc4rmpcs7gx8x12qdy7s0-python3.13-aio-pika-9.5.8 \
  /nix/store/w4axmg5z4pf5mcxf7z21jjrya725d8kf-python3.13-aio-pika-9.5.8-dist \
  /nix/store/mb83ysyd4f5vzbdx6xbs97x36n1k6vd3-python3.13-aiofile-3.8.6 \
  /nix/store/fiy63n4qn2n30321mjhif39s8c5rwfsi-python3.13-aiofile-3.8.6-dist \
  /nix/store/qc16hiwghxx0jymm8ywxc1hc2hybrxkw-python3.13-aiomisc-17.9.9 \
  /nix/store/agscgax48b29df9vhh21s7zfyjfvmq7r-python3.13-aiomisc-pytest-1.3.4 \
  /nix/store/i3r60m3c9i4ykny4salwnjxab3b6nf28-python3.13-aiomisc-pytest-1.3.4-dist \
  /nix/store/sgni89g7ncgjyasashkjh8c6vfmbk4l3-python3.13-aiomisc-17.9.9-dist \
  /nix/store/j0w232bccyvja4iazhc9zml4snwdbink-python3.13-aiormq-6.8.1 \
  /nix/store/bklwvbcrrrl0gv1hiqk6hfkagdqxxakr-python3.13-aiormq-6.8.1-dist \
  /nix/store/b7k2hcswmj1pgcihpq0lkn4yq7sgan6i-python3.13-caio-0.9.22 \
  /nix/store/pj58qh4snq02d9k4g9a5qilm72v1384g-python3.13-caio-0.9.22-dist \
  /nix/store/40ms6b36b1sf7gs54hzxz57vnag45h5i-python3.13-nonbloat-db-0.1.4 \
  /nix/store/g9h55bpggcvyp3v1wz52xzvvz12rhwx3-python3.13-nonbloat-db-0.1.4-dist \
  /nix/store/9pwq49nv82cfps30ihgvma52nknf8ql0-python3.13-velbus-aio-2025.11.0 \
  /nix/store/jwgrbm1dhbwjpbs1za3sw3qkdbdfadrb-python3.13-velbus-aio-2025.11.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- home-assistant-component-tests.velbus
- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.niquests
- python312Packages.niquests.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.urllib3-future
- python312Packages.urllib3-future.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist

---
### `aarch64-linux`

  :white_check_mark: 41 packages built:

- home-assistant-component-tests.velbus
- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.niquests
- python312Packages.niquests.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.urllib3-future
- python312Packages.urllib3-future.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 32 packages built:

- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 32 packages built:

- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiofile
- python312Packages.aiofile.dist
- python312Packages.aiomisc
- python312Packages.aiomisc-pytest
- python312Packages.aiomisc-pytest.dist
- python312Packages.aiomisc.dist
- python312Packages.aiormq
- python312Packages.aiormq.dist
- python312Packages.caio
- python312Packages.caio.dist
- python312Packages.nonbloat-db
- python312Packages.nonbloat-db.dist
- python312Packages.velbus-aio
- python312Packages.velbus-aio.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiofile
- python313Packages.aiofile.dist
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc-pytest.dist
- python313Packages.aiomisc.dist
- python313Packages.aiormq
- python313Packages.aiormq.dist
- python313Packages.caio
- python313Packages.caio.dist
- python313Packages.nonbloat-db
- python313Packages.nonbloat-db.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
