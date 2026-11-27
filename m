From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.64.3 -> 0.65.0
Date: Fri, 27 Nov 2026 04:25:30 +0000
Message-ID: <593848.c7209786919@nixpkgs.nixlore.dev>
In-Reply-To: <593848@nixpkgs.nixlore.dev>
References: <593848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593848#issuecomment-7209786919
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593848`
Commit: [`c5f0fa6002e439b190b35cd08161625b1ff9d856`](https://github.com/NixOS/nixpkgs/commit/c5f0fa6002e439b190b35cd08161625b1ff9d856) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5f0fa6002e439b190b35cd08161625b1ff9d856..pull/593848/head))
Merge: [`4ef11b893dd0647db6a860170ec1bad7c1fd61c4`](https://github.com/NixOS/nixpkgs/commit/4ef11b893dd0647db6a860170ec1bad7c1fd61c4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938259937/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03imxznnfric5xbpxh45dzf7pv4bbr0m-dprint-plugin-dockerfile-0.3.3 \
  /nix/store/1mmzb7x1lqbpfba3mpxywpsf0n8c8ciw-dprint-plugin-biome-0.13.0 \
  /nix/store/3480gk7vj12jq64bf4k8jy3bh3hbhsps-dprint-plugin-ruff-0.6.12 \
  /nix/store/sqayg986ws25p327f0lky2phf0nqjlii-g-plane-malva-0.15.1 \
  /nix/store/pdig60s4wwvkzsnbmyg58242385mh8rd-dprint-plugin-oxc-0.2.0 \
  /nix/store/7rgv080dxfn8xxxy5rv3arl28z9rx7s2-g-plane-pretty_yaml-0.6.0 \
  /nix/store/4jsqir18snv871s6q1p5adi2z78myqc3-dprint-0.65.0 \
  /nix/store/4d8avd14hzyk165lql9q50kw7pzba26r-g-plane-pretty_graphql-0.2.3 \
  /nix/store/4p442ic820bk3826ldp74k30v5714wv9-dprint-plugin-jupyter-0.2.1 \
  /nix/store/hz2fh3zgsh0sgnyx6l4xbh559sm4aj9m-dprint-plugin-toml-0.7.0 \
  /nix/store/gllww8848j6665mc7hfkwzpl9y9kkqk1-dprint-plugin-markdown-0.20.0 \
  /nix/store/6c5z48p8qnz0gk7qcc8bqhwwif4wknjg-dprint-plugin-typescript-0.95.13 \
  /nix/store/ch08zviymh5mimprj2s3d2mjwpgfxb9p-dprint-plugin-json-0.21.1 \
  /nix/store/kx8996l0kw0l57r0fm3vgz2vwxpq1gg4-dprint-plugin-mago-0.0.1 \
  /nix/store/0cmfziyyi5qagf5946nsgls7kgl0s8rn-g-plane-markup_fmt-0.25.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mj6mqg5ybn4gwjaranjrmwp0hww3rj47-dprint-plugin-markdown-0.20.0 \
  /nix/store/081r0x3g0w02dhpx6n5b2h9prbbz4875-dprint-plugin-mago-0.0.1 \
  /nix/store/4ffxw7fz3pjk7zmnjbrqnv7a6dsn4q6n-g-plane-malva-0.15.1 \
  /nix/store/jflzi28m4sazypyxv03b6h78ym77xyzm-dprint-plugin-oxc-0.2.0 \
  /nix/store/hfrcc10d1z2f6blf6zqnvgfvk2sq5wlw-dprint-plugin-biome-0.13.0 \
  /nix/store/gdrm11jiv0g8anz414a0hbmjlghg7ycy-g-plane-pretty_yaml-0.6.0 \
  /nix/store/3zssj4qrs1rljkzbj7sbd7x780xpdpdf-dprint-0.65.0 \
  /nix/store/kk3289nyvc6jncliljl2cryx6pzbzmmq-dprint-plugin-json-0.21.1 \
  /nix/store/20ik7va80d0caa4hjvgdsdiy9ann13il-dprint-plugin-ruff-0.6.12 \
  /nix/store/i0i5lixkiazk96kr5aqvpb06xcf7gb8k-dprint-plugin-dockerfile-0.3.3 \
  /nix/store/60grr97pz3fdx0dmi40kmxqi29jic4mz-dprint-plugin-toml-0.7.0 \
  /nix/store/3xmq1zlrhlzh0d07pqfvr0wwvsg7zdkq-g-plane-markup_fmt-0.25.3 \
  /nix/store/yaq10ivz7b1d111d7cq7s886ai9mhs8p-dprint-plugin-typescript-0.95.13 \
  /nix/store/yfchqfsmgd2cxhcn2z477rdz8wmnac4c-dprint-plugin-jupyter-0.2.1 \
  /nix/store/5knkp5l3xqclhkdhxs9a86x09mq6x614-g-plane-pretty_graphql-0.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-biome

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile

---
### `aarch64-darwin` (sandbox = true)

  :x: 15 packages failed to build:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
