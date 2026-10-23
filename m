From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-treebeard: 7.0.0 -> 7.0.3
Date: Fri, 23 Oct 2026 06:46:55 +0000
Message-ID: <555953.c6359195783@nixpkgs.nixlore.dev>
In-Reply-To: <555953@nixpkgs.nixlore.dev>
References: <555953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555953#issuecomment-6359195783
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555953`
Commit: [`8dc70a70b0eee38af36daec8eb006522d4c603df`](https://github.com/NixOS/nixpkgs/commit/8dc70a70b0eee38af36daec8eb006522d4c603df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8dc70a70b0eee38af36daec8eb006522d4c603df..pull/555953/head))
Merge: [`571e81ce50ed08f8e13819034ec7c2ecbc335cc8`](https://github.com/NixOS/nixpkgs/commit/571e81ce50ed08f8e13819034ec7c2ecbc335cc8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39912451782/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahmqil0jlm3h2y5286nd2bz67alhmg45-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/13y4314x97ayaby8lc23fjpq6q75y22f-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/7zjms9y13ms9n979vk4gmwk18w64xh5w-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/8c2bvq8k5w2mskigh676nibpyqy0l41j-python3.13-django-treebeard-7.0.2 \
  /nix/store/7v443z3dkkpmwv2143nmc6fjhkdv4b7q-python3.13-djangocms-alias-3.1.1-dist \
  /nix/store/hy1r1ppv5jncdpxnhdkja78qjf1h9k5s-python3.13-django-treebeard-7.0.2-dist \
  /nix/store/abm2ri83izzfx9i6qybzsafmzwja5x81-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/00gvz0lp54ln0dqwk6i2gn6z615xp1lb-python3.13-django-cms-5.0.6-dist \
  /nix/store/jxrddih27vs7gx5ravy2sbs050i1cd4v-python3.14-djangocms-alias-3.1.1 \
  /nix/store/h86dgxmkbls3xihqvz79dvspz452j96q-python3.13-djangocms-alias-3.1.1 \
  /nix/store/j8hhwjw5fvpki45d4gj12adnbkfpj0vi-python3.14-djangocms-text-ckeditor-5.1.7 \
  /nix/store/8wsz4w1g66zxj9lb24244m6ddz4yi2a4-python3.14-django-treebeard-7.0.2-dist \
  /nix/store/77a3nipc78kmjh56qn212q1a82srsrdv-python3.14-django-cms-5.0.6-dist \
  /nix/store/4dh03zv61ihs1pg4c7y4ig09by8dsh17-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/izdg92a2p0ck483plk9nrihvqbki32k3-python3.13-django-cms-5.0.6 \
  /nix/store/zr7s9ngs4wv9l6368znjlm0v0xj2gkh5-python3.14-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/hapc3rm9ih48fqcxfqncvmcsda8kxlrs-python3.14-django-treebeard-7.0.2 \
  /nix/store/npldzd2aisd5xx1fpy31b54d2anx82sk-python3.13-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/ffclfz2446i1g6b63ws9czivnpc07drr-python3.13-djangocms-text-ckeditor-5.1.7 \
  /nix/store/0m1hxhn563ry3d1v34rq9dnm7sq2vinn-python3.14-djangocms-alias-3.1.1-dist \
  /nix/store/q82c83vgdcvgshjsmv1v26xzv3056pqp-python3.14-django-cms-5.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pjljvi2mnnd7c4cmcka874975npcisyx-python3.13-django-treebeard-7.0.2-dist \
  /nix/store/9pd0nvnyx7c0dljhsq7s22fra9wb9kj5-python3.13-djangocms-text-ckeditor-5.1.7 \
  /nix/store/jkb3bq0rfdazdmbqza0rwsxr9q0yfa2y-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/0hwzd8b8ghd5glsyx5vjzqc28dkcaj57-python3.13-django-treebeard-7.0.2 \
  /nix/store/ilzv2ic02nqp84nk18jvz9cfy2ra2ni4-python3.13-django-cms-5.0.6-dist \
  /nix/store/b3y1d6mw88ynq2p6ancy0kd4b22fd1l3-python3.14-django-cms-5.0.6-dist \
  /nix/store/yfk8vk6j81z4b1cp041bzzm9xlykxy4i-python3.14-django-treebeard-7.0.2-dist \
  /nix/store/ga44qvlafp50phn94m9mhj7530ygzxpc-python3.13-djangocms-alias-3.1.1-dist \
  /nix/store/w3dblx9x231l071wxakvsfxf42iid193-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/z14qiyal4zp1bq0lk4rq8868q4fb7p6q-python3.14-djangocms-text-ckeditor-5.1.7 \
  /nix/store/cz33zql0p4zxgxq6c84s557ws2hy4dh0-python3.13-django-cms-5.0.6 \
  /nix/store/wpwl7hizhyqas1x2xw6q1dv7djvyxgrv-python3.14-djangocms-alias-3.1.1-dist \
  /nix/store/i2fdp48gipgsk9p7xbbqyi0v3fmjd7zr-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/m8mk6q9ga3cyxnprj3b1zjv85381f83c-python3.14-django-treebeard-7.0.2 \
  /nix/store/14cr4wg5bap52518awhd9rgdm2gmfb6v-python3.14-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/4wxk4xibqbgxv00mm09cw5pnnnxs7kj0-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/kxh5knfdhw0vzmm2c491j03s51yjn8r4-python3.14-djangocms-alias-3.1.1 \
  /nix/store/k76m1ak6gw6wyjknqs1v4mid3z8qnnig-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/p16v0p5r5xzp66r87rq3c9p6bnms99jd-python3.14-django-cms-5.0.6 \
  /nix/store/y5sdswvg0n9zdhcbv55yv59vn4fqq3xd-python3.13-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/mdzgby3w2nbarldp0mfyywa77zvsqway-python3.13-djangocms-alias-3.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9gq2szfsvrn78s5prkx56j1wrswvzks5-python3.14-django-treebeard-7.0.2-dist \
  /nix/store/5zvi8s4wsj446zz9d191rpnaf41hpz9q-python3.13-djangocms-alias-3.1.1-dist \
  /nix/store/kc930206fl2d1vdn96hn1471c33r48dl-python3.13-django-treebeard-7.0.2 \
  /nix/store/299yjq1zpgq9ajxz4k21vk30q73rr7mn-python3.13-django-cms-5.0.6-dist \
  /nix/store/s14fw4qfg47ny735872jk96m3xq1hs1f-python3.13-django-treebeard-7.0.2-dist \
  /nix/store/fb0jayam8ywsmy2l303ly9vhamxm4ajw-python3.13-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/kr63dwviazggrgjacrsg1lmdzndy25dk-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/3lap2h49kcdhkdjmrjzkbwik38y84zyb-python3.14-djangocms-text-ckeditor-5.1.7-dist \
  /nix/store/bga0n0psami4i82210r6bwcviygcdl6a-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/8lqm4rrg37nlphvrbwhbs3nq9f6vs3pa-python3.13-django-cms-5.0.6 \
  /nix/store/5pdsndvhsxdjsb6cp50y0c9v2mv0kdn1-python3.14-django-treebeard-7.0.2 \
  /nix/store/i0iiscnsl2hixrld8kphjv0pvr6w54p4-python3.13-djangocms-alias-3.1.1 \
  /nix/store/jajaqjya52d3bpigxd246bs0apd0jpii-python3.14-django-cms-5.0.6-dist \
  /nix/store/xqm24f9zki5x34nxmbclkdng0i4mvx6z-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/lpvcnnyp3bqsa2q1jihrsg2n9r6fz034-python3.13-djangocms-text-ckeditor-5.1.7 \
  /nix/store/k9h8qqyks2mwa2sd1dddqv7nqdyn6i87-python3.14-djangocms-alias-3.1.1 \
  /nix/store/zvsdq3azbzvwxixpddra4x7jb3saxaj7-python3.14-djangocms-text-ckeditor-5.1.7 \
  /nix/store/qjdvm4d86apgjk2kd51lrzqk9x8np5c7-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/4nmaq8iklyjrdhy1qv2kmy5bj3j4bm80-python3.14-django-cms-5.0.6 \
  /nix/store/4aa8ncy33mmr2wqb6yzfb3gqym8v7ri8-python3.14-djangocms-alias-3.1.1-dist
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
- python314Packages.djangocms-alias
- python314Packages.django-treebeard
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
- python313Packages.djangocms-text-ckeditor
- python313Packages.django-treebeard
- python314Packages.django-cms
- python314Packages.django-treebeard
- python314Packages.djangocms-alias
- python314Packages.djangocms-text-ckeditor
- python313Packages.djangocms-alias
- python314Packages.django-filingcabinet
- tandoor-recipes

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- froide-govplan
- tandoor-recipes

  :white_check_mark: 10 packages built:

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
