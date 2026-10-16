From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoc: fix graphviz filter, use lib.getExe
Date: Fri, 16 Oct 2026 08:10:21 +0000
Message-ID: <574749.c6211072767@nixpkgs.nixlore.dev>
In-Reply-To: <574749@nixpkgs.nixlore.dev>
References: <574749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574749#issuecomment-6211072767
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574749`
Commit: [`c8c600fadac03a69ba158ce9dea1fdef4e6ded17`](https://github.com/NixOS/nixpkgs/commit/c8c600fadac03a69ba158ce9dea1fdef4e6ded17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8c600fadac03a69ba158ce9dea1fdef4e6ded17..pull/574749/head))
Merge: [`bbfdc2a35f6a39fda28d34b3884d30766733a950`](https://github.com/NixOS/nixpkgs/commit/bbfdc2a35f6a39fda28d34b3884d30766733a950)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38871095059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wd2lazlz89ilddcfhnxz0nyc9zhj23v3-clevis-22-man \
  /nix/store/yki0cslrx09y854w4jbvdvybsswbcixh-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/xhigi51ch9hqgffdnd9fqvlpf58ij4v2-tang-15-man \
  /nix/store/f7mp1axndj9rcj7341bqpk20d7yhk699-rep-0.2.2 \
  /nix/store/xsxd0n562acy9fkzd54zr6zh2vvkx9g8-tang-15 \
  /nix/store/kwf50ipg1bh9vg86635srwc93s2lqahp-luksmeta-10 \
  /nix/store/h4zlyig0ic346qlk775pynm6q3wc6x9i-clevis-22 \
  /nix/store/bvj06i5nxs2cs98slyqwxi6xsry3vqf1-asciidoc-full-10.2.1-dist \
  /nix/store/rym6vq3jzj5b85fjk9izblg2z57v834d-asciidoc-full-10.2.1 \
  /nix/store/1mcixkzil9ps20npk08sf9khj6lwj9wg-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/b1lx38043d19p5p50if5hr3y5xz9n2w8-disorderfs-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6w1cch27avc9vb630wbwi4jsfwa88174-tang-15 \
  /nix/store/vp0j26433pj1vl78haz4qjjldgyn187b-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/ffv7prdhs9ikzkx7lvhv98irixgx035z-tang-15-man \
  /nix/store/15jqyl6nxz2i0ldj593wq72g6ql5bwg8-asciidoc-full-10.2.1-dist \
  /nix/store/krsml7z89yc40805l2d1yigp0w4i8g9s-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/189wpz6y7v9qxsliixhk45jxjnmqsph4-luksmeta-10 \
  /nix/store/xwd498s1ilj6c0qplyjvav0a363dzrd8-clevis-22-man \
  /nix/store/ndgmxmyzlxcrl13s5vqx0lik0bp6qwhf-rep-0.2.2 \
  /nix/store/rnv98dkbmxkiqn8jcsvh0c1wy5vk23pv-asciidoc-full-10.2.1 \
  /nix/store/nswambgsly0vmj8xpz11ixkdhc61v3hr-clevis-22 \
  /nix/store/z9cagbpnya2w3wp2hkm9ypa6wf38smxp-disorderfs-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k8avhfshqlm8rnh1rzhakjglf3vgnjc5-asciidoc-full-10.2.1-dist \
  /nix/store/psib55hsp19ib4qsbg6a6ibxjk0l5y4p-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/v2vmzbm83gb7qjbzdvshxghk35yqi8d6-asciidoc-full-10.2.1 \
  /nix/store/9cfc4labnwwny8i9b0naihlz5zhd1cb8-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/w0i3jgxak47lg5i8fpplbqx37f6105az-rep-0.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- asciidoc-full
- disorderfs
- rep (kakounePlugins.rep)
- luksmeta
- tang
- asciidoc-full-with-plugins
- clevis

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- asciidoc-full-with-plugins
- asciidoc-full
- clevis
- luksmeta
- disorderfs
- tang
- rep (kakounePlugins.rep)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- rep (kakounePlugins.rep)
