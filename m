From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvfst: 2026.07.27.00 -> 2026.08.24.00
Date: Fri, 23 Oct 2026 06:11:39 +0000
Message-ID: <556981.c6358691418@nixpkgs.nixlore.dev>
In-Reply-To: <556981@nixpkgs.nixlore.dev>
References: <556981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556981#issuecomment-6358691418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556981`
Commit: [`d34f4998313976f6e7819e55305c7080932e9a5f`](https://github.com/NixOS/nixpkgs/commit/d34f4998313976f6e7819e55305c7080932e9a5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d34f4998313976f6e7819e55305c7080932e9a5f..pull/556981/head))
Merge: [`d97cb8dad3d10a8a73a20c676f49c1ce3931b7a0`](https://github.com/NixOS/nixpkgs/commit/d97cb8dad3d10a8a73a20c676f49c1ce3931b7a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39906078401/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5b2y6g9w2wcmyn49chc332zdn2yi85z-rs-git-fsmonitor-0.2.0 \
  /nix/store/i6bxvcmg6bc48i8zi657fywvxz3mdnb6-mvfst-2026.08.24.00-dev \
  /nix/store/sgv0s9fxrq6lwyapy141gb96fz6rigr2-python3.13-pywatchman-3.0.0 \
  /nix/store/fqqlligpfz857cfr7r136nswwpq146ng-fbthrift-2026.07.27.00 \
  /nix/store/vkrbcxl13w8b18zpcwpp0m6s746jmrnk-python3.14-pywatchman-3.0.0 \
  /nix/store/al6a99sy2hpwl4290cyb75ppk6xgrwwa-fb303-2026.07.27.00 \
  /nix/store/ih38cjm9h8ffrxmjs39vq9a0sj702h0n-mvfst-2026.08.24.00 \
  /nix/store/sk8hly4isvl6i0xxr1ycqzaw488rpmd8-fbthrift-2026.07.27.00-lib \
  /nix/store/g43qwl62yz5p2sd3xlq5784r2x28mnmf-edencommon-2026.07.27.00-dev \
  /nix/store/9vkgirjlh6sqn9qzzj3cx6a38r6007y1-fb303-2026.07.27.00-dev \
  /nix/store/m2q2d0n1q9116y1isg9q887vbca6w6b4-python3.14-pywatchman-3.0.0-dist \
  /nix/store/rjfhfwnbra2n61g1i0yiy4pdx9q9lqa7-python3.13-pywatchman-3.0.0-dist \
  /nix/store/pn14x35cmc6ijxgn6cdqjhg70p8p21r3-edencommon-2026.07.27.00 \
  /nix/store/a6aa170jss57lwwj8v22gqa8iykvr9rb-watchman-2026.07.27.00
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i1fhsppmyh5zqhg7dl8i6mp5rpsarcia-fb303-2026.07.27.00 \
  /nix/store/j6bw4p3ir9i7kwvz30vwzcppag05zyj9-fb303-2026.07.27.00-dev \
  /nix/store/8lgiivqx8rfn7hbg17dqybv0ig9v8cni-fbthrift-2026.07.27.00-lib \
  /nix/store/ii6z96nbrddpva9rqfnr8c7hbzhx661z-mvfst-2026.08.24.00 \
  /nix/store/r5vz7fpj3r4wp0briz7wciwhz12zw2mr-fbthrift-2026.07.27.00 \
  /nix/store/igzab9i8dflmx8k47645vlhm79h95s41-mvfst-2026.08.24.00-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wn5i8hfv9jxcp0q5hpwlbk05yyy25kzk-fb303-2026.07.27.00 \
  /nix/store/a6wbzsh2vn5swmk3iq2s80chdxr0d46l-fb303-2026.07.27.00-dev \
  /nix/store/linxa47gf4ixs6ci869in95rykr1rw4w-fbthrift-2026.07.27.00-lib \
  /nix/store/2lwrzf7jprp60s8aqk3rjmj4b4jyn6kr-mvfst-2026.08.24.00 \
  /nix/store/1mms6xhsd34fb876zs910ivycdk1l73s-mvfst-2026.08.24.00-dev \
  /nix/store/l9aw90d79scn4jazjg157q7y093vzgim-fbthrift-2026.07.27.00
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- fbthrift
- mvfst
- fb303
- edencommon
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- edencommon
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

  :white_check_mark: 3 packages built:

- mvfst
- fb303
- fbthrift

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- edencommon
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- watchman

  :white_check_mark: 3 packages built:

- fb303
- fbthrift
- mvfst
