From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protego: 0.6.0 -> 0.6.1
Date: Sun, 14 Jun 2026 08:51:30 +0000
Message-ID: <531584.c4701241901@nixpkgs.nixlore.dev>
In-Reply-To: <531584@nixpkgs.nixlore.dev>
References: <531584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531584#issuecomment-4701241901
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531584`
Commit: [`80b6ddbccc7e840fadd330489c179f5613a68177`](https://github.com/NixOS/nixpkgs/commit/80b6ddbccc7e840fadd330489c179f5613a68177) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80b6ddbccc7e840fadd330489c179f5613a68177..pull/531584/head))
Merge: [`1a471739e53d168dce2e216dcef083ddb3053876`](https://github.com/NixOS/nixpkgs/commit/1a471739e53d168dce2e216dcef083ddb3053876)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27493380127/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x7zw4gkjipkk8rajsqj84ahm4fjd0n36-python3.13-scrapy-2.14.1 \
  /nix/store/50br3l6ps8im2gm7cq570nac8yqy5zim-cewler-1.3.1-dist \
  /nix/store/m6nfabbi4xl41fxzv8x1akria5pbk71n-cewler-1.3.1 \
  /nix/store/91f0swf60d0vndzn7fgypmn11vhkrlv8-mcp-server-fetch-2026.6.3 \
  /nix/store/q5a19qim85sdr2677fxsxflrar3xm1n4-python3.14-scrapy-2.14.1-dist \
  /nix/store/cb6ycyjhd19pbimcm635z061pzg3cm4f-python3.13-protego-0.6.1-dist \
  /nix/store/fc73nl8jmx6sxznqpx9z5ay9cykz87bb-python3.13-protego-0.6.1 \
  /nix/store/zz9n69xjpiy53s2cs27xyivpzswbgnax-python3.14-protego-0.6.1 \
  /nix/store/mncr835f3ghci71v33d494ld881w6lvy-python3.14-scrapy-2.14.1 \
  /nix/store/1nandkwngyf3b1as5jk88w5c1dn0av19-mcp-server-fetch-2026.6.3-dist \
  /nix/store/18ysnqgiyzwx2h10nwaqjrv9xy1vsja7-python3.14-protego-0.6.1-dist \
  /nix/store/9d2zj3iilkvnr9bkbf5kbb4aa3lmz3dr-python3.13-scrapy-2.14.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/icy1szj5nxw3vbicnd57cahndglfwi6i-cewler-1.3.1-dist \
  /nix/store/j8h6xmh2gra1mwx0rzj9s733s4cgavxq-python3.14-protego-0.6.1 \
  /nix/store/3xh2d59fckk2950x897bf1w44d4xn8cf-mcp-server-fetch-2026.6.3-dist \
  /nix/store/ndgknyh2plw9zsfx2xi0k0hilfjp70vv-python3.14-scrapy-2.14.1 \
  /nix/store/980gjynb5dy0pidwkfpih2mmgy37xpap-python3.14-scrapy-2.14.1-dist \
  /nix/store/qpk0npsr0vzfjyyq1x377w2bci7almnc-python3.13-protego-0.6.1 \
  /nix/store/hrdivc39y72xhzhj3liqvwhyxwn74bc2-python3.13-scrapy-2.14.1 \
  /nix/store/xacw7gpbgnd5zb2sm54lmz8wlifr03g8-mcp-server-fetch-2026.6.3 \
  /nix/store/x32byqwr8k52i5dqmi5gdachgl6971w8-python3.13-scrapy-2.14.1-dist \
  /nix/store/bh4dy9h2n1180f99ggwwfbaccyjzn8qb-cewler-1.3.1 \
  /nix/store/6q6ssckx5wzxa4imq4kzahw7mz2fkywi-python3.13-protego-0.6.1-dist \
  /nix/store/p5frsdalgw32gf75y394yyazyslxv4yf-python3.14-protego-0.6.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3z4iyf3kxrzhln6i82zmw2x89mndwbkx-python3.14-protego-0.6.1-dist \
  /nix/store/qbn1iz49sxi0dv569c09cs66c44gc127-python3.13-scrapy-2.14.1 \
  /nix/store/4zsnrks826b1rls0rv5ikghxsq80dkm8-python3.13-scrapy-2.14.1-dist \
  /nix/store/n707mnfr1i3f2hsrix1m39qqsgjh57bz-cewler-1.3.1-dist \
  /nix/store/aac6na3di4wk4j8763y8sk7rdsi3rrqw-python3.13-protego-0.6.1-dist \
  /nix/store/wcjza1l28nb57ph69j1dvqrajg51v6vq-mcp-server-fetch-2026.6.3 \
  /nix/store/mka40wcb9iljyp85ggs8sh88ps30iv40-python3.13-protego-0.6.1 \
  /nix/store/xcagxjbnhhpfxlkmd0symvkh8rddfpc9-python3.14-protego-0.6.1 \
  /nix/store/f7914ccgvwlmhipjmnrrmcspqsskjfas-python3.14-scrapy-2.14.1 \
  /nix/store/s57wpw4yh41bcips42ngm9zylxdjgc8q-cewler-1.3.1 \
  /nix/store/0h4d5spv8vr61m05il0bl9ay178kw2ff-mcp-server-fetch-2026.6.3-dist \
  /nix/store/lszsljnc3vv0bkv5zqin7ndx2b2fjha6-python3.14-scrapy-2.14.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ijj4yz9b32gg9w8x00naq0c7zyqzpcx0-mcp-server-fetch-2026.6.3 \
  /nix/store/20v6n126c2fpl5ba29f5rx741iwzwmrf-python3.13-protego-0.6.1-dist \
  /nix/store/azj0p9yfd9q2n66q6vmcj32irwdprh54-mcp-server-fetch-2026.6.3-dist \
  /nix/store/nj2mwd2hb6cr3jrpkj8yicc26lxw6cak-python3.13-scrapy-2.14.1 \
  /nix/store/yzjjjs0vq9hx44bhbnh83g8dkqryb7lb-python3.14-protego-0.6.1 \
  /nix/store/b22bfr6yk80yy59cv423szj62s9hwnr8-python3.13-scrapy-2.14.1-dist \
  /nix/store/ms0zcbxi21k5a7114ndwalkaz1y7h39r-python3.14-protego-0.6.1-dist \
  /nix/store/q9qxccbkjpva9zbqspxiwd8rdnh6hvvv-cewler-1.3.1 \
  /nix/store/zrq8jjfm3pi9rmcgwa18gffa65k3qw2g-python3.13-protego-0.6.1 \
  /nix/store/y4zbmmrpp9z50xvxi8r9aa8ck0f16nns-cewler-1.3.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- cewler
- mcp-server-fetch
- python313Packages.protego
- python313Packages.scrapy
- python314Packages.protego
- python314Packages.scrapy

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- cewler
- mcp-server-fetch
- python313Packages.protego
- python313Packages.scrapy
- python314Packages.protego
- python314Packages.scrapy

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 6 packages built:

- cewler
- mcp-server-fetch
- python313Packages.protego
- python313Packages.scrapy
- python314Packages.protego
- python314Packages.scrapy

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- python314Packages.scrapy
:white_check_mark: 5 packages built:

- cewler
- mcp-server-fetch
- python313Packages.protego
- python313Packages.scrapy
- python314Packages.protego
