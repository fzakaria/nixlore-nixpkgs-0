From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-treebeard: 7.0.0 -> 7.0.3
Date: Fri, 30 Oct 2026 21:26:07 +0000
Message-ID: <555953.c6533798450@nixpkgs.nixlore.dev>
In-Reply-To: <555953@nixpkgs.nixlore.dev>
References: <555953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555953#issuecomment-6533798450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 555953`
Commit: [`09fbf7ecf5b164cd927570eef1e2493d58738f47`](https://github.com/NixOS/nixpkgs/commit/09fbf7ecf5b164cd927570eef1e2493d58738f47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09fbf7ecf5b164cd927570eef1e2493d58738f47..pull/555953/head))
Merge: [`b0079e4e904cbadf56b1fe97e0339654cda3cd0e`](https://github.com/NixOS/nixpkgs/commit/b0079e4e904cbadf56b1fe97e0339654cda3cd0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41122034760/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzdjjk6gqgd355aql24fybsam7rfijay-python3.14-djangocms-alias-3.1.1 \
  /nix/store/243qxg055pdv9kavrz7a4b54zvljni7i-python3.14-django-treebeard-7.0.3 \
  /nix/store/y6lwqjc24lv3ypc6bmqh0lksqd7pilmx-python3.14-djangocms-text-ckeditor-5.1.7 \
  /nix/store/bvfz6s98fw0x5spfqn5hfjfq5w4mh8zc-python3.13-djangocms-alias-3.1.1 \
  /nix/store/xky5axj5jzqq6l75dq88zdrmqd3wp50h-python3.14-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/zw673wgb77nnlyq0zspj0r6pcn9pvaqn-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/l6pbvxnwsci62k1zwnv33ndfrbfnn6c8-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/7rhkzw1l8hdgs2j0hc5i634qk30n73pl-python3.14-django-treebeard-7.0.3-dist \
  /nix/store/3ccpv4k52sm0jx04z92wjaq9g53xykzz-python3.13-django-cms-5.0.6 \
  /nix/store/qv8kff6376hcdmrlp0wvbxxmryqz5nv4-python3.14-django-cms-5.0.6-dist \
  /nix/store/fqm54kgsv606zb90xv67h6nkz027k7kr-python3.13-django-treebeard-7.0.3 \
  /nix/store/5a1rc93yq2vaj2y14pcb1p804sgxg59n-python3.13-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/ia67zj638vsgczmqf71ynz9x3ba9sz4g-python3.14-djangocms-alias-3.1.1-dist \
  /nix/store/ra4rjn9vy6p7mi84ib6l15cq495g6nfq-python3.13-django-treebeard-7.0.3-dist \
  /nix/store/8fly8z29vli8mrd507ya6dzzidrpmbsy-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/ihdlax2rlhl4bww5gh9gp7n416i8wm91-python3.13-djangocms-alias-3.1.1-dist \
  /nix/store/7n7wazrpr9mk86wczmajdyb0w95rawci-python3.13-django-cms-5.0.6-dist \
  /nix/store/p58fricfj41ngpmqx6if2lqsxlls0jjf-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/pmcqksa043h04k80jcdfj1jysdys0sr2-python3.14-django-cms-5.0.6 \
  /nix/store/1cpc017j55jzif64qn5lvxdkfh9q4shr-python3.13-djangocms-text-ckeditor-5.1.7 \
  /nix/store/x08mrr1cjmjx8sbkpdwnjnwzdrhw0yl4-python3.14-django-filingcabinet-0.17-unstable-2026-05-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xa596ps0l89dqdqqab72smvlznxjh6as-python3.14-djangocms-text-ckeditor-5.1.7 \
  /nix/store/xfrs7rjkjzyjhc8hajvqyxh3v5rhbivh-python3.14-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/6xh9cq74iqwq3281899yk4i5m04aljhz-python3.13-django-treebeard-7.0.3-dist \
  /nix/store/hgxzck2s1glxnjyjxm0qxn2msfppiwgk-python3.13-djangocms-text-ckeditor-5.1.7 \
  /nix/store/6hxj59mj81czasmzpqb7s29mpgsyf07r-python3.13-django-cms-5.0.6-dist \
  /nix/store/qyziv9bzzwl7nvlqwz6hnky0h0dy6nkh-python3.13-django-treebeard-7.0.3 \
  /nix/store/9426wnqn7ya015nyk0v82wrqwxgmmsn8-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/5jjjn3748mxvhmfvr9pxwi0wsrnxzzz4-python3.13-djangocms-alias-3.1.1 \
  /nix/store/vwld9apx8z3xslcjvgjvlqp0gxdpyk01-python3.14-django-treebeard-7.0.3 \
  /nix/store/54qf59qqg0imiv50s142x1avnphy8mlp-python3.14-djangocms-alias-3.1.1 \
  /nix/store/hpzwgbsxq97ahksskwrl2dixzw216mk9-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/dsbsnsws8lfhv7ng8yf4wl6x9486hrq0-python3.13-django-cms-5.0.6 \
  /nix/store/2zvdqz16y8cy5c55p3gjaw4y3yglpsz8-python3.13-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/byj4sm9z1y3kj3fw6kfglwpwl9mdpr8q-python3.14-django-treebeard-7.0.3-dist \
  /nix/store/ag20id9dl0wjrzx4xr4hrqr6001b4l7g-python3.14-djangocms-alias-3.1.1-dist \
  /nix/store/ggjawwq7mj6vaa0f81qfccgv5gc8lf8w-python3.14-django-cms-5.0.6-dist \
  /nix/store/631z1yc01jzqn6nkan1lijz763wfckg0-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/pr5007443l5ial9l2vyyr7bjryrak0gg-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/cy9vl35gqvfivsy6c0sfqd03qplbbgfq-python3.14-django-cms-5.0.6 \
  /nix/store/0ipvizw4j3d13fj1cqi83sak56bi0z0q-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/5cgm6ncfpcpd9fp5b409snifxskl74n4-python3.13-djangocms-alias-3.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3llz9vlxwbdimfja8xxrclk3r7xbl00l-python3.14-django-treebeard-7.0.3-dist \
  /nix/store/v29ybcn4lw1xy0fkcl3paf97bjkidw45-python3.13-djangocms-alias-3.1.1-dist \
  /nix/store/8jp1iv472pabr98dddsy10a3jk22vwjn-python3.13-django-treebeard-7.0.3 \
  /nix/store/vh6jg2mfnakqbs590a61731rn3i2f9w3-python3.13-django-cms-5.0.6-dist \
  /nix/store/xcf8xp7n8938qxl7pw5fdlvqwc914lwv-python3.13-django-treebeard-7.0.3-dist \
  /nix/store/nvgf2n2cywr8ai6gg6bkdiimwydifyv6-python3.13-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/mc7kjzv85kh7fvkk1x06l75pmwvvvbsc-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/8s3xifmm05zl5nzbg2sk010zl3wwk865-python3.14-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/slzchpx7p097v3cvp6ai0kzjr4nwwgm9-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/1ghbjhh7i50v6qhg8fqi06czal77j713-python3.13-django-cms-5.0.6 \
  /nix/store/pw57pxnbn8mv05xwpk19h2n45rpq19q9-python3.14-django-treebeard-7.0.3 \
  /nix/store/x608mjj9ysy4y5a3mqd9xdi69kcqck83-python3.13-djangocms-alias-3.1.1 \
  /nix/store/nfbd2sdkjq0qf9461b8wy2af9vz96vaq-python3.14-django-cms-5.0.6-dist \
  /nix/store/y36p0dnfq55g5caj5m5zjfg7qa0pxdcc-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/1nfim6d288jvvbc5ds10x7n9vd785lqr-python3.13-djangocms-text-ckeditor-5.1.7 \
  /nix/store/jq0w9rlhf2v2w0iw4plmr18n7rxfkbiy-python3.14-djangocms-alias-3.1.1 \
  /nix/store/2ny5slwrlkkka0jjckc0ikfdy63pgmab-python3.14-djangocms-text-ckeditor-5.1.7 \
  /nix/store/xvyxc89i9z31fjrmy9racqv2r4b6i7l2-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/4jzqmx8d376sx0xzn5w1jy83vcw7nz8w-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/k783i41bmq9pjhm9z5fgf54g2185khp2-python3.14-django-cms-5.0.6 \
  /nix/store/wfdr06z9hwf15901809nnmbdxms3r8n2-python3.14-djangocms-alias-3.1.1-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 11 packages built:

- python313Packages.django-cms
- python313Packages.django-filingcabinet
- python313Packages.django-treebeard
- python313Packages.djangocms-alias
- python313Packages.djangocms-text-ckeditor
- python314Packages.django-cms
- python314Packages.django-filingcabinet
- python314Packages.django-treebeard
- python314Packages.djangocms-alias
- python314Packages.djangocms-text-ckeditor
- tandoor-recipes

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 11 packages built:

- python313Packages.django-cms
- python313Packages.django-filingcabinet
- python313Packages.django-treebeard
- python313Packages.djangocms-alias
- python313Packages.djangocms-text-ckeditor
- python314Packages.django-cms
- python314Packages.django-filingcabinet
- python314Packages.django-treebeard
- python314Packages.djangocms-alias
- python314Packages.djangocms-text-ckeditor
- tandoor-recipes

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 11 packages built:

- python313Packages.django-cms
- python313Packages.django-filingcabinet
- python313Packages.django-treebeard
- python313Packages.djangocms-alias
- python313Packages.djangocms-text-ckeditor
- python314Packages.django-cms
- python314Packages.django-filingcabinet
- python314Packages.django-treebeard
- python314Packages.djangocms-alias
- python314Packages.djangocms-text-ckeditor
- tandoor-recipes
