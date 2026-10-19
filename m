From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rjsmin: 1.2.5 -> 1.3.0
Date: Mon, 19 Oct 2026 10:05:26 +0000
Message-ID: <575834.c6264706841@nixpkgs.nixlore.dev>
In-Reply-To: <575834@nixpkgs.nixlore.dev>
References: <575834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575834#issuecomment-6264706841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575834`
Commit: [`5b2f28229400855870616167690184eacfba8046`](https://github.com/NixOS/nixpkgs/commit/5b2f28229400855870616167690184eacfba8046) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b2f28229400855870616167690184eacfba8046..pull/575834/head))
Merge: [`02fc23a83040d70852bc598e22c2cc85724c156d`](https://github.com/NixOS/nixpkgs/commit/02fc23a83040d70852bc598e22c2cc85724c156d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39232931131/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8qnf3222cm76clbbnwbv5mc9wzyd03i-umap-3.8.1-dist \
  /nix/store/ygqzl4pqiqrfkxdy7n5pq4x2nbswv0zz-powerdns-admin-2026.08.1 \
  /nix/store/dv803f28h97a0nq25sn6h7h3ikxgjxan-python3.14-hyperkitty-1.3.12 \
  /nix/store/lz270ra235zkxc4619yhqlvgfm7g4rdh-python3.13-django-compressor-4.6 \
  /nix/store/r63y4lgw9wmq36xj886giay55fx02w7s-python3.13-django-libsass-0.9-dist \
  /nix/store/kil6mc2zma3mk14w02xj648023qhbf88-odoo-18.0.20260420-dist \
  /nix/store/v5jbgb3s84jl7gmxgwnvzbfls75izzxa-healthchecks-4.4 \
  /nix/store/9pw6jx60dgjvz75n8ab9lxcp1pssxcgh-python3.14-django-libsass-0.9 \
  /nix/store/k67f2mva7szicdvr5bmv5xaimlm78cy4-umap-3.8.1 \
  /nix/store/py6g0pj40rfhgd285ki3a85l7376bx81-python3.13-django-compressor-4.6-dist \
  /nix/store/4ibd11az1disw80snla3421srr2fsiyv-python3.13-rjsmin-1.3.0 \
  /nix/store/gqshza2riyx7p1wrpfnw2vx42zkmw6p4-python3.14-rjsmin-1.3.0-dist \
  /nix/store/nmq9m00kfd4fq7nsmvgz6z2imvx2hgmq-pretix-2026.8.0 \
  /nix/store/fjhpbhkrq3ds828q8xslajsfjbgzxww1-devtoolbox-1.3.0 \
  /nix/store/f23ryvxqkjp6jdsrsqzdgdn1b67jnf16-python3.14-rjsmin-1.3.0 \
  /nix/store/j4z4gi4521mipx6sxfhf24id2nj64f1w-python3.13-django-libsass-0.9 \
  /nix/store/2x9qyfj602zrjl4jd8m4bdnrd2aqn1jg-python3.14-django-compressor-4.6-dist \
  /nix/store/9ii9yknnlf5c9sa352m11ixgy24s079s-odoo-18.0.20260420 \
  /nix/store/877ddgycf8gj11xxpd9mygq1qx3g4qcx-python3.14-django-compressor-4.6 \
  /nix/store/n51mxixmhfrg539jb3pgk705izgm9r13-python3.13-rjsmin-1.3.0-dist \
  /nix/store/ylz06i8hn5wpkyknj2znj038yik4nf8d-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/77amkaj2ljamc9lr57diq3mwl0kdcbvs-python3.14-django-libsass-0.9-dist \
  /nix/store/kwx51l6a2l8ns0ny69wr22qnwcc1lls0-pretix-2026.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3l3fxf0hybg1mswp6zswq5i68ddjhszi-python3.13-django-compressor-4.6 \
  /nix/store/xva9q6xdjinjcsg49p3dhwz39rl6c3vr-python3.14-django-compressor-4.6 \
  /nix/store/0ihaqdlj39yaqlkmpfwghfrxbx0s4v16-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/9wv3307cna3qi4r3ryksrs95bkz8gk7i-powerdns-admin-2026.08.1 \
  /nix/store/pcw06sxpzx8p3ghvqhydm92f5j55zjz0-devtoolbox-1.3.0 \
  /nix/store/q3fxzi02flk0grblgf9cz6qf863kfdmb-python3.14-django-libsass-0.9-dist \
  /nix/store/pwk0nkaa3h7b4bsxw039rmb3ar9v3z23-python3.13-django-libsass-0.9-dist \
  /nix/store/izl5zldxmsxxcsmw7xb430gkqcc6lmsm-umap-3.8.1-dist \
  /nix/store/bvsr8csgqa810alln2595sq6yxvnhni7-umap-3.8.1 \
  /nix/store/0wjy69c8sqnzv4k5axkwdnsbvjyxzd2p-python3.13-rjsmin-1.3.0-dist \
  /nix/store/fb7rs6wx51sx2qzhg2qdizhqvqn7c9ba-odoo-18.0.20260420-dist \
  /nix/store/wl48536za95a3n2nr7p3pnyc43f8kllj-python3.14-django-compressor-4.6-dist \
  /nix/store/bzjsyzw200qx7qc480yxiiqzqf24kd2x-python3.14-django-libsass-0.9 \
  /nix/store/6pq81rlv61shz402sm2bl04pr2mgcfv8-pretix-2026.8.0-dist \
  /nix/store/lbjyrk15vg2vhhh3z3xl8iq4cga0l6cz-python3.13-django-libsass-0.9 \
  /nix/store/bsv52ig5irj26msm2jra615pq195yda3-pretix-2026.8.0 \
  /nix/store/26f62rkzzlv2x5pah0y1d51lfb39s95k-healthchecks-4.4 \
  /nix/store/3wb1sf3d5gbz39vk2qamn4dqz1q2wb9m-python3.14-hyperkitty-1.3.12 \
  /nix/store/qdy9a3v9qwyxldjx6ziprhvxp7c7954z-python3.13-django-compressor-4.6-dist \
  /nix/store/1dnhbll00n31lsf6b0zbj20jsyid8kxy-python3.14-rjsmin-1.3.0 \
  /nix/store/34r3srvch2hd61dpd7bincs2vxfyqs0x-python3.13-rjsmin-1.3.0 \
  /nix/store/zl15q6xpfm39hmlhrfivagad4ckfb0ys-odoo-18.0.20260420 \
  /nix/store/qavy7scqrrcmdx9cyhir6ix7av3rvwx2-python3.14-rjsmin-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbclkm68qwfm7fz11jx06912qr25vzvw-python3.14-django-compressor-4.6 \
  /nix/store/97gc5whzcllf3dx09ml3hyl0npd8a5w1-python3.13-django-libsass-0.9-dist \
  /nix/store/wmysznpmkm8ap2myllc3iwy3z5kxhsxg-python3.13-rjsmin-1.3.0 \
  /nix/store/28ykac6q1wpvvwmil9nqz3csh6h43ja3-python3.13-django-compressor-4.6-dist \
  /nix/store/q3kjgdlcaz4z7djz0knrgsp51367bzli-python3.14-rjsmin-1.3.0 \
  /nix/store/66xvw17sb7jhh0nnrmaxp373k5lvjib1-python3.13-django-compressor-4.6 \
  /nix/store/kv9md5ln69zwi83hbbj9c83iy0sl0laj-python3.14-django-libsass-0.9-dist \
  /nix/store/qvq6l38r0bp5pggxw80p8q3nixnimf3m-python3.14-django-compressor-4.6-dist \
  /nix/store/fkrifiq28p41r4b22qb2v8a4wbl6bx8k-python3.13-rjsmin-1.3.0-dist \
  /nix/store/w6gxr2j9vlz45ima3nzsxh51wbwnw9w5-healthchecks-4.4 \
  /nix/store/il8aw2qmj14khhnq9f3fylbb2d35la2j-python3.14-rjsmin-1.3.0-dist \
  /nix/store/spfc01axhmwdvgs79bqdh045z52x8kws-python3.13-django-libsass-0.9 \
  /nix/store/chyrx92kcidhj0zn80k68igdjgj0d1a7-python3.14-django-libsass-0.9
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mailman-web (mailmanPackages.web)
- odoo19

  :white_check_mark: 13 packages built:

- healthchecks
- mailmanPackages.hyperkitty
- odoo18
- powerdns-admin
- devtoolbox
- python313Packages.django-compressor
- python313Packages.rjsmin
- python313Packages.django-libsass
- python314Packages.django-compressor
- python314Packages.rjsmin
- python314Packages.django-libsass
- pretix
- umap

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mailman-web (mailmanPackages.web)
- odoo19

  :white_check_mark: 13 packages built:

- healthchecks
- mailmanPackages.hyperkitty
- odoo18
- devtoolbox
- powerdns-admin
- python313Packages.django-compressor
- python313Packages.rjsmin
- python313Packages.django-libsass
- python314Packages.django-libsass
- python314Packages.rjsmin
- python314Packages.django-compressor
- pretix
- umap

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- powerdns-admin

  :white_check_mark: 7 packages built:

- healthchecks
- python313Packages.django-compressor
- python313Packages.django-libsass
- python313Packages.rjsmin
- python314Packages.django-compressor
- python314Packages.django-libsass
- python314Packages.rjsmin
