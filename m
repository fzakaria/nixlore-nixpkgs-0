From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quantities: 0.16.4 -> 0.17.0
Date: Thu, 26 Nov 2026 01:42:45 +0000
Message-ID: <593277.c7180048590@nixpkgs.nixlore.dev>
In-Reply-To: <593277@nixpkgs.nixlore.dev>
References: <593277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593277#issuecomment-7180048590
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593277`
Commit: [`f05cb571888c7405b9ad83bccfd25898a51d6160`](https://github.com/NixOS/nixpkgs/commit/f05cb571888c7405b9ad83bccfd25898a51d6160) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f05cb571888c7405b9ad83bccfd25898a51d6160..pull/593277/head))
Merge: [`640ce1e0cb4984bedbffa21df04145e77758abb1`](https://github.com/NixOS/nixpkgs/commit/640ce1e0cb4984bedbffa21df04145e77758abb1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45736898779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7mqkprsbvcv4z35ikxl1ag85kji0s12-python3.14-pylatex-1.4.2 \
  /nix/store/5vfqabkw2081n3q8z66b2bvfjksnjfdy-python3.14-neo-0.14.5-dist \
  /nix/store/sm1jv929xmadpkjff6nbwa5pp0d1wwvj-python3.13-neo-0.14.5 \
  /nix/store/92y5x2xa32p2lmlf52p5phy8npzybif2-python3.14-neo-0.14.5 \
  /nix/store/1r5r1jsy2fp31ixmbi8v0s1qh9h8cpp3-python3.13-quantities-0.17.0 \
  /nix/store/wks0w3hjcq00wrw1ggkp07a9n25gyl6c-python3.13-pylatex-1.4.2 \
  /nix/store/hwgkgrjv2hxpcz6jma9zdqzhp9lrg4d5-python3.14-quantities-0.17.0 \
  /nix/store/svxxfb1nr5wf3csgipm265szjm7z4sch-python3.13-pylatex-1.4.2-dist \
  /nix/store/gs0rmqkx62xlrhiy6q99cszczm7z55m3-python3.13-quantities-0.17.0-dist \
  /nix/store/5zyjdj0dhbx6n99isfifwlgiz16h5nnk-python3.14-quantities-0.17.0-dist \
  /nix/store/qadzl4m2vvph7mvac46q7x7g4244x3wc-python3.14-pylatex-1.4.2-dist \
  /nix/store/vf4qmajg351nli9i5ahp4mjljwk9k5db-python3.13-neo-0.14.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/awjpb5lwjcavxnhm995yk2dhm13nj23x-python3.14-pylatex-1.4.2-dist \
  /nix/store/a44rqkx8dlysk4p5mg0hbrcjhx62fzmh-python3.14-quantities-0.17.0 \
  /nix/store/0bsarvn13laj19sqg3if0bpklmgy1ifs-python3.13-pylatex-1.4.2-dist \
  /nix/store/xy7yiiravi3k7rfgj6yaz9b9s1d07949-python3.13-quantities-0.17.0 \
  /nix/store/15g8mmycbaaa470if8sy943wraxrd4cs-python3.14-neo-0.14.5 \
  /nix/store/iblmcjlsbrvwy9qd36cx6m4jw6q4j5xw-python3.14-neo-0.14.5-dist \
  /nix/store/2d67ghfgp059qr6llqg538zj7m3ajna0-python3.14-pylatex-1.4.2 \
  /nix/store/laxz2gqhgii46a1q00hqqhgawkl2gbbi-python3.14-quantities-0.17.0-dist \
  /nix/store/pw2plg92cw8gx19r36yr4nk74nw0yp9k-python3.13-pylatex-1.4.2 \
  /nix/store/3qzdkh70d2kj60whqdmm70c7x0m3l6iw-python3.13-quantities-0.17.0-dist \
  /nix/store/icrcqlfpbcfsh6jb605ivqc74a15gvv5-python3.13-neo-0.14.5 \
  /nix/store/w0pxm06f0y6g7hfp5ksznc8q86arf923-python3.13-neo-0.14.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nqb29bl8qa7x984cqa7cr6xh75w95wxc-python3.14-quantities-0.17.0-dist \
  /nix/store/wwwkljlbwn12wqz2zad7gb276vh4k8hw-python3.14-quantities-0.17.0 \
  /nix/store/by9vzgfg1lqr6nfalghfzkb7dgyzprih-python3.14-neo-0.14.5-dist \
  /nix/store/w6did2r65q0jc7925r5h02mrrd85d9pb-python3.13-pylatex-1.4.2 \
  /nix/store/rhkvm85ypalr2s09w8y52yw1i02cmvha-python3.14-pylatex-1.4.2-dist \
  /nix/store/sj9i0ms6pnmn1x74myzjrpz0lrh5rwkv-python3.14-pylatex-1.4.2 \
  /nix/store/2qd2wqhyzz5wcbjq7hlk209ffpklpbbx-python3.13-neo-0.14.5-dist \
  /nix/store/gc2zw8gq79iyibznp9qcinisp4ap4fca-python3.13-pylatex-1.4.2-dist \
  /nix/store/6d1g45q9r6mjdp4f9d9h43d03da3jczh-python3.13-quantities-0.17.0 \
  /nix/store/bhkbh91bn1zndachf1mb569swpz0wn96-python3.13-neo-0.14.5 \
  /nix/store/ib1yi8nhvp3bpnqahpdvgys7q1fsdrv9-python3.13-quantities-0.17.0-dist \
  /nix/store/isvxqm492pb8czyw5ydn8zp9j1jhzkqs-python3.14-neo-0.14.5
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.quantities
- python314Packages.neo
- python313Packages.neo
- python314Packages.quantities
- python314Packages.pylatex
- python313Packages.pylatex

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.quantities
- python313Packages.neo
- python314Packages.neo
- python314Packages.quantities
- python313Packages.pylatex
- python314Packages.pylatex

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.neo
- python313Packages.pylatex
- python313Packages.quantities
- python314Packages.neo
- python314Packages.pylatex
- python314Packages.quantities
