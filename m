From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.griffelib: 2.3.0 -> 2.3.2
Date: Mon, 23 Nov 2026 15:50:58 +0000
Message-ID: <571848.c7106204608@nixpkgs.nixlore.dev>
In-Reply-To: <571848@nixpkgs.nixlore.dev>
References: <571848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571848#issuecomment-7106204608
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 571848`
Commit: [`571d3e51e2dff39f1cf8636a7e4f8cf5282e452a`](https://github.com/NixOS/nixpkgs/commit/571d3e51e2dff39f1cf8636a7e4f8cf5282e452a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/571d3e51e2dff39f1cf8636a7e4f8cf5282e452a..pull/571848/head))
Merge: [`4fc45bcb91a2b2429f4be6f010097de4b3410da5`](https://github.com/NixOS/nixpkgs/commit/4fc45bcb91a2b2429f4be6f010097de4b3410da5)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45203974055/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2mcndbs4z32d4a6yfbzwrmz4jarp9ddx-pdf-mcp-1.21.0-dist \
  /nix/store/s47ck7ivf1mr9qfw56hjk40cmychvbba-music-assistant-2.10.13 \
  /nix/store/w6z4002vgxisy322ym1q1hmn1wnxshjb-mcp-nixos-3.0.2 \
  /nix/store/dbxxb7xcfvgznimczbl6hnaj2gr3mkdl-pdf-mcp-1.21.0 \
  /nix/store/as9gqc68yibaamh4pbsvwk6q4d2ny9bi-python3.14-griffelib-2.3.2-dist \
  /nix/store/265y5x476hb8fs6bf3m85qpmg6lxn71b-oterm-0.26.1-dist \
  /nix/store/minxmhfij1gjgzabk879qp7jmn20jv0m-python3.14-ha-mcp-9.1.0 \
  /nix/store/0kmlkwh03i5mdpil5xxy47gggnbff35h-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/gi4ahpn4l7zmfb6wa3pwn91wdiz6pn9p-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/4zmyd6bsyhrd5pqpb0mbxs42m6kk32hb-python3.13-pydantic-ai-slim-2.54.0 \
  /nix/store/yqagjgbjb2vcm6vvaphd65szyh1hklbs-python3.14-pydantic-ai-slim-2.54.0 \
  /nix/store/32binfhx4pppq0qasval08n6ciiyv2yd-python3.14-homeassistant-ai-ha_mcp_tools-9.1.0 \
  /nix/store/1xwm3shpg7qq4q1yl3j1dxp7zkp7bgm7-adscan-14.0.0 \
  /nix/store/jzgb0h3qag7xxr3hzm03w2dj2dvb770y-mcp-nixos-3.0.2-dist \
  /nix/store/6ypwj9hng9cs9jzrw8692wj7ldyds6rv-python3.13-griffelib-2.3.2 \
  /nix/store/1n1bnxdr5kiplqqscy3nis8y7vn2gl6s-python3.14-griffecli-2.3.2 \
  /nix/store/lrjzn1agv8wir5vps2pl8l5vz6g3li9c-oterm-0.26.1 \
  /nix/store/i5j8r761xdq86gdnjma1mm4xb48paxgh-python3.13-griffelib-2.3.2-dist \
  /nix/store/2ahx7yvv2mbv9ziqa0in45g4b4f3wkp4-python3.13-ha-mcp-9.1.0-dist \
  /nix/store/mirjxwmz98dhdl0fqwga2byk3n1pvsxv-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/f2049w585giqjhq135w4nbz62vqs7qsp-python3.14-griffelib-2.3.2 \
  /nix/store/fqhgc90rcz6xysixai7kgcjjj2c97v02-python3.13-ha-mcp-9.1.0 \
  /nix/store/w7v6bp0lhw5kaf4m36v4a43vma812ws2-python3.14-griffecli-2.3.2-dist \
  /nix/store/q2yj11w23fahq0wdcgza6sdnqlrzyxwd-music-assistant-2.10.13-dist \
  /nix/store/s2s4ly2kzbng4chal7lf1mwrsq9bpp8n-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/z8ac093pnm7c0v105xpr6k5b2x05ma72-python3.13-griffecli-2.3.2 \
  /nix/store/0dmr10ry5p6mmfbhl0wkn4qpaw76dwxb-python3.13-griffecli-2.3.2-dist \
  /nix/store/y2xrar3p52rs0dzv5ijacpyj0n47rn2w-python3.14-ha-mcp-9.1.0 \
  /nix/store/0kykp54wh9kvvfbq4jqd021gx025m1y3-adscan-14.0.0-dist \
  /nix/store/n1l7zpmdyy0d9yp7jw8zsrfbassv1d1m-lasuite-docs-6.1.0 \
  /nix/store/alfaq3ylganqs3bi71zlppagf6ca85f1-lasuite-docs-6.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/hvb01ii0kxfdy98fsap75ym8x8fl8iw2-python3.13-griffelib-2.3.2-dist \
  /nix/store/mn02br9k8l4lzv8zgnk0fy10q1ffvgnr-music-assistant-2.10.13 \
  /nix/store/6ha1x08wkks8zw8j27657zsillxin6s0-python3.14-ha-mcp-9.1.0 \
  /nix/store/9kmihbss7n7m8biwkxji98mhzq4f1jyw-lasuite-docs-6.1.0 \
  /nix/store/9yhnflxq6184r2dg29xw1fsbqw9nwz1w-mcp-nixos-3.0.2 \
  /nix/store/5rsxbgsbbnwj8k8hwzngp8ah641pgn2f-adscan-14.0.0 \
  /nix/store/3b4p52m6q0b6q62brlcl6k6072d0wwi2-python3.14-griffecli-2.3.2-dist \
  /nix/store/3cf8226bkmzkpzs201vv8mvqj3pgnzbp-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/1qxj07jddy5hspx7725y7dmvvfy7d0yr-python3.13-ha-mcp-9.1.0-dist \
  /nix/store/b6q93flh77wkh7xbkwxikvfhj0nc07qh-oterm-0.26.1-dist \
  /nix/store/0fki03v7l7r2ca619zmq2l1s9xnz5pjj-lasuite-docs-6.1.0-dist \
  /nix/store/q1rz9asf28lijwcwrp1srx055kzvx8vp-python3.13-pydantic-ai-slim-2.54.0-dist \
  /nix/store/bsqk573hhaiy6vivbrbcn6fha1wf2h8v-python3.14-homeassistant-ai-ha_mcp_tools-9.1.0 \
  /nix/store/8wgp573na8wc2zkqzjwx113xav32sw1z-python3.14-ha-mcp-9.1.0 \
  /nix/store/cnkxifn33g600gnk3i7w50arfy826d77-adscan-14.0.0-dist \
  /nix/store/4q6v7458rps8nmj718wq8rd06pbc0bs7-python3.14-griffecli-2.3.2 \
  /nix/store/sh4biib348kfssy8plv0ag2m0qa3s7wx-pdf-mcp-1.21.0 \
  /nix/store/xx51im7g27ikl2bjcf9l5jzwynhghalj-oterm-0.26.1 \
  /nix/store/cqgl12p4349g7mvifwf8wkq9qivz05pz-python3.14-griffelib-2.3.2 \
  /nix/store/v1xaasirnnzh3s5nbnsnzpgy23b5xvb3-music-assistant-2.10.13-dist \
  /nix/store/i7hhblqk7rr738r2zlf9ds4bphb904p5-python3.14-pydantic-ai-slim-2.54.0 \
  /nix/store/dz8szqcpv1pilg2m6af4652h55rkba1s-python3.14-pydantic-ai-slim-2.54.0-dist \
  /nix/store/43l21q3xjh0y0237s1mah0wf3519x16s-python3.14-griffelib-2.3.2-dist \
  /nix/store/kpr11yrwaxdyv6rhizal58g5j7mvh53c-python3.13-griffecli-2.3.2 \
  /nix/store/2w1qvigrqd14y61a8mpmiajbmnpb3b7f-pdf-mcp-1.21.0-dist \
  /nix/store/165qrr9mpzr2k84i3gdlv92hn2rhkxwl-python3.13-ha-mcp-9.1.0 \
  /nix/store/kj2pjvzslbdi0m2w2qz0xdx28v03sbaw-mcp-nixos-3.0.2-dist \
  /nix/store/xsjpnbbp9mgvfmiw2baialnjj1acdsms-python3.13-pydantic-ai-slim-2.54.0 \
  /nix/store/slkwk1bw1i8mjncpq0k649vpsvvsx4hv-python3.13-griffelib-2.3.2 \
  /nix/store/fq9g88llpnhbjrgbxg874pvsdnz17pk7-python3.13-griffecli-2.3.2-dist \
  /nix/store/nimmp42c74vji87rhbf9bgfm4b72sl7l-python3.14-ha-mcp-9.1.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.fastmcp
- python314Packages.fastmcp-slim
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :x: 2 packages failed to build:

- python313Packages.openai-agents
- python314Packages.openai-agents

  :white_check_mark: 16 packages built:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- adscan
- lasuite-docs
- music-assistant
- pdf-mcp
- oterm
- python313Packages.griffecli
- python313Packages.griffelib
- python313Packages.pydantic-ai-slim
- python313Packages.ha-mcp
- python314Packages.griffecli
- python314Packages.griffelib
- python314Packages.ha-mcp
- python314Packages.pydantic-ai-slim

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python313Packages.pylitterbot
- python313Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :x: 2 packages failed to build:

- python313Packages.openai-agents
- python314Packages.openai-agents

  :white_check_mark: 16 packages built:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- adscan
- oterm
- pdf-mcp
- lasuite-docs
- music-assistant
- python313Packages.griffecli
- python313Packages.griffelib
- python313Packages.pydantic-ai-slim
- python313Packages.ha-mcp
- python314Packages.griffecli
- python314Packages.griffelib
- python314Packages.ha-mcp
- python314Packages.pydantic-ai-slim
