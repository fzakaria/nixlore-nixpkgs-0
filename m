From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.12.0 -> 0.13.0
Date: Tue, 03 Nov 2026 06:53:23 +0000
Message-ID: <582339.c6597398014@nixpkgs.nixlore.dev>
In-Reply-To: <582339@nixpkgs.nixlore.dev>
References: <582339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582339#issuecomment-6597398014
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582339`
Commit: [`9942fb8f078e1ca2bdfb34e8c6794d354495a98b`](https://github.com/NixOS/nixpkgs/commit/9942fb8f078e1ca2bdfb34e8c6794d354495a98b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9942fb8f078e1ca2bdfb34e8c6794d354495a98b..pull/582339/head))
Merge: [`45ab5e75d5fed93147bc632159c039f92aea3300`](https://github.com/NixOS/nixpkgs/commit/45ab5e75d5fed93147bc632159c039f92aea3300)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585134252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rv6j4w067znic962lcl22q3xxz9icrs-python3.14-mitmproxy-12.3.0 \
  /nix/store/nwwn2i9jwwac6rklm3b6mbqbqqd3x2i2-python3.14-mitmproxy-12.3.0 \
  /nix/store/cspw1fw8qn0g2plkv0m6yk3klbbh2lvq-bpf-linker-0.13.0 \
  /nix/store/lg3z0lm6ppcx2ihafrw7ds703a5qib9c-python3.14-http-tools-6.0.1-dist \
  /nix/store/jcx7sw3v3kw9gjd2r7161pm3ksscv062-python3.13-http-tools-6.0.1 \
  /nix/store/hz7803in5n8h61r0v5ymzrfm4ymynlz3-python3.13-mitmproxy-linux-0.12.15-dist \
  /nix/store/a3nla0lffa63b6pi0dw880vxfyc7b1kq-python3.14-http-tools-6.0.1 \
  /nix/store/jxaj9yj631867lqs89fwh2jckr8hx1gz-python3.13-mitmproxy-12.3.0 \
  /nix/store/312v89isnnqcrb23lm16y1xbfyp629ad-mitmproxy2swagger-0.15.0-dist \
  /nix/store/7afs023d1f4n9nwp6gdpy2pr2f3c3nxg-python3.14-mitmproxy-rs-0.12.15 \
  /nix/store/iaicp6ly1sqhqgg71m19h0mc5c17hl3r-python3.13-mitmproxy-rs-0.12.15-dist \
  /nix/store/gjav8f75ix9iljv3b63y28vqv6sxjpv1-python3.13-mitmproxy-linux-0.12.15 \
  /nix/store/ps3mpdnj1dq1rqlf5kqlmgfwpgm2m5sr-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/algl1xzxdk8s3ww8ns6k7fhcyb786w2d-python3.14-mitmproxy-linux-0.12.15-dist \
  /nix/store/kk0g9c88w3p4j348vqpqhayqp933ywp3-python3.14-mitmproxy-linux-0.12.15 \
  /nix/store/nfmyli8a5hhkwlf1fzrvr14hf23gw8kl-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/qwwv7d41m4fy6dsflzw28jpc3zlafl0c-python3.13-mitmproxy-rs-0.12.15 \
  /nix/store/kh6b6qms1jy7na6i289bqpafif0cxb7x-wapiti-3.3.2 \
  /nix/store/7ybhyp5i2jha7kmv6cpw1w3pmjmkzzsa-python3.14-mitmproxy-rs-0.12.15-dist \
  /nix/store/q3swvg3rr81jbax5mz1xzypyyprxr4aa-mitmproxy2swagger-0.15.0 \
  /nix/store/bj77w0f9dwgnsalwa46sc30spyxla0yw-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/pm4g96yj7wkcbgg99a680b6w4axlhkn6-wapiti-3.3.2-dist \
  /nix/store/wri0rlflscxavyqz1nvfydbiyikn77wc-cardwire-0.12.3 \
  /nix/store/hdfi15x4vx3dmsiv172frlp35jnp3924-python3.13-http-tools-6.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2a6is65x4ajp1wdq34pqmrp9ivph75v-python3.13-mitmproxy-12.3.0 \
  /nix/store/r2vbbbkqgblzb8lxwjj70xfz6d6vb9ha-python3.14-http-tools-6.0.1-dist \
  /nix/store/h12x4phxgyy4psqlv8gmqgshs43xyywn-wapiti-3.3.2-dist \
  /nix/store/dp109gsp6m66q8ymbxmirxzaz6bl89zq-python3.14-mitmproxy-12.3.0 \
  /nix/store/7in3myykx5lpw0bvv9bq76k2g3cjb2fz-python3.13-http-tools-6.0.1 \
  /nix/store/wnn4vccifibsvmvhvqyaazfzixs0n8np-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/5zjyd3pa4cffmlbd1k9glpfhaw6cym7x-python3.13-mitmproxy-linux-0.12.15-dist \
  /nix/store/dag7v2s1zscsy03lpda5rj39kj4wimii-python3.13-mitmproxy-rs-0.12.15-dist \
  /nix/store/w8rs75sdz98vn8xw70jwzb73chyxkbzb-python3.13-http-tools-6.0.1-dist \
  /nix/store/imvl7sz01iiqxfr3rzw4bqzwizdjms5z-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/xpg038v5kv642gry8f7m1d401031mrx8-python3.14-mitmproxy-rs-0.12.15-dist \
  /nix/store/r4ivyvvimmnrqzxy70yzvyss0bc023dk-python3.14-mitmproxy-linux-0.12.15-dist \
  /nix/store/qrcmd2zyppp9cl4jmfd1j38fakcawjp4-python3.14-mitmproxy-linux-0.12.15 \
  /nix/store/3jmy94azlscqj97gc1j2s95x1bipm613-cardwire-0.12.3 \
  /nix/store/45makwm45wd9ql8hprql4mkd1xljcl9f-python3.13-mitmproxy-linux-0.12.15 \
  /nix/store/cvf99a0gjripi68zlp5j5idrnigk28vn-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/dna1rndvm37ksh41d0pdhvr9ab91z18l-python3.13-mitmproxy-rs-0.12.15 \
  /nix/store/rng7jwmx96ldzfv63r63gfh34ibjr5dx-wapiti-3.3.2 \
  /nix/store/mw6a422pi0wxg181gahba4lgnq40xjn5-bpf-linker-0.13.0 \
  /nix/store/szvnf85m53ifcwk3nxvswyxh9ws5f1fv-python3.14-mitmproxy-rs-0.12.15 \
  /nix/store/95phy96cr9m1n2v0xj33nsjhknc59ix6-python3.14-mitmproxy-12.3.0 \
  /nix/store/6wpnpwc0drdqb9ayrhcz7s7l7pw3ska5-python3.14-http-tools-6.0.1 \
  /nix/store/c9h90hfdf44qjg8fybh87mmd0kwxi4z2-mitmproxy2swagger-0.15.0-dist \
  /nix/store/mklv1hd24nzysaia45kyrs3v0qngm70v-mitmproxy2swagger-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jqygc5d2q3whl7dziflkfpjwgr65hps8-bpf-linker-0.13.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 13 packages built:

- bpf-linker
- mitmproxy
- cardwire
- mitmproxy2swagger
- python313Packages.mitmproxy
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-rs
- python313Packages.http-tools
- python314Packages.http-tools
- python314Packages.mitmproxy-linux
- python314Packages.mitmproxy-rs
- python314Packages.mitmproxy
- wapiti

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mobsf

  :white_check_mark: 13 packages built:

- bpf-linker
- cardwire
- mitmproxy2swagger
- mitmproxy
- python313Packages.mitmproxy
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-rs
- python313Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.mitmproxy-linux
- python314Packages.mitmproxy-rs
- python314Packages.http-tools
- wapiti

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bpf-linker
