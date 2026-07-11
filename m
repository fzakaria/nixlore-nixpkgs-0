From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfatprogs: 1.3.2 -> 1.4.2
Date: Sat, 11 Jul 2026 15:06:36 +0000
Message-ID: <529210.c4946993325@nixpkgs.nixlore.dev>
In-Reply-To: <529210@nixpkgs.nixlore.dev>
References: <529210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529210#issuecomment-4946993325
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 529210`
Commit: [`cc8d9aa3840511d97a5b71c9c89fa9e887e4cf2f`](https://github.com/NixOS/nixpkgs/commit/cc8d9aa3840511d97a5b71c9c89fa9e887e4cf2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc8d9aa3840511d97a5b71c9c89fa9e887e4cf2f..pull/529210/head))
Merge: [`12027582e5cde7f49736245b5a99ae3a27f7057b`](https://github.com/NixOS/nixpkgs/commit/12027582e5cde7f49736245b5a99ae3a27f7057b)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29156510511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wra7b9l5i1h7yflxjfbr3yjn92vdpc29-exfatprogs-1.4.2-man \
  /nix/store/arllmqns242sgb1ha7p8lxwzqphzccai-kpmcore-26.04.3-devtools \
  /nix/store/ccsh8vg4qghb3kj257ajm75il8af5xan-partitionmanager-26.04.3-dev \
  /nix/store/1v7mm4hbj3wybq0mqkan02dxgykj22gk-partitionmanager-26.04.3-devtools \
  /nix/store/vig0brzpc85w8c01fkq4dx66d7msmwyx-calamares-3.4.2 \
  /nix/store/nhlnznv1kdrlh10j0iz0zi5z9f9acpn7-calamares-3.4.2-debug \
  /nix/store/1vv5rb6m6r87abisfhav49i0vci5h6ml-kpmcore-26.04.3-dev \
  /nix/store/cfpz7r5jzq8al6h4s4mi7h7rcglsj4r8-exfatprogs-1.4.2 \
  /nix/store/rxgjac113c3f4d4pmrcz3qjad4fa0bzm-tparted-2025-11-02 \
  /nix/store/d838ldjxi17ls0km384nx44s4bcs7f2w-kpmcore-26.04.3-debug \
  /nix/store/412w2h30sfwkjf88s0gm7zpgdnmcz4am-gparted-1.8.1 \
  /nix/store/047bxxyhmg98pq3sn8rsq5nqh34win4n-partitionmanager-26.04.3 \
  /nix/store/amhwnw56llhz5jrs4gsc23v9il6nbimw-calamares-3.4.2 \
  /nix/store/l8m3fspsrqk3ki26dps1nkm3y4n9b84d-partitionmanager-26.04.3-debug \
  /nix/store/2m94kkr80sxsv21fcy6bdnl3bw1sgsia-kpmcore-26.04.3 \
  /nix/store/hpv2dmiv5l24ch2k40dhmh0bkpqh2sh6-calamares-3.4.2-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/15za3m9f3j4bj5f0yhhka24njik13055-exfatprogs-1.4.2-man \
  /nix/store/1nxgd20cgm9iaaqqhklzy3gsjrbds5wk-kpmcore-26.04.3 \
  /nix/store/8w7swwhd9cyvnzywh166mq2nyadzkfkn-partitionmanager-26.04.3-dev \
  /nix/store/lldqlh4pm06gvlmczg1n6h4wb1xdwg81-calamares-3.4.2 \
  /nix/store/hiskz6lc49ffm820pp8ccmq00kpdh5dl-gparted-1.8.1 \
  /nix/store/j1lmsnpwaggngzvj2xdxq36yp40jr3j4-exfatprogs-1.4.2 \
  /nix/store/2sd0dk0hma19svvgn5a0574n80hpjyq3-calamares-3.4.2-debug \
  /nix/store/kbh6v03armian1lsskchjf83skphl74z-calamares-3.4.2 \
  /nix/store/7v1xx4pyab6waih3ffwlwxv0ighrp5z4-partitionmanager-26.04.3 \
  /nix/store/cagxb8i5rjz5kz0ypn0wxsa8kyahmv14-calamares-3.4.2-debug \
  /nix/store/am7kx08n9iahqyjm7fj645ywbcj53iyy-kpmcore-26.04.3-devtools \
  /nix/store/0602954y5s7zfj2nz2aamf23yrnlqscw-kpmcore-26.04.3-debug \
  /nix/store/x2zn06ln7qj4i82wys5i9534dh4lf5nw-partitionmanager-26.04.3-devtools \
  /nix/store/l0mvcvdp6rdc0i0xra31aknzpcwkgv6c-tparted-2025-11-02 \
  /nix/store/pp2yzg8q1jliikm7fcwvyffs5vch1b01-kpmcore-26.04.3-dev \
  /nix/store/9wigmyb1a4xqz9jnx02jcdgfh5cizfnf-partitionmanager-26.04.3-debug
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- calamares
- calamares-nixos
- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- calamares
- calamares-nixos
- exfatprogs
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- tparted

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
