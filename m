From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosql: 16.0 -> 16.2
Date: Thu, 26 Nov 2026 03:39:01 +0000
Message-ID: <592917.c7181903640@nixpkgs.nixlore.dev>
In-Reply-To: <592917@nixpkgs.nixlore.dev>
References: <592917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592917#issuecomment-7181903640
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592917`
Commit: [`0798a51ddc0fa55cd9fb17320084cacc13f08b5e`](https://github.com/NixOS/nixpkgs/commit/0798a51ddc0fa55cd9fb17320084cacc13f08b5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0798a51ddc0fa55cd9fb17320084cacc13f08b5e..pull/592917/head))
Merge: [`807ba60971b5aa6aa90895f2d4d29360ea0c6fd9`](https://github.com/NixOS/nixpkgs/commit/807ba60971b5aa6aa90895f2d4d29360ea0c6fd9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45748760111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a33nygz5majcrddh7ccrdxq29arjkbv0-python3.14-aiosql-16.2 \
  /nix/store/cqrrvmhmjcjk98icry38flrzw03x7iig-oterm-0.26.1 \
  /nix/store/fpm9ic73z06qv4f4yggacrvgj31p8i9y-python3.14-aiosql-16.2-doc \
  /nix/store/dj3ngfnxgwn1fd5a2z12gvw5n2lpraj4-python3.13-aiosql-16.2 \
  /nix/store/qrr0rm9vf0ai06jmjncva9krzk7zjzks-python3.13-aiosql-16.2-dist \
  /nix/store/l028d571hfd5ig5s0002kfndpxgy52yx-python3.13-aiosql-16.2-doc \
  /nix/store/xqbk6an7kh1f985k6a4pr19xi79dbfsy-python3.14-aiosql-16.2-dist \
  /nix/store/3n6k93vcy2mnirmhyy5zix3ydzycxc83-oterm-0.26.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1aj2shgfazjjnnrnzrsq2n8vgxrlaf1-python3.13-aiosql-16.2-doc \
  /nix/store/d7i90dcwy11qpcgg084zx2dbmmqbqwnx-oterm-0.26.1-dist \
  /nix/store/s6w82n3hmvpqxhddx65fa5crqm05wqv6-python3.13-aiosql-16.2-dist \
  /nix/store/iyfrr7hj6f5bc58drgl102788jr89260-python3.14-aiosql-16.2 \
  /nix/store/c181cgcfj1v9cw58hlivdf342vznvhbn-python3.14-aiosql-16.2-doc \
  /nix/store/wd3icpmiz5c26nc2myhm7b9kzkdbdk1r-python3.14-aiosql-16.2-dist \
  /nix/store/fc8a75igwp0q5h86hw6x4qlp36igvnpg-oterm-0.26.1 \
  /nix/store/z5sb0l2hppb65r3q45grn5jvbdy3nxix-python3.13-aiosql-16.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jp0nc761gak4gm0mr8wwi3y1x5pfg6bw-oterm-0.26.1-dist \
  /nix/store/bcmasycbzh0cjzqxrd0w5vq0lrbdssjp-python3.14-aiosql-16.2-doc \
  /nix/store/0gan1yqbr1kmbxk3g6rxk52sqa9dlpcj-oterm-0.26.1 \
  /nix/store/0kkpdi4i0k0q447qaya287bfs37rfva7-python3.13-aiosql-16.2-doc \
  /nix/store/h4ldaa5d3sipzpzgf2ay77v9hx81bfh9-python3.13-aiosql-16.2-dist \
  /nix/store/5g9vprcfaxgrs39nr8qi0w8wc5ryjz0q-python3.13-aiosql-16.2 \
  /nix/store/h3diimd07ds4mvbbxjpa25lwrghkjvrz-python3.14-aiosql-16.2-dist \
  /nix/store/xi32c77hwkgy79v47fw70950bp6nyy4j-python3.14-aiosql-16.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aiosql
- python313Packages.aiosql
- oterm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aiosql
- python313Packages.aiosql
- oterm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- oterm
- python313Packages.aiosql
- python314Packages.aiosql
