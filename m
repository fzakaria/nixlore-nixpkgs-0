From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redisvl: 0.32.0 -> 0.33.0
Date: Thu, 26 Nov 2026 01:37:12 +0000
Message-ID: <593359.c7179955071@nixpkgs.nixlore.dev>
In-Reply-To: <593359@nixpkgs.nixlore.dev>
References: <593359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593359#issuecomment-7179955071
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593359`
Commit: [`ff4159449611ad0199af45778121fb160c82ad0c`](https://github.com/NixOS/nixpkgs/commit/ff4159449611ad0199af45778121fb160c82ad0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff4159449611ad0199af45778121fb160c82ad0c..pull/593359/head))
Merge: [`2d95a1174cb5d53d95158f846d7ef28457c3a777`](https://github.com/NixOS/nixpkgs/commit/2d95a1174cb5d53d95158f846d7ef28457c3a777)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734125391/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ijjfv3y4ggn3yv1f592mksd7s4kflwiv-python3.14-redisvl-0.33.0-dist \
  /nix/store/a5y286agcvcmlfh0kga37hjvdhrrnm6j-python3.13-gptcache-0.1.44-dist \
  /nix/store/qpcxmpg5kk5pqdbiwdm3f595cn312dlq-python3.13-redis-om-1.2.0 \
  /nix/store/radmm0qxm852ha9bhhnf35h9wzi5nyhc-python3.14-redisvl-0.33.0 \
  /nix/store/1ql21xx1zs92x86vm1b3kx1zhwi8hz8w-python3.14-redis-om-1.2.0 \
  /nix/store/dsaa96qwywdwplpvnhcg0rw37agmbwcx-python3.13-redisvl-0.33.0-dist \
  /nix/store/8ycc0yc6hd8p77pnllmjxby7m2aisypz-python3.14-gptcache-0.1.44-dist \
  /nix/store/2mzdgyjyf2mhr4ng0qsi63icsm6z9s0m-python3.14-gptcache-0.1.44 \
  /nix/store/b0698b5m40qh2ilszlx3lamsk868gcjv-python3.13-redis-om-1.2.0-dist \
  /nix/store/l6gb8sl5jira01i9dqhhyfkfvpyzwmw2-python3.14-litellm-1.108.0-dist \
  /nix/store/gm16b9gk3kws70pfxa7dxf3c39inxg3i-python3.14-litellm-1.108.0 \
  /nix/store/ilb7rs4q7jg5dvlbv267m1pig6smnsxi-python3.13-gptcache-0.1.44 \
  /nix/store/6zg1597hwf8n608x21fz939lkplwik4w-python3.14-redis-om-1.2.0-dist \
  /nix/store/20mmwx9nfm04la6ds8h76jd3qd05mp0d-python3.13-redisvl-0.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/crm2ypzyqclwic3vjppg4w5ja41dcv9p-python3.13-redisvl-0.33.0 \
  /nix/store/rii3smzkf2g5jj1f5fw1jj76znhg8f3j-python3.13-gptcache-0.1.44 \
  /nix/store/kkma2q6fqzikfjpdqdi4ya08flhgj0yg-python3.14-gptcache-0.1.44 \
  /nix/store/x2fazx7f7v2qmi3hsi7wnsw28n5vgmb4-python3.13-redisvl-0.33.0-dist \
  /nix/store/yazr5cpjrklc0zvx802jmvbxcmv8yd2y-python3.13-redis-om-1.2.0 \
  /nix/store/1krhihc8d3d1xcj5yhkkdwnv6kmga2va-python3.14-gptcache-0.1.44-dist \
  /nix/store/70412akj7jf1hagh81a2dmxbjjsbwiv7-python3.14-redisvl-0.33.0-dist \
  /nix/store/jf3hqb5vi5474mbl9pd0pkfykzfiqysa-python3.14-redis-om-1.2.0 \
  /nix/store/ligaz9hlzivz4n4rj9vf33fdi838m670-python3.14-redis-om-1.2.0-dist \
  /nix/store/8r3r7bbz2jiix90z81j6833590px0ysd-python3.13-gptcache-0.1.44-dist \
  /nix/store/y3vw5j40lq59slv5brfry6kdn3gsxfzc-python3.14-litellm-1.108.0 \
  /nix/store/5qbcl7hv2n8630mbcx7xscvikq8i7bw9-python3.14-litellm-1.108.0-dist \
  /nix/store/7smgcjp57cyb24v8pdjnqq2icrx41sdj-python3.14-redisvl-0.33.0 \
  /nix/store/d6516zqk6rs08ixhd6apl8v3akxrfmv7-python3.13-redis-om-1.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kakwd903nl99fnviad8ydhzpx3bs74wc-python3.13-redis-om-1.2.0 \
  /nix/store/cv4c1rvhspmwv1kf9wbk45bslrvxynlx-python3.13-redisvl-0.33.0 \
  /nix/store/6vbp6rakap7am6xyaimig969yqr5s38y-python3.14-gptcache-0.1.44 \
  /nix/store/22izmc2vvid486wfn3p77g5xsn3zya60-python3.14-litellm-1.108.0-dist \
  /nix/store/4z7p24yq2gp9mhdzy466s692q7jz41cp-python3.14-redis-om-1.2.0-dist \
  /nix/store/amnxmq0gn8sq17pllc56mh4dzbgmzqbz-python3.13-redis-om-1.2.0-dist \
  /nix/store/dw5411fhhcwzy3x44xacj7jcfnynvvqc-python3.14-redisvl-0.33.0 \
  /nix/store/pai1ir9xnf1dasm0ih83l9vfkq30bwh7-python3.14-redisvl-0.33.0-dist \
  /nix/store/ldpj5hsl0iyzyg8g04spj052zxz5rxyj-python3.14-litellm-1.108.0 \
  /nix/store/ha71qdgmw81055xvd8fhcpxz1fxyrc37-python3.13-gptcache-0.1.44 \
  /nix/store/zzzaa8fkcd3dnhlb7c3flzsx66yp7dv7-python3.13-redisvl-0.33.0-dist \
  /nix/store/qpbk0yyyaf8d52q1v0hiapaqxpp11v00-python3.14-redis-om-1.2.0 \
  /nix/store/fxlk4adcj2va54j1pd2p0246jyhf3gxr-python3.14-gptcache-0.1.44-dist \
  /nix/store/4l64kqpmn7ymi394jcwzvkaqxx8amxfp-python3.13-gptcache-0.1.44-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.redis-om
- python313Packages.redisvl
- python313Packages.gptcache
- python314Packages.redis-om
- python314Packages.redisvl
- python314Packages.gptcache
- litellm

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.redis-om
- python313Packages.redisvl
- python313Packages.gptcache
- python314Packages.redis-om
- python314Packages.redisvl
- python314Packages.gptcache
- litellm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- litellm
- python313Packages.gptcache
- python313Packages.redis-om
- python313Packages.redisvl
- python314Packages.gptcache
- python314Packages.redis-om
- python314Packages.redisvl
