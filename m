From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 2.6.4 -> 2.7.1
Date: Thu, 22 Oct 2026 18:01:50 +0000
Message-ID: <563007.c6347671246@nixpkgs.nixlore.dev>
In-Reply-To: <563007@nixpkgs.nixlore.dev>
References: <563007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563007#issuecomment-6347671246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563007`
Commit: [`687f408c6c4b5083e63a5b4483b85a01cf0a0919`](https://github.com/NixOS/nixpkgs/commit/687f408c6c4b5083e63a5b4483b85a01cf0a0919) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/687f408c6c4b5083e63a5b4483b85a01cf0a0919..pull/563007/head))
Merge: [`8985b8e3dc307cd5b4a3544359faba6ab5743c2d`](https://github.com/NixOS/nixpkgs/commit/8985b8e3dc307cd5b4a3544359faba6ab5743c2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39826483781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xjavakdbdjxhnxdmhl664x3jvka1ra3-python3.14-reactionmenu-3.1.7-dist \
  /nix/store/n59xzmxcziq3gbzqw7wv00icg520sh0v-python3.13-reactionmenu-3.1.7-dist \
  /nix/store/716yva1l466qk30s1gp0w64nn9ndnhd0-python3.13-discord.py-2.7.1 \
  /nix/store/9myjcv2al9bbap2aamyljnv6qkn9jfxz-python3.13-reactionmenu-3.1.7 \
  /nix/store/zxbhnqav3sx3x0n0l6k76mh8y1kq4xli-python3.14-jishaku-2.6.3-dist \
  /nix/store/0nwphq87xxvqs9xps5zjqchmvmzvy4d2-python3.14-jishaku-2.6.3 \
  /nix/store/9iavapql1gd2dkks9v4ys604gd7w8kb3-python3.13-jishaku-2.6.3-dist \
  /nix/store/7f7n0fn8i4kbr8w7d8ylj72n1aajw4hp-python3.13-jishaku-2.6.3 \
  /nix/store/vazagd8lmdi9yf6xvkdnn711v988gs57-python3.14-discord.py-2.7.1-dist \
  /nix/store/4z11p47i6f4w1spn67mgxs01kw6w020m-python3.14-discord.py-2.7.1 \
  /nix/store/rw8j54g22knf7912w2h705j3c3jc9qcs-python3.14-reactionmenu-3.1.7 \
  /nix/store/whwmx2v53llw3zbnsnldb7hvg5244sj7-python3.13-discord.py-2.7.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vi7qv1pad8yk0k1k4fannlhjqj1mry54-python3.13-discord.py-2.7.1-dist \
  /nix/store/a73dqkpvkhx0jxq67arr0dyv6skxx1hd-python3.13-reactionmenu-3.1.7 \
  /nix/store/20pp2g70q17j5jmlmdb8lbvx5flxxapj-python3.13-jishaku-2.6.3 \
  /nix/store/7y6smaaf2ya4agsnn4y32azlvijlsnfa-python3.13-jishaku-2.6.3-dist \
  /nix/store/094cndawbizgp721mli9b6z6fs4qfs7p-python3.14-discord.py-2.7.1-dist \
  /nix/store/g7xvghyydkyi0fdmqv6lqxwjdjfy3lab-python3.13-reactionmenu-3.1.7-dist \
  /nix/store/4as7lgsf7cmyc5rg46irw5ggiv3726j1-python3.14-reactionmenu-3.1.7-dist \
  /nix/store/zxac04g651s4psgwh1qnal1dxdb9vyac-python3.14-jishaku-2.6.3 \
  /nix/store/s8b537masvhs1lb4ncpbf891zxryh7z4-python3.14-reactionmenu-3.1.7 \
  /nix/store/mq7grrxhbq4aiqvwi0b702n8qw812gj1-python3.14-discord.py-2.7.1 \
  /nix/store/5cfqq2399rkf4xj0vj9nv9brd85h9l1m-python3.14-jishaku-2.6.3-dist \
  /nix/store/dg003zpzyimp6961mwrzdpnph34mvnq2-python3.13-discord.py-2.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xczi2q7p8mfwwqbjm08k366ws3qnxnik-python3.14-discord.py-2.7.1 \
  /nix/store/vfgz3s5npzqx7i3l2s0f4bi2ikkdqxwx-python3.14-reactionmenu-3.1.7-dist \
  /nix/store/cdgm2dbb66nsm013ws0r8fp7qn61imjl-python3.13-reactionmenu-3.1.7-dist \
  /nix/store/9nqxd63askxc1ysyw6i2kf7b9bhqqllf-python3.13-discord.py-2.7.1 \
  /nix/store/zl71brmn674wqhhsdbqzsbnmkjlxmiwy-python3.14-reactionmenu-3.1.7 \
  /nix/store/nl60kqf22vji63i9vhfqp9jjaq12mq7y-python3.14-jishaku-2.6.3-dist \
  /nix/store/2mvgnjg5kk16qr9p9qkxvdn1ivqqp44r-python3.13-discord.py-2.7.1-dist \
  /nix/store/b4xn0f5k4r196y2p90xnj9xhqh5gsxa6-python3.13-jishaku-2.6.3 \
  /nix/store/yrm3k0kjlp2z264hrnizsnvh0ic243s7-python3.14-discord.py-2.7.1-dist \
  /nix/store/vk4wlpn93n8mh4fd2d7y8y4ggjqyrlja-python3.13-reactionmenu-3.1.7 \
  /nix/store/dp4h1smsxy1l8picbj424rlxd79437b3-python3.13-jishaku-2.6.3-dist \
  /nix/store/fjwdwps91klrsvzr8r45pkrp2fvxar29-python3.14-jishaku-2.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.discordpy
- python313Packages.jishaku
- python313Packages.reactionmenu
- python314Packages.discordpy
- python314Packages.reactionmenu
- python314Packages.jishaku

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.discordpy
- python313Packages.jishaku
- python313Packages.reactionmenu
- python314Packages.discordpy
- python314Packages.reactionmenu
- python314Packages.jishaku

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.discordpy
- python313Packages.jishaku
- python313Packages.reactionmenu
- python314Packages.discordpy
- python314Packages.jishaku
- python314Packages.reactionmenu
