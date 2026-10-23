From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 12.2.3 -> 12.3.0
Date: Fri, 23 Oct 2026 03:08:43 +0000
Message-ID: <577623.c6356429059@nixpkgs.nixlore.dev>
In-Reply-To: <577623@nixpkgs.nixlore.dev>
References: <577623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577623#issuecomment-6356429059
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 577623`
Commit: [`0d34cbc1622d24230a51b36e69fd6e6b4e036383`](https://github.com/NixOS/nixpkgs/commit/0d34cbc1622d24230a51b36e69fd6e6b4e036383) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d34cbc1622d24230a51b36e69fd6e6b4e036383..pull/577623/head))
Merge: [`138edb99fc5f860bed4dfec10b8948587c8e1805`](https://github.com/NixOS/nixpkgs/commit/138edb99fc5f860bed4dfec10b8948587c8e1805)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39887992099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/l9rrl7bm6w6x1dz37g8cvfiraacrrgkm-mitmproxy2swagger-0.15.0-dist \
  /nix/store/3var3bnl8wh6f3d8iyv4vcdfc0q96ci5-python3.14-http-tools-6.0.1-dist \
  /nix/store/yqqywhrjlznxinpnf2lc8cfqmsy05lz0-wapiti-3.3.2 \
  /nix/store/8wba12pfgs5li3s8gg7lfbgj697gz0y2-python3.14-http-tools-6.0.1 \
  /nix/store/3pm6djaw1vzri51mvplas078jzlhqcs6-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/p3nvwid5382xjl8c6dkvl3zyyqnwvzpx-python3.14-mitmproxy-12.3.0 \
  /nix/store/fzhk9b1x4iaz44zpi336ij1dvjh6mc28-mitmproxy2swagger-0.15.0 \
  /nix/store/mnziggnvjh8jcr7aggvfnmyvp37jh4f1-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/4l7ig738dswm54ldihvqvl25k1dwvqrk-wapiti-3.3.2-dist \
  /nix/store/hvalvh6vs7sahachpmh267za9ygi5hqg-python3.14-mitmproxy-12.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4fgk74w87h97v8ksh968hxjar7flwmmx-mitmproxy2swagger-0.15.0 \
  /nix/store/zk9ssx7daa8hd7k23g3wx7a9h2kbs7d7-python3.14-mitmproxy-12.3.0 \
  /nix/store/3gyaykr9lbpy9whbgl1s3kgcbz9776mx-python3.14-http-tools-6.0.1-dist \
  /nix/store/gv8rrxg08sspl3439h5c10dn6s38xrmv-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/pbjnlx84xmndg443ifmzh5sqv5zb0baf-wapiti-3.3.2-dist \
  /nix/store/46yjjwajfd1fn2r88pg7c3jrgmnrsbav-python3.14-mitmproxy-12.3.0 \
  /nix/store/00zkrh0nlpr9ahpc4dqalj4fwf2xdfwb-mitmproxy2swagger-0.15.0-dist \
  /nix/store/ik62kdwamhanpvxq88fwzssmhir9s4r6-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/hw4r7ndpsa2kz1y2v9yxd8n10ayh5kj8-wapiti-3.3.2 \
  /nix/store/17cnja28si2vw6zk1ay8h3rmgqwaaw2l-python3.14-http-tools-6.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qnm62xm9nf9llai5cylxz36x0x6w5bqp-wapiti-3.3.2 \
  /nix/store/nz9knm6k4y3pl8cs09p355kwhy2j5rgm-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/k8y07cj47lisbzmycjlvifn3lm33r6zw-wapiti-3.3.2-dist \
  /nix/store/iwpmcvvvmiz7cj634672g0h7vj7znizw-mitmproxy2swagger-0.15.0 \
  /nix/store/wxkd9h36jj25jjrpjcdfir56hvrh2mv1-mitmproxy2swagger-0.15.0-dist \
  /nix/store/lw6j8hrz1ayr6wzmyq9606430nib5yz1-python3.14-mitmproxy-12.3.0 \
  /nix/store/2lhp1h5b7d9l44mcmsj7hfr0v92ji8mm-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/ffnbd932w8sr9x9ibm4w8czk9w2wbnf7-python3.14-http-tools-6.0.1 \
  /nix/store/y02d73fvgjfdqz0szp4jjxawnj88zn7q-python3.14-http-tools-6.0.1-dist \
  /nix/store/h7frhv1i3j8naz312x2sqcz9g5319vsn-python3.14-mitmproxy-12.3.0
```
---
### `x86_64-linux`
:x: 3 packages failed to build:

- python313Packages.mitmproxy
- python313Packages.http-tools
- mobsf
:white_check_mark: 5 packages built:

- mitmproxy2swagger
- mitmproxy
- python314Packages.http-tools
- python314Packages.mitmproxy
- wapiti

---
### `aarch64-linux`
:x: 3 packages failed to build:

- python313Packages.mitmproxy
- python313Packages.http-tools
- mobsf
:white_check_mark: 5 packages built:

- mitmproxy2swagger
- mitmproxy
- python314Packages.mitmproxy
- python314Packages.http-tools
- wapiti

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.http-tools
- python313Packages.mitmproxy
:white_check_mark: 5 packages built:

- mitmproxy
- mitmproxy2swagger
- python314Packages.http-tools
- python314Packages.mitmproxy
- wapiti
