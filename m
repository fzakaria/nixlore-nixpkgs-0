From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redisvl: 0.27.2 -> 0.28.0
Date: Thu, 22 Oct 2026 06:16:30 +0000
Message-ID: <572250.c6334152169@nixpkgs.nixlore.dev>
In-Reply-To: <572250@nixpkgs.nixlore.dev>
References: <572250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572250#issuecomment-6334152169
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572250`
Commit: [`e70efbe38da2c479488c0128be327eb9c2b7de14`](https://github.com/NixOS/nixpkgs/commit/e70efbe38da2c479488c0128be327eb9c2b7de14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e70efbe38da2c479488c0128be327eb9c2b7de14..pull/572250/head))
Merge: [`f1eaf497201e05b491ae86e94f146d09df1d770f`](https://github.com/NixOS/nixpkgs/commit/f1eaf497201e05b491ae86e94f146d09df1d770f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39476479089/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hil8cnp4rw4rz9bl4j8b5syrsgjmq5av-python3.14-redisvl-0.28.0 \
  /nix/store/qa1lzn1gwwivd6s2agk7g6l90zvlcbgq-python3.13-redisvl-0.28.0 \
  /nix/store/v17b87v2mgm73lgb6fa13f97g1bgxwiw-python3.13-gptcache-0.1.44 \
  /nix/store/xg5iw9pb2z2h60phwqmrrwr8simjri0l-python3.13-redis-om-1.2.0 \
  /nix/store/h7f3yjs5n4bnl4hd28iiaak7hqda9bk4-python3.13-redisvl-0.28.0-dist \
  /nix/store/s8a0b4csjb13lx52n44jfz0d8mw1g1pa-python3.13-redis-om-1.2.0-dist \
  /nix/store/8544kngyf2dm9hf88zh0g4pfac8slhrc-python3.14-gptcache-0.1.44-dist \
  /nix/store/7blmlzy2yc4fslwz6jb9adx6gvk28rsa-python3.13-gptcache-0.1.44-dist \
  /nix/store/w4jmlrf01y3pbz9z2h4d6q9ip2ji04bp-python3.14-redis-om-1.2.0 \
  /nix/store/mk8jy8k1nkr88sjrl2nk58a45nxpb0a0-python3.14-redis-om-1.2.0-dist \
  /nix/store/0ckaxmgabg6myavbrsd40smw0d41ip8h-python3.14-gptcache-0.1.44 \
  /nix/store/m2bydbpqg727f5ggc8bj0yclfb3dr398-python3.14-redisvl-0.28.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dm30yxll15gqqlzdg4mca499rfz4d9sh-python3.14-redisvl-0.28.0-dist \
  /nix/store/61ffmxdrsf0y2zzzfks19i1x6xd4fqq3-python3.14-redisvl-0.28.0 \
  /nix/store/g4v95lgarg545l1l2y6mz218m7mykc4w-python3.13-gptcache-0.1.44-dist \
  /nix/store/my4hi49m4ddsnmgvpjrc3ka6wlg86kfd-python3.14-gptcache-0.1.44 \
  /nix/store/52ns6ispl5cy2h7qk2x2cm3yyh3j37yb-python3.14-redis-om-1.2.0-dist \
  /nix/store/2bvyw4abv7v3hl5zkqa1k27vlhaa9y9i-python3.13-redis-om-1.2.0-dist \
  /nix/store/2n864c9q5vkx0j3cqw75sh869xpcj02j-python3.13-redisvl-0.28.0-dist \
  /nix/store/lnyy9q9ypa0fs3ij2bwpzv52mj9xjr7q-python3.14-redis-om-1.2.0 \
  /nix/store/ynl7pxxqffhdlgwwgj5raq86ba36hp5b-python3.13-redisvl-0.28.0 \
  /nix/store/p4d8k9f22f62xi9sw52clapkl288si64-python3.14-gptcache-0.1.44-dist \
  /nix/store/iika59b9bylrfk8r91cql6fc6f58lyhg-python3.13-gptcache-0.1.44 \
  /nix/store/d6bssx7izwhkszid89w66m7d2rxq3yra-python3.13-redis-om-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/biza7n6van2alk5ry21ylz5ysp45qnrn-python3.13-redis-om-1.2.0 \
  /nix/store/17jgcd2zglh2vmdzbppb5d2qliw99l97-python3.13-redisvl-0.28.0 \
  /nix/store/a10xf5pr4jc5apybhkzps71fb58a9ril-python3.14-gptcache-0.1.44 \
  /nix/store/zwd1d7b3dgdxb8lb2jk5xxdij1929ii1-python3.14-redis-om-1.2.0-dist \
  /nix/store/ibyr05x93xicix9hdzk83gvagn8m0vr3-python3.13-redis-om-1.2.0-dist \
  /nix/store/sdc9lyrqzjql89i6pvpc7wigyhgwiqy4-python3.14-redisvl-0.28.0 \
  /nix/store/vv7ljqzqjddk1l7ilg7b69a6w3dc03bj-python3.14-redisvl-0.28.0-dist \
  /nix/store/xrmkvxlw5fk81dmzmfcvkhwdgdgjyym2-python3.13-gptcache-0.1.44 \
  /nix/store/h7jjf37hpaq525l7czdj5qmalkw1xgw0-python3.13-redisvl-0.28.0-dist \
  /nix/store/yprvyz292mwck8s3adlf6rq7ip0bac7i-python3.14-redis-om-1.2.0 \
  /nix/store/dbryhrg0iwyv5dbyd7xzm2xfayc7g02c-python3.14-gptcache-0.1.44-dist \
  /nix/store/ynbdazrn1ar2brryl5qj1xw2v4g8pgay-python3.13-gptcache-0.1.44-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.redisvl
- python313Packages.redis-om
- python313Packages.gptcache
- python314Packages.redisvl
- python314Packages.redis-om
- python314Packages.gptcache

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.redisvl
- python313Packages.redis-om
- python313Packages.gptcache
- python314Packages.redisvl
- python314Packages.redis-om
- python314Packages.gptcache

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.gptcache
- python313Packages.redis-om
- python313Packages.redisvl
- python314Packages.gptcache
- python314Packages.redis-om
- python314Packages.redisvl
