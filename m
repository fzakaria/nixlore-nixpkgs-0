From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-ai-generativelanguage: 0.10.0 -> 0.12.0
Date: Thu, 11 Jun 2026 08:15:42 +0000
Message-ID: <530626.c4678557330@nixpkgs.nixlore.dev>
In-Reply-To: <530626@nixpkgs.nixlore.dev>
References: <530626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530626#issuecomment-4678557330
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530626`
Commit: [`b0d4ef7b4f7a653c62ec43beae77b899c960c352`](https://github.com/NixOS/nixpkgs/commit/b0d4ef7b4f7a653c62ec43beae77b899c960c352) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0d4ef7b4f7a653c62ec43beae77b899c960c352..pull/530626/head))
Merge: [`b614663c8d6af071515b5f2cc740ff2faadf11bd`](https://github.com/NixOS/nixpkgs/commit/b614663c8d6af071515b5f2cc740ff2faadf11bd)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27331674849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c7s370hyd98n73iic2nmx20i1klr4hjc-aider-chat-help-0.86.1 \
  /nix/store/bjp5fcc0v9gh8phlkjyh0782js52nsi5-python3.13-shiny-1.5.1-dist \
  /nix/store/v3ylk3yhr84vb23pv8cmgnqcc8bv2iwk-aider-chat-bedrock-0.86.1 \
  /nix/store/52jnkzd8pl27fdnwya6y32hxcd2i7caw-python3.13-great-tables-0.21.0-dist \
  /nix/store/7d2njpj0pzsfl7vdd1mq4klv539x7490-python3.14-flyingsquid-0.0.0a0-dist \
  /nix/store/xbl7gsvpx8jmy8zs23z76xayk9cnnmfm-python3.14-instructor-1.15.1-dist \
  /nix/store/k7jvs255vq7qs3x7nl4nqdahi3a6v709-python3.13-shiny-1.5.1 \
  /nix/store/zb9vzmbkf2d7zn2ajl36dsppaa87bjzm-gpt-cli-0.4.3 \
  /nix/store/pllyy6xyhjhbcz6m9rj3w85a5nq0phbw-aider-chat-bedrock-0.86.1-dist \
  /nix/store/gc9mj4ypfs4dzbxqydvjw1lxaf7mf02i-python3.13-home-assistant-datasets-0.3.0 \
  /nix/store/dfvbn16fq259hai2wmbc1mgcja9bjn0n-aider-chat-playwright-0.86.1 \
  /nix/store/2pcyzfnd7w0yf2sr90l3nsn7kffj2mwg-aider-chat-0.86.1-dist \
  /nix/store/s6mvj552vj48lhv7xk0kf2s62gkv3ja6-python3.14-shiny-1.5.1-dist \
  /nix/store/770vhvfk79bq0q5qylr1aahifqqjd2xw-python3.14-crewai-1.14.4-dist \
  /nix/store/62d87563j2vrabbdx7fspfc7knfv52g8-python3.13-llama-index-vector-stores-google-0.5.0-dist \
  /nix/store/a3cli665qkm1kjb2bjvfni75fbrnid78-python3.13-google-generativeai-0.8.6-dist \
  /nix/store/l8f3h6kmkn1v0hbmxxrw8n8xinv1kvkd-python3.14-home-assistant-datasets-0.3.0-dist \
  /nix/store/q9r3q2ifhrwyp84dhl3afsqx7v1znsr9-python3.13-flyingsquid-0.0.0a0 \
  /nix/store/8qn90mxazb9qdzc2wmnfn3f3nd3kynj2-python3.14-shiny-1.5.1 \
  /nix/store/nd8is7a9l7c9wfc28ndmnnk0hys16zm2-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/m2dl2wzr4h2v5r8yxgzycjqq542h7mj6-python3.14-great-tables-0.21.0-dist \
  /nix/store/pgkv7a0dbkm8fg4br1lc46b4f66yzkps-python3.13-pgmpy-1.1.2-dist \
  /nix/store/x83imbncak206g4savi2lbm00y96f9zl-python3.13-instructor-1.15.1 \
  /nix/store/5cka3c05wcnwk3k39v1v35rx43yj5j2s-python3.13-llama-index-vector-stores-google-0.5.0 \
  /nix/store/4qr7c0h5sflbac3f9nh5z599kzidh0yp-python3.13-google-generativeai-0.8.6 \
  /nix/store/i207371647qyk96ajqm7drz2nz9am3h6-aider-chat-browser-0.86.1 \
  /nix/store/2kmwkwkm6gvxy4bdkkr3qpf5l98cj4n0-python3.13-great-tables-0.21.0 \
  /nix/store/fxd8q8wikn8rzg2c4w7lqyvrgcdviqhb-python3.14-instructor-1.15.1 \
  /nix/store/sqxd78g0090psaki4s9n933km99kll1s-python3.14-crewai-1.14.4 \
  /nix/store/2jrywxk0fakdb4cl1wd8xyxpx30x2ywr-python3.13-google-ai-generativelanguage-0.12.0 \
  /nix/store/a4wnqx0fdnfjd1pln8v8j8zjrcdn99g2-python3.14-google-generativeai-0.8.6 \
  /nix/store/ysn9vngmksczaj15n15vb4sjywhpcr4i-aider-chat-browser-0.86.1-dist \
  /nix/store/pg9mm4wwg9g33gc0vpwm5f42yg7alywa-gpt-cli-0.4.3-dist \
  /nix/store/kf7vmszn43130pw95vd65y7m87yi9l12-python3.14-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/228zvc9qqcn0cpa5n8ajfysll88qd5z9-python3.14-google-generativeai-0.8.6-dist \
  /nix/store/6xr2582vpddgiw54a2ffmzbgy77al5ws-python3.13-pgmpy-1.1.2 \
  /nix/store/l0jl5y51i373ccb4fj3y3pfyjavkj6ar-python3.13-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/ss3w2mmx8cz78p8w9kgj6k3yy1qix22y-aider-chat-help-0.86.1-dist \
  /nix/store/ysjh1xs6hjcrjk7zd9a4ndndblgzsi12-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/z1bfh5z5qc9yi9w3yvidr4cwachyhch3-python3.13-crewai-1.14.4 \
  /nix/store/ghy8ajfk1m9k51iyar6si2hlsmkqblp9-python3.14-google-ai-generativelanguage-0.12.0 \
  /nix/store/w6l6snnav5c7i2gmqsmdja06xfqc6abb-python3.13-crewai-1.14.4-dist \
  /nix/store/whx8qj1ib20jl9blgl3dzsflxj5pg735-python3.13-flyingsquid-0.0.0a0-dist \
  /nix/store/sv7pgsb4a6ba7652gn6s1rfypb1pflnp-python3.13-instructor-1.15.1-dist \
  /nix/store/p44fbj8775l7bdmx7lpckkvmdzypkpqc-python3.14-flyingsquid-0.0.0a0 \
  /nix/store/23a8mf3ixfxl9icpycn7r95liim85193-aider-chat-playwright-0.86.1-dist \
  /nix/store/lnbxw04dnk0a6i8k8ix0jpfjh92wyqaf-python3.14-pgmpy-1.1.2-dist \
  /nix/store/x90f4qm4kcmib37kdvsmrxk8c0aq72rz-python3.14-great-tables-0.21.0 \
  /nix/store/n0gpkn3dsrshacg43mnlasbqhrkkypxf-python3.14-pgmpy-1.1.2 \
  /nix/store/0ydnjnmwkh48slw5l7sl7y5gikzcdlb0-python3.13-home-assistant-datasets-0.3.0-dist \
  /nix/store/ms34nj93l6wdnx99xnd1rmjxsxgpncnj-aider-chat-0.86.1 \
  /nix/store/qdf2ks6fw9bm7npxm9a92hwam4rzy2mh-python3.14-home-assistant-datasets-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4g3s1i4w5qica8rw9wyjzxykk7mg71lc-python3.13-great-tables-0.21.0 \
  /nix/store/y0z5q6f60lx6xr2gbvfvxlpv6bk83rp2-python3.14-pgmpy-1.1.2-dist \
  /nix/store/v5zlwfsfjmzzssfdb50c48vdqyic1sq2-python3.14-great-tables-0.21.0 \
  /nix/store/0y5spa8ivhr76pvhvgbwz8f8ncmm24ha-python3.13-great-tables-0.21.0-dist \
  /nix/store/knxiyscjawpy37slhvfm5fxv8i6vjqvf-python3.14-shiny-1.5.1 \
  /nix/store/agphn1azxpj9aaisj1qx8d7jvgilp92p-gpt-cli-0.4.3-dist \
  /nix/store/9bi48i179rgw8kcdlf8jn6rbfd8a0xpc-python3.13-shiny-1.5.1 \
  /nix/store/7gs2k0p68dcbk1acrxvmfv65jagln6zy-aider-chat-playwright-0.86.1-dist \
  /nix/store/0ipyphz0hwi8ny46zarhrp3s9iw34hrc-python3.13-instructor-1.15.1 \
  /nix/store/b6yf3qyam718d3x5gzlripqgm41wai52-python3.14-home-assistant-datasets-0.3.0-dist \
  /nix/store/cxwz9kp0i2d0y6igf62hzgc0sn11yx8f-python3.13-llama-index-vector-stores-google-0.5.0-dist \
  /nix/store/366wn8i6kmig0s35zn2v8pglf4ll0fc4-python3.14-shiny-1.5.1-dist \
  /nix/store/sgaahxc8ch0csalbzpi2i4skizgz1pvn-python3.13-llama-index-vector-stores-google-0.5.0 \
  /nix/store/708i3c7n5dp3jwlhwcwim9aghm9liv5m-python3.14-google-generativeai-0.8.6-dist \
  /nix/store/hjrp4p5ndlx2a5v2zyn7i9800437l6f7-python3.13-crewai-1.14.4 \
  /nix/store/qrwjhnwydjksh3awzw18rclsad3dwpm2-python3.14-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/fkngn5464cxyc5fs5inax69860zlkls5-python3.13-shiny-1.5.1-dist \
  /nix/store/6mi531qg9p5mmiip5zxam4c6vq6dnffc-python3.14-home-assistant-datasets-0.3.0 \
  /nix/store/97wlrc0q1afa1p3lcxizqag4hxdql5i5-python3.14-crewai-1.14.4 \
  /nix/store/b606cipm38f7a9kgxgkxgz9h7aqjvpkc-python3.14-flyingsquid-0.0.0a0-dist \
  /nix/store/nh5z7zkdajcgdkj5bcnqlsq12ik6qa0f-python3.13-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/ziji4xqg9pgm3yb5smb4gi7ss52ff5i6-aider-chat-help-0.86.1 \
  /nix/store/1lzgg9c5slpks3k83knjcdrdy3r4vl71-aider-chat-help-0.86.1-dist \
  /nix/store/15m652m0ngqmmgf5i38qaylm5x0c9xs1-python3.13-google-ai-generativelanguage-0.12.0 \
  /nix/store/6lls1iaq4kq9z0pk7bwcbkj9ny2831mc-aider-chat-playwright-0.86.1 \
  /nix/store/d1kifsm6pv5bvs8si5z4kd2vw4ik34va-python3.14-instructor-1.15.1-dist \
  /nix/store/3pjripazfnda88hslq10z5a0pkrgx2k8-gpt-cli-0.4.3 \
  /nix/store/syfl7h9zpc3sf9xspvy9b0df9df2pgaw-python3.13-flyingsquid-0.0.0a0-dist \
  /nix/store/kng395iyj3v4vbwv2h0ydcda2da4rxx9-python3.13-instructor-1.15.1-dist \
  /nix/store/bc5rk6bdlcdfkn6lxiw2zswjrkj0rbql-aider-chat-playwright-browser-help-bedrock-0.86.1-dist \
  /nix/store/5pi5jx1jw99z6fhjdb07x07vvh3r8gl6-python3.13-home-assistant-datasets-0.3.0-dist \
  /nix/store/66fadhhzd0bhkdzvbw61qx2fgxkb7z20-aider-chat-browser-0.86.1 \
  /nix/store/hbmw3w8a79rd2b464fa448bhkq9gdif7-python3.14-flyingsquid-0.0.0a0 \
  /nix/store/ialbpkmj515jj73hv9aik0bric6md5yp-python3.13-pgmpy-1.1.2-dist \
  /nix/store/kbdpajlfm52hn4w731lkjyhkrvp0b08f-aider-chat-bedrock-0.86.1 \
  /nix/store/viy35iig6mxq96gfj1p256pc5y7bwy5s-python3.14-pgmpy-1.1.2 \
  /nix/store/5j8r0sm2bf0k9pdn7w2vz741mf0708mn-python3.14-instructor-1.15.1 \
  /nix/store/21f4wffn49q514my2d0nb0ysaw2b1xx6-python3.13-flyingsquid-0.0.0a0 \
  /nix/store/76l6mgk1nmi1898vax9s309nlkkwanlb-python3.14-google-ai-generativelanguage-0.12.0 \
  /nix/store/5ijiisnn2r3jb2p48wxq52pyqqhzk55i-python3.14-crewai-1.14.4-dist \
  /nix/store/3slbkmdnphcrzzjcs6k88hkfzyzn6lyl-aider-chat-playwright-browser-help-bedrock-0.86.1 \
  /nix/store/idk59svky8h6bzaqgnabdp8sxpyi5vbk-python3.13-google-generativeai-0.8.6-dist \
  /nix/store/39802w834r9v9zvg3zdvzdyhwa3y238z-python3.13-home-assistant-datasets-0.3.0 \
  /nix/store/1hd7gv231gml4c7h2vb62r4n52f6xa1p-python3.13-google-generativeai-0.8.6 \
  /nix/store/ircbf8dfmrjsixd2f4q1nw5213360xqa-python3.14-google-generativeai-0.8.6 \
  /nix/store/7bk4ssjr13hd300vsqxgkn6qf0r9lrfv-aider-chat-0.86.1 \
  /nix/store/dz0a4i30nmaxrz2m8p6c620siir9l8al-python3.13-crewai-1.14.4-dist \
  /nix/store/zjsbrwsr06id75cya4b86sqipd991fm9-aider-chat-browser-0.86.1-dist \
  /nix/store/xjgszn5kkr8y3zzn2cr0qm20dmx1x3a1-aider-chat-bedrock-0.86.1-dist \
  /nix/store/4zzkcwq5azi820r2p4r9hf1z5s68fiaj-aider-chat-0.86.1-dist \
  /nix/store/qfdh0wh64yf8w1n66715byigj1p6hlgb-python3.14-great-tables-0.21.0-dist \
  /nix/store/4i4zgjkaxvlsp0wsirv4ay0j2k7kjai8-python3.13-pgmpy-1.1.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bgqj9z2dwrmy2axalpp76zj5vc631rsa-python3.13-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/yvrv68r6b568nk44b2fm3riy86k3xc34-python3.14-home-assistant-datasets-0.3.0-dist \
  /nix/store/fjm4k958136id9saa2j9pzqgzw5dcrhh-python3.14-instructor-1.15.1 \
  /nix/store/dh7ylawn3y0wx76b6h3vrbhsiwpn9a8h-python3.13-home-assistant-datasets-0.3.0-dist \
  /nix/store/dcyk4fwbkz4xl1w1nbs1jl6sk8srwa5r-python3.14-instructor-1.15.1-dist \
  /nix/store/ngw5am3kb446jkvi9pvgvrklzh4di97k-python3.13-instructor-1.15.1 \
  /nix/store/fckgh6lvly6i0y7slc53qhnvpv62ixgc-python3.14-home-assistant-datasets-0.3.0 \
  /nix/store/h4z2qjxmc87qyplwjvwscb59hdgwkxih-python3.13-instructor-1.15.1-dist \
  /nix/store/dngf4yr220qkr847fxbfj0432663qfnn-python3.13-google-generativeai-0.8.6-dist \
  /nix/store/yc4y8dcs4y8myi9qw2w9lxf6phz3353g-python3.14-google-generativeai-0.8.6 \
  /nix/store/wci34jwjsgpfzciaidc5ama2yic9aq3a-python3.13-home-assistant-datasets-0.3.0 \
  /nix/store/l8nsps9hzzqpck0qv06jkia8syhvz95c-python3.14-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/x073iykxy8ylqajqra9d7njmhf3fqv47-python3.13-google-ai-generativelanguage-0.12.0 \
  /nix/store/ci64av9632axxj8dkswgnx79f9lbyr9x-python3.13-google-generativeai-0.8.6 \
  /nix/store/xmdfn213bgmfd4dd52ika9lmnwhi39f0-python3.14-google-ai-generativelanguage-0.12.0 \
  /nix/store/8dlnfbqp8zrr6133g4sq9axbjb75zi0r-python3.14-google-generativeai-0.8.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zk47hl8y6r0za1yi73l9rl2nimv0z93w-python3.13-shiny-1.5.1-dist \
  /nix/store/3vn41r1pa2ws5g3vlqdbwh51n7cysfwm-python3.14-flyingsquid-0.0.0a0-dist \
  /nix/store/as2kdddwzjvapr3sdrgwlcn7k3hhdmi5-aider-chat-browser-0.86.1-dist \
  /nix/store/6zdc4l2ylxdrq0gzxbaz6li7v146ya26-aider-chat-0.86.1 \
  /nix/store/cdrk2p7njclphm7jrxfg5i9ahrcklpxz-python3.13-google-ai-generativelanguage-0.12.0 \
  /nix/store/91gq5pgi1p8cqhgwxds49bn7nd47v33k-python3.13-llama-index-vector-stores-google-0.5.0-dist \
  /nix/store/xikg8v8k05xa978l4x4agmnm0907z6l6-python3.14-instructor-1.15.1 \
  /nix/store/hgp8i1nl834va0rizxgwshsjrbm0ib9d-aider-chat-0.86.1-dist \
  /nix/store/x7jfjk3zxnqi2yjlpk0bjxwv4pnhgsd0-python3.14-google-ai-generativelanguage-0.12.0 \
  /nix/store/f1m7a1n5zavb6jqlhjh0ap8n4gxid59b-python3.14-shiny-1.5.1 \
  /nix/store/zdw32cgn0w0dqcpg85h19ywz1cppkxy0-python3.14-pgmpy-1.1.2 \
  /nix/store/z3rq55w4ih61rwzc6x80i11rp8jxw2zl-python3.13-google-generativeai-0.8.6 \
  /nix/store/wckmkz7317wb2i5zs2div1226lbas5k4-python3.14-great-tables-0.21.0 \
  /nix/store/y1y7mzjyv4i2k74wpiavhjkfd4lq7vwn-python3.13-flyingsquid-0.0.0a0-dist \
  /nix/store/2v0z1c2n7slcgpl2cf9fcx3ysbbhi0x4-python3.13-pgmpy-1.1.2-dist \
  /nix/store/g0c6v26kfa5xr8xmq9hfzdih09zypxxg-python3.13-instructor-1.15.1-dist \
  /nix/store/325p2b2arp3jfigfvp4d6xrz3yqz4l43-python3.13-llama-index-vector-stores-google-0.5.0 \
  /nix/store/k194yx9gb5sclwp5i7blkhkkb369smr8-python3.13-google-generativeai-0.8.6-dist \
  /nix/store/qcvpf98ns8sqzamg2h0r59phc3mn9rcq-python3.14-great-tables-0.21.0-dist \
  /nix/store/p1a4ylmyqlqhxkmwi1c0m8n2as79f6g8-python3.13-great-tables-0.21.0 \
  /nix/store/wms5h0n6zax7z3mjabrdbsbz0d26cr03-python3.14-home-assistant-datasets-0.3.0 \
  /nix/store/9g1c0m2rblppykslbkwfi15h52vw77h0-python3.13-instructor-1.15.1 \
  /nix/store/sl28zrdfys2x9lcaiq2irmxlasd25bl0-aider-chat-playwright-0.86.1-dist \
  /nix/store/0sk3qvfffw3m7frsm3rwi115pa7rb7x9-python3.14-home-assistant-datasets-0.3.0-dist \
  /nix/store/0miim96rhpnv8xr5iy4xpljw5qdkllbj-gpt-cli-0.4.3-dist \
  /nix/store/0n4p437vsbai8my5h6vfja0vvp94lkrv-python3.13-flyingsquid-0.0.0a0 \
  /nix/store/qn4jgk6jq0mvx25wlyc6lf9s7h2xx7zk-python3.13-home-assistant-datasets-0.3.0-dist \
  /nix/store/yyldf6pbh9rkr87s433q8agdiy90qglj-aider-chat-browser-0.86.1 \
  /nix/store/sbslivzzi3zmhlld5g7q804463917j5q-python3.14-instructor-1.15.1-dist \
  /nix/store/2vpchm0qymydwaschw0p2qlz8zz127vp-gpt-cli-0.4.3 \
  /nix/store/ia82qhzaiyj55x179h9i77gbsmx5ipxr-python3.14-shiny-1.5.1-dist \
  /nix/store/44cdg140w2mj0h7rpmz6663558bwpgss-aider-chat-bedrock-0.86.1-dist \
  /nix/store/srq1x6f6y3cada3qk3ivamkmdz77np8p-python3.13-shiny-1.5.1 \
  /nix/store/13hbn9fmdwqzhgv3synjf9qah17nvkf8-python3.13-pgmpy-1.1.2 \
  /nix/store/24k975n1nh0abp7d3anir3lg3m8sbd08-aider-chat-playwright-0.86.1 \
  /nix/store/1w1vnfvsv9l1yjid4kx5s40qrbqxyvq0-python3.13-home-assistant-datasets-0.3.0 \
  /nix/store/1di9w80rplf3r51w90ray00jm8pkjy7d-python3.14-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/n2m3mi18hd18cdsa3v8bw0ixm2acif67-python3.14-flyingsquid-0.0.0a0 \
  /nix/store/izz0kg2gajfd78acspfs82qh64czkif5-python3.14-google-generativeai-0.8.6 \
  /nix/store/bg9scrx4nd20lfwzwwfzvh3i39h566r7-python3.13-google-ai-generativelanguage-0.12.0-dist \
  /nix/store/z5540ih8zinf8zisyrjqds6acqgi5m1l-aider-chat-bedrock-0.86.1 \
  /nix/store/jxr95pl2vkddsmlc94pr1jxlq8bidcd9-python3.14-google-generativeai-0.8.6-dist \
  /nix/store/j02hh1v012m8sdivkfgg345v4kyhzlj1-python3.13-great-tables-0.21.0-dist \
  /nix/store/2b5cwxf1gjhxfc4vx6k4lhw5951kvwzl-python3.14-pgmpy-1.1.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- crewai (python313Packages.crewai)
- gpt-cli
- python313Packages.flyingsquid
- python313Packages.google-ai-generativelanguage
- python313Packages.google-generativeai
- python313Packages.great-tables
- python313Packages.home-assistant-datasets
- python313Packages.instructor
- python313Packages.llama-index-vector-stores-google
- python313Packages.pgmpy
- python313Packages.shiny
- python314Packages.crewai
- python314Packages.flyingsquid
- python314Packages.google-ai-generativelanguage
- python314Packages.google-generativeai
- python314Packages.great-tables
- python314Packages.home-assistant-datasets
- python314Packages.instructor
- python314Packages.pgmpy
- python314Packages.shiny

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- crewai (python313Packages.crewai)
- gpt-cli
- python313Packages.flyingsquid
- python313Packages.google-ai-generativelanguage
- python313Packages.google-generativeai
- python313Packages.great-tables
- python313Packages.home-assistant-datasets
- python313Packages.instructor
- python313Packages.llama-index-vector-stores-google
- python313Packages.pgmpy
- python313Packages.shiny
- python314Packages.crewai
- python314Packages.flyingsquid
- python314Packages.google-ai-generativelanguage
- python314Packages.google-generativeai
- python314Packages.great-tables
- python314Packages.home-assistant-datasets
- python314Packages.instructor
- python314Packages.pgmpy
- python314Packages.shiny

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.flyingsquid
- python313Packages.pgmpy
- python314Packages.flyingsquid
- python314Packages.pgmpy

  :white_check_mark: 8 packages built:

- python313Packages.google-ai-generativelanguage
- python313Packages.google-generativeai
- python313Packages.home-assistant-datasets
- python313Packages.instructor
- python314Packages.google-ai-generativelanguage
- python314Packages.google-generativeai
- python314Packages.home-assistant-datasets
- python314Packages.instructor

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- gpt-cli
- python313Packages.flyingsquid
- python313Packages.google-ai-generativelanguage
- python313Packages.google-generativeai
- python313Packages.great-tables
- python313Packages.home-assistant-datasets
- python313Packages.instructor
- python313Packages.llama-index-vector-stores-google
- python313Packages.pgmpy
- python313Packages.shiny
- python314Packages.flyingsquid
- python314Packages.google-ai-generativelanguage
- python314Packages.google-generativeai
- python314Packages.great-tables
- python314Packages.home-assistant-datasets
- python314Packages.instructor
- python314Packages.pgmpy
- python314Packages.shiny
