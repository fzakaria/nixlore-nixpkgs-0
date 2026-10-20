From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uncalled-for: 0.4.0 -> 0.4.1
Date: Tue, 20 Oct 2026 00:23:06 +0000
Message-ID: <575421.c6280342407@nixpkgs.nixlore.dev>
In-Reply-To: <575421@nixpkgs.nixlore.dev>
References: <575421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575421#issuecomment-6280342407
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575421`
Commit: [`a869e93dfba1a3479d0f0b8d78ec3afdf16f173a`](https://github.com/NixOS/nixpkgs/commit/a869e93dfba1a3479d0f0b8d78ec3afdf16f173a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a869e93dfba1a3479d0f0b8d78ec3afdf16f173a..pull/575421/head))
Merge: [`f52118e6e9d474178bc5501bac69ba4a0258c5dd`](https://github.com/NixOS/nixpkgs/commit/f52118e6e9d474178bc5501bac69ba4a0258c5dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39339080078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckmq27xaj4qqapdg3605yrchi5lhy60n-oterm-0.14.7-dist \
  /nix/store/rrn6x82fapg2rzmgih5jj7mz9bz3xfcf-python3.14-pylitterbot-2025.6.6-dist \
  /nix/store/354a0zrfjy757sxi25ryrdzql38m30ds-powerview-2026.2.1-dist \
  /nix/store/z3646nb70h5r3a36r08nxiw2ypx3vrmx-python3.13-pylitterbot-2025.6.6-dist \
  /nix/store/90bnvz81zq0xii431i61w804sbdqkfg2-python3.14-pydocket-0.25.2-dist \
  /nix/store/hq0wlj8klwipkd1ydqw1w5vgi040j44q-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/b9xxragv12grq5qipil1qcjf67hk2mfy-homeassistant-test-litterrobot-2026.10.2 \
  /nix/store/d0f6xcakd9cjs58ys97wvpccihbbqarw-python3.13-uncalled-for-0.4.1-dist \
  /nix/store/9r3q2ljd81mk3fy1wzkbk6sg1psq4w9p-python3.13-pydocket-0.25.2 \
  /nix/store/vd8r7l9shqi7mlclimbhnj6fb3ygyki2-music-assistant-2.10.6 \
  /nix/store/7a57ygv8hhpksnchklsyqa4hr4p7lckh-python3.14-pylitterbot-2025.6.6 \
  /nix/store/ygyymnz71cvgbmmc2qjimkb2dw6c70v4-python3.13-uncalled-for-0.4.1 \
  /nix/store/20diq4rr72n80vcdn6l4nr6hlis34viq-mcp-nixos-3.0.1 \
  /nix/store/gm9fsk59c7asgy1272j0f34pgr9q8ig4-oterm-0.14.7 \
  /nix/store/56p6iq1mb835qyj2sgr48cwi198d1ija-powerview-2026.2.1 \
  /nix/store/mf2xn8apyyj0av8vaiwvnb3jqvy37nlf-python3.13-fastmcp-3.4.7-dist \
  /nix/store/yxglw19dgq3sq710a2xnn27l44qg4zp5-python3.14-homeassistant-ai-ha_mcp_tools-8.6.0 \
  /nix/store/0j96vaf06mxz1x5jss45n3v87qv8n8vh-python3.13-pylitterbot-2025.6.6 \
  /nix/store/fc0v6ankvci897iq6cq0ksdl51dqck95-mcp-nixos-3.0.1-dist \
  /nix/store/90gr1gdbzw892nnigz745ir09khxg23h-python3.14-uncalled-for-0.4.1-dist \
  /nix/store/wmxi17bn8qm4qrvi097x494nxm2bgrc6-python3.14-ha-mcp-8.6.0 \
  /nix/store/5hc2429xbpnpcvfmsb3yn3b7c73avg90-python3.14-pydocket-0.25.2 \
  /nix/store/8584sywxi6q2z1cadakw536nqkp5mxa7-python3.14-uncalled-for-0.4.1 \
  /nix/store/wvzqpbgr1c15bsjjsskibrhrbfr15hpb-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/0zh3q16jnk2i9ilj3xbyp7451c6z5pzc-python3.14-fastmcp-3.4.7-dist \
  /nix/store/h7v76r99kva9ck5884km357yx0v5v6gi-pdf-mcp-1.21.0-dist \
  /nix/store/jkn4785cqml4y2idqrrh11msmgvp1bwx-python3.13-fastmcp-3.4.7 \
  /nix/store/vcwfm15f2gzsah1pr8546nj8x84iwmd2-python3.13-pydocket-0.25.2-dist \
  /nix/store/6rhd9s0rkpl9h2l6rg65agk62wflwrd8-python3.13-ha-mcp-8.6.0 \
  /nix/store/rpqsdwyxrynvfbxqqjs8cpmn8p8v1y9n-python3.14-fastmcp-3.4.7 \
  /nix/store/s9cdxr20mjci6p2v75sqzpdcndwdqfxz-music-assistant-2.10.6-dist \
  /nix/store/mllfh52nwkvpav836q34shki6bn25y4y-python3.13-ha-mcp-8.6.0-dist \
  /nix/store/q1mwxlrjhrqqqhc3pd48zprhdzmcfhqx-python3.14-ha-mcp-8.6.0 \
  /nix/store/blf428klyfpzwjfg2ksr3x2fjhzj3kw8-pdf-mcp-1.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/snbjh18cyrs8vf5cdgys1jd1bhbqxm3r-pdf-mcp-1.21.0 \
  /nix/store/9yak1j5m7phqmy1qrd01m827wjjwvavm-pdf-mcp-1.21.0-dist \
  /nix/store/065p5rns4y822l9vpjad8yifv5fzchmz-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/gna9m3crk01bgr93llhilfsfpi9wgqmz-python3.14-pydocket-0.25.2 \
  /nix/store/2jspcb9083h0n00icsqwn2x2byc7p89r-oterm-0.14.7-dist \
  /nix/store/ng2kaxvkf4wdr18igr0kfhaf061sl2xn-python3.13-ha-mcp-8.6.0-dist \
  /nix/store/kp77svm9a1yqvkh31qna2fj9p2p6w4v2-python3.14-pydocket-0.25.2-dist \
  /nix/store/iyns5d6fpwjlc8i047askqjdpwljf5ks-python3.14-uncalled-for-0.4.1 \
  /nix/store/j1xclaf5fpaw3k8f4nzg28jnzkdckrgw-python3.13-pylitterbot-2025.6.6 \
  /nix/store/wjvx8rnqbwcjh46mczsx29v94m818311-powerview-2026.2.1 \
  /nix/store/v2bmqszgzvfj1hnn4ysxrf2ldqyfmgm2-mcp-nixos-3.0.1 \
  /nix/store/6fq400gdrl473msz4bww4n704qi3bbrl-python3.14-pylitterbot-2025.6.6 \
  /nix/store/cmyn31pf5as86xh41pqsn7iyqylbnp1h-python3.14-pylitterbot-2025.6.6-dist \
  /nix/store/mxa78sry59a93j5q8f9vm5352fi71vad-music-assistant-2.10.6-dist \
  /nix/store/8gzb9myxf35mq4wv6h0dbhj0gxil6wg8-python3.13-pydocket-0.25.2-dist \
  /nix/store/b4snjs8xx85ljk8lp1v58nb0lfhmncbf-python3.14-ha-mcp-8.6.0 \
  /nix/store/1imiaypc9mig6w9rj0izwrzmprd0lnx8-python3.13-pylitterbot-2025.6.6-dist \
  /nix/store/wvsyrl469yhvgxpwxq5k4kxigqc37v63-python3.13-fastmcp-3.4.7-dist \
  /nix/store/kbwy5148zw1kskx6viz456cpkk742lc4-python3.13-uncalled-for-0.4.1 \
  /nix/store/km4hxnhndbqnmjchalcakgrxkaxny6iy-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/pskip9mpbdfm478q1lqr88jyapg6pkfh-python3.13-ha-mcp-8.6.0 \
  /nix/store/ym2l72s8dd3bc576pny2y5g96yvxh2md-python3.14-fastmcp-3.4.7 \
  /nix/store/abg86wddmgz82jgx9cxa5fybvfkb4w3r-python3.13-fastmcp-3.4.7 \
  /nix/store/cxvywyk8dj44mvqviw98gr2h7vnqypbm-music-assistant-2.10.6 \
  /nix/store/axysyxcg52qln2chj5w38xasp51ryjdn-powerview-2026.2.1-dist \
  /nix/store/qa3mpq9kacmpcrhcy7jhvan5j8a1dq8v-python3.14-homeassistant-ai-ha_mcp_tools-8.6.0 \
  /nix/store/8wj7cjwhb799pylk9nrm9lxiq1268gpr-python3.13-pydocket-0.25.2 \
  /nix/store/v9vx5yniyaq8gdyq7mlssj8l7776r6i7-python3.13-uncalled-for-0.4.1-dist \
  /nix/store/dq21kylas5gl751v6wymacrw3riyk4d0-mcp-nixos-3.0.1-dist \
  /nix/store/kq3z1piy1bfm1xh5ayff6n0jvqrx8rlh-python3.14-ha-mcp-8.6.0 \
  /nix/store/akwjs54bf7ficvvddb0wzscirah84y84-homeassistant-test-litterrobot-2026.10.2 \
  /nix/store/dcp0ikpvq8q8gdm29s7ysalqg5l0p4ri-python3.14-fastmcp-3.4.7-dist \
  /nix/store/2343f8xkq5cf21xdvbng4ifx1nngbs4x-oterm-0.14.7 \
  /nix/store/2954kmxm6bbr2ikk40fwpifqd3njk2qa-python3.14-uncalled-for-0.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nwc33ks73lxkihm73rsksm1ic3bm6alv-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/lliwhys4vsj9i317h2zssgn3y6nsxq0j-python3.14-pylitterbot-2025.6.6-dist \
  /nix/store/wfasw813mn354g1kz0jdxbi5r0cyn2sy-python3.13-fastmcp-3.4.7-dist \
  /nix/store/8fhrpa5nsrzv6575nmp2jika2hdc9ifd-python3.14-ha-mcp-8.6.0 \
  /nix/store/r1379khawj9d8bdhm2f5m0fpv95vyycx-python3.13-pydocket-0.25.2 \
  /nix/store/r1ijx7aris47fwhfdc3a0nl157hy3g5j-python3.13-uncalled-for-0.4.1 \
  /nix/store/68xwjylw9mxh82hr5q6spapgmkphlcw0-python3.13-uncalled-for-0.4.1-dist \
  /nix/store/xv7wj9sh0i14c4xaxbdh6r484kpkqgw3-oterm-0.14.7-dist \
  /nix/store/f3jn94f78hbgqf1kca9mmchvrdsp940l-oterm-0.14.7 \
  /nix/store/d57xmpakgag6dhnplv2rby6qpy20qvp8-python3.14-pylitterbot-2025.6.6 \
  /nix/store/4avbyclq2yaf4s02pk6jx6p8qml6z3d8-python3.13-pylitterbot-2025.6.6 \
  /nix/store/4q22kz1whiry6mv01lhzjcs58r2j6bph-powerview-2026.2.1-dist \
  /nix/store/1r8sfpj338j5dfnxd9gk0ixp786r70fp-python3.14-ha-mcp-8.6.0-dist \
  /nix/store/lqq49y4krrgh7saj3876w0dc1av7y12v-python3.14-ha-mcp-8.6.0 \
  /nix/store/145n257gpl2xb1nrq4pd8i0hgl67126v-python3.14-uncalled-for-0.4.1-dist \
  /nix/store/ylbq764srrc7ak64q63vky8xxrp43bjw-mcp-nixos-3.0.1-dist \
  /nix/store/4jgaf43kjx96cc56n4cnpmskwjyfakir-python3.13-pylitterbot-2025.6.6-dist \
  /nix/store/ji8rfqpbp7jsjd1fcdwfjk0hw6jsjsk4-pdf-mcp-1.21.0-dist \
  /nix/store/g1c98bgsdcijjfzfxzkb8p36x5iwxj8v-python3.13-ha-mcp-8.6.0 \
  /nix/store/7bcpzvjjdfpd3yhc69mr455rzkpidi1w-python3.13-ha-mcp-8.6.0-dist \
  /nix/store/8qazaaps8kdb08szv8qwry4mr2rldkxf-python3.14-pydocket-0.25.2 \
  /nix/store/vpnqpj522zagjd7s0w9axx14dvv90psy-mcp-nixos-3.0.1 \
  /nix/store/ldjk2c0f3ny0h9xggfphbbc479567c0v-python3.14-fastmcp-3.4.7 \
  /nix/store/ybvik40yxbis6djgg1j1fs4jdscmxrld-python3.14-fastmcp-3.4.7-dist \
  /nix/store/yyys40ixa1jz91piwqg37184086rba0g-powerview-2026.2.1 \
  /nix/store/khh0myras2fc25pkzhwrxxw8cyq2sk0d-python3.14-uncalled-for-0.4.1 \
  /nix/store/wfv7ij2m95smsbzvwyk46zr6ny5jqkib-python3.13-fastmcp-3.4.7 \
  /nix/store/ldjb5l1l0mglnrdk6l5xxb67w27mqw46-python3.14-pydocket-0.25.2-dist \
  /nix/store/b0kzwa05p94g20lmzmzc2pmra35paclw-pdf-mcp-1.21.0 \
  /nix/store/iig1kvy4f3byg1f2kv80h16fm0jqciaj-python3.13-pydocket-0.25.2-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect

  :white_check_mark: 18 packages built:

- mcp-nixos
- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- oterm
- powerview
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.pydocket
- python313Packages.pylitterbot
- python313Packages.uncalled-for
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.pydocket
- python314Packages.pylitterbot
- python314Packages.uncalled-for
- music-assistant
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- prefect
- python314Packages.prefect
- python313Packages.prefect

  :white_check_mark: 18 packages built:

- ha-mcp
- mcp-nixos
- home-assistant-custom-components.ha_mcp_tools
- oterm
- powerview
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.pydocket
- python313Packages.pylitterbot
- python313Packages.uncalled-for
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.pydocket
- python314Packages.pylitterbot
- python314Packages.uncalled-for
- music-assistant
- tests.home-assistant-components.litterrobot

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- prefect
- python313Packages.prefect
- python314Packages.prefect

  :white_check_mark: 15 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- powerview
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.pydocket
- python313Packages.pylitterbot
- python313Packages.uncalled-for
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.pydocket
- python314Packages.pylitterbot
- python314Packages.uncalled-for
