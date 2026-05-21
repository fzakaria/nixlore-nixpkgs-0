From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.23.5 -> 0.23.7
Date: Thu, 21 May 2026 20:34:10 +0000
Message-ID: <521232.c4512540019@nixpkgs.nixlore.dev>
In-Reply-To: <521232@nixpkgs.nixlore.dev>
References: <521232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521232#issuecomment-4512540019
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521232`
Commit: [`9f1a9c466a5149a48aa619ada4d99ba5c148eb1d`](https://github.com/NixOS/nixpkgs/commit/9f1a9c466a5149a48aa619ada4d99ba5c148eb1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f1a9c466a5149a48aa619ada4d99ba5c148eb1d..pull/521232/head))
Merge: [`81670c1afa24064bda6dc6fb56ea81543064c997`](https://github.com/NixOS/nixpkgs/commit/81670c1afa24064bda6dc6fb56ea81543064c997)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26250974595

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f6sghf09gppz8ibww0302ig8rryc5h7h-python3.13-xonsh-0.23.7 \
  /nix/store/x0pfwfg1fqi0h70yk0m01v8qbsnm2f9d-python3.13-xonsh-0.23.7-dist \
  /nix/store/109x3nhhz1vbp2amfmkp1v8nh4krhggj-python3.14-xonsh-0.23.7 \
  /nix/store/lvbaky0swi3yp6qb27sx7pq22zhyyrv0-python3.14-xonsh-0.23.7-dist \
  /nix/store/y4sdsap4ayxqmsss60lmi5279w3436p3-xonsh-0.23.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521232-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4n7bppaf58iki6qhincfabhiz1hxc8r3-python3.13-xonsh-0.23.7 \
  /nix/store/4gqi1l69909bli92q6zq92iriqb8m1pz-python3.13-xonsh-0.23.7-dist \
  /nix/store/bz6hr0270fxcxq027vi8fb9f9y4jwa8b-python3.14-xonsh-0.23.7 \
  /nix/store/sfhsx5p5li1affnk6n7dq9afhlh1jdig-python3.14-xonsh-0.23.7-dist \
  /nix/store/nq7p84vm526jgxbhy295wmr87npga7qw-xonsh-0.23.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521232-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rz4asp4qngb25gdjmx016pksym6cfb04-python3.13-xonsh-0.23.7 \
  /nix/store/7b664ncfnbpdcxjpn2ff5np3f3mxddj7-python3.13-xonsh-0.23.7-dist \
  /nix/store/sl9abxn08v5xs7k4dzxz4b3vj958iiq1-python3.14-xonsh-0.23.7 \
  /nix/store/md5vh8xmclwyvhljrhxk5ixhfvchrzq8-python3.14-xonsh-0.23.7-dist \
  /nix/store/d5vj1zqj910p6hw53hz3bk0nnpyd4cjk-xonsh-0.23.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521232-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hmijl1wzkzyz1dc9hwqfyl30lvsgl44s-python3.13-xonsh-0.23.7 \
  /nix/store/0p4738q0h6kazfai565k29m9bzn5d377-python3.13-xonsh-0.23.7-dist \
  /nix/store/gdfgb464bp23yqrg0jl2474wwmg7bqf5-python3.14-xonsh-0.23.7 \
  /nix/store/2hb5gbjfj32f8896ahl7cir6xk21s5kx-python3.14-xonsh-0.23.7-dist \
  /nix/store/003rcvnf05jk0gb9mpac8wyv9zwn031s-xonsh-0.23.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python314Packages.xonsh
- xonsh
