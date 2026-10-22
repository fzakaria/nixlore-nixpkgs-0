From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20260822 -> 20261022
Date: Thu, 22 Oct 2026 05:56:15 +0000
Message-ID: <566222.c6333859784@nixpkgs.nixlore.dev>
In-Reply-To: <566222@nixpkgs.nixlore.dev>
References: <566222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566222#issuecomment-6333859784
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566222`
Commit: [`fee83eaeebb4d464bfa6990268a21b790a1340b8`](https://github.com/NixOS/nixpkgs/commit/fee83eaeebb4d464bfa6990268a21b790a1340b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fee83eaeebb4d464bfa6990268a21b790a1340b8..pull/566222/head))
Merge: [`e8f4531d961ccb2d5b71af8f9a363346f1df2cec`](https://github.com/NixOS/nixpkgs/commit/e8f4531d961ccb2d5b71af8f9a363346f1df2cec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39718497748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzgc1dj7cp8k3ri0rwgpcmnfkxrm9bwg-parallel-full-20260922 \
  /nix/store/dqr34wglfa6s31kbwlbg78r238hxfyfs-kicad-unstable-7aaaae9a36 \
  /nix/store/ypsi6v7axahvarx549zwsj9zkiqqlnjf-parallel-20260922-doc \
  /nix/store/3cb0ial81glhimxwcg30lsprxg63f1is-parallel-20260922-man \
  /nix/store/v2h992hbiiq9hii2797q3x944227w1kl-parallel-20260922 \
  /nix/store/9wk4f31llxrl0jim4q616bzmzanmyvm2-wikiman-2.14.1 \
  /nix/store/2nmyf2g5vkc215zdis0pzlp3qdg8n8s0-kikit-1.8.1 \
  /nix/store/r3igpgw1myfgg7n9210ymmx3wxxipszp-bash-preexec-0.7.0 \
  /nix/store/ypsi6v7axahvarx549zwsj9zkiqqlnjf-parallel-20260922-doc \
  /nix/store/99xbjdldw81cs6f7fpzn388lpk9srnz9-image_optim-0.31.4 \
  /nix/store/wqnvi235yp5nzdnp2yp7qxf5szf4sfh8-profile-cleaner-2.46 \
  /nix/store/aywv4z6nhcbd897jbbymmfjcg71v6am9-python3.13-crypt4gh-1.7 \
  /nix/store/i09v4b436hkf6h0vb2vlm0mnv1kc8i0g-kikit-1.8.1-dist \
  /nix/store/nkc257wydx80yw6y20cbxbxpiyhynjqs-python3.13-crypt4gh-1.7-dist \
  /nix/store/xv52k3mjkd94b8w2f8cazzvmqh7pzisy-scap-security-guide-0.1.82 \
  /nix/store/25k6gss3d17nyj6aswpp8jc8728j7lkg-python3.14-crypt4gh-1.7-dist \
  /nix/store/4dp8lmd57d24mv20985xmgwbh7gkvv0a-python3.14-crypt4gh-1.7 \
  /nix/store/8gr5rj588r3idhzba07w98ls1f56zisv-kicadaddon-kikit-library-1.8.1 \
  /nix/store/0h69gm6gv9672qiqkf7xvr95i0aipzpr-last-1654 \
  /nix/store/b4swps9mv2c6drgd0pyxs2jphmf10abm-adapta-gtk-theme-3.95.0.11 \
  /nix/store/602g7j8chyhjmyvpair0lhznmsp2xaf1-python3.14-crypt4gh-1.7-dist \
  /nix/store/5bm8mkm9dk4pbx4kszk5m7d4pcmh3k8y-devmode \
  /nix/store/7dpwing4i1ngvnqr8cr2irp61bsq3c4p-bats-1.14.0 \
  /nix/store/3dypvgka3avjr7602f0nq2w56ckfswya-kicad-10.0.7 \
  /nix/store/kl000ac212gl8kr2gy5az73bc0m1sy5c-kicad-testing-10.0-2026-10-07 \
  /nix/store/s5fmmp8h5pyvmy0i8xlj8aacqxjbds61-sonic-pi-5.0.0 \
  /nix/store/mi1zvgry6w38i2a2m4xac44k4wvyvhgb-packcc-3.1.0 \
  /nix/store/hjcibnbf1whfg0q89ahr1d6khhhlfbwc-kicadaddon-kikit-1.8.1 \
  /nix/store/8pl1abd221sj49wl2h79cqxili6z4xin-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/a9vvban899xqsag0ib3slg8rl09p7sgj-locate-dominating-file-0.0.1 \
  /nix/store/3cb0ial81glhimxwcg30lsprxg63f1is-parallel-20260922-man \
  /nix/store/dlq54rfxd8w1xr61wi20rlnvbg2fnxnd-python3.14-crypt4gh-1.7 \
  /nix/store/9av6d7sdzhcdl4as0xpl2m4szcz2x1jl-jpeg-archive-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jajfhy3bqqfzcb73zzlx58yrc92mbshp-parallel-20260922-man \
  /nix/store/f9q0in192iayb6bcvq5lsg2va2pdxhx8-python3.14-crypt4gh-1.7 \
  /nix/store/4xrinwvqbbcn6m625zb7xjyinzvsjig8-kicadaddon-kikit-1.8.1 \
  /nix/store/yfyi6i62f47ckclhk4b3ps9i99z567jy-sonic-pi-5.0.0 \
  /nix/store/j8lrrk6bcyqwvq8c5wbrsg3gi85n1skh-python3.14-crypt4gh-1.7 \
  /nix/store/r30a497i9wkd3686mfw2jc2nv6babrcd-kicad-unstable-7aaaae9a36 \
  /nix/store/jhgfl22gaxapbky67afh5caml99f0mj1-kikit-1.8.1-dist \
  /nix/store/6hmnxnx9m1sv7zhqkn8nx0106ian8zyc-packcc-3.1.0 \
  /nix/store/r4qpd0hd04ass4vkbcxs1hjxnwxfc5s6-bats-1.14.0 \
  /nix/store/j5pp4sgrdjv3k9ja42hdid1agna3v5y0-parallel-full-20260922 \
  /nix/store/5yzby6hv3jhpfxq5fyvhqdva6vzn5yi2-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/0qqyrc0asvnaiak9ll1475xgj7qjlm9v-python3.14-crypt4gh-1.7-dist \
  /nix/store/8hcfdyviwms62czn0r9zb5aw6w6p7mab-image_optim-0.31.4 \
  /nix/store/zzpbwinmiff0p2km03xn2qs4si7d2z6p-parallel-20260922-doc \
  /nix/store/8m96wd4jvnaqad3zd7znggc3b5smi1gw-jpeg-archive-2.2.0 \
  /nix/store/jpl8dv0c7czh1s16dqd5095qxivhj4h6-parallel-20260922 \
  /nix/store/zzpbwinmiff0p2km03xn2qs4si7d2z6p-parallel-20260922-doc \
  /nix/store/2dz5zlwacvz30q9llsvlk1ij6fb3mcv7-kicadaddon-kikit-library-1.8.1 \
  /nix/store/9jvpsjdm0q4bwsvflwcw5djp6zqvr6ac-wikiman-2.14.1 \
  /nix/store/2l8sgdpgadvhj9wnwill420jr0ys513n-profile-cleaner-2.46 \
  /nix/store/c8sjh1mcarwvp7v553shy9fbzyylg8sn-scap-security-guide-0.1.82 \
  /nix/store/jajfhy3bqqfzcb73zzlx58yrc92mbshp-parallel-20260922-man \
  /nix/store/cz07r0lxnlhc1jn91a4rhwqsgpryvwaw-adapta-gtk-theme-3.95.0.11 \
  /nix/store/blngp0wicpvsi3k3bg82sv013s6qnfqs-python3.14-crypt4gh-1.7-dist \
  /nix/store/l0g6z1wfpzisy5dqhar9p8xmg08z6959-kicad-10.0.7 \
  /nix/store/l2bmnnzjh9q5blfgc8qyxyxb1lk7bhqp-devmode \
  /nix/store/zcj1v9pw0v53q1clckqv91anc2sv1an9-locate-dominating-file-0.0.1 \
  /nix/store/f6b18bnhkjxc5y1fxhcd3plcagss0j4q-python3.13-crypt4gh-1.7 \
  /nix/store/kb3n5s56l975virqsz073p7f25pxf6jf-python3.13-crypt4gh-1.7-dist \
  /nix/store/vmm7ndcwbrvzw7frwknf5szk9ihkz0zc-bash-preexec-0.7.0 \
  /nix/store/95133ar3pq1igwzy90v9km8iygik9hcq-kikit-1.8.1 \
  /nix/store/yxrpykds1gkkgkbh1ryrk9ja9jsysvlk-kicad-testing-10.0-2026-10-07
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ixrd2s72ddwkr0zdcklpqz7dm7p8479-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/jm7vl37ga7sn31mbvzji9qh3bj5zy546-parallel-full-20260922 \
  /nix/store/k0hkr60zxmyigvh3pwl09dghdir8kng6-parallel-20260922 \
  /nix/store/xj5w77nbmrc3c4gz052886pjpjf686va-parallel-20260922-doc \
  /nix/store/ax8r80pmhlrrzsm9l7sv8hfvl42q0j2f-wikiman-2.14.1 \
  /nix/store/311678pi1mq6ppvwscf03h81ip6r2bdl-jpeg-archive-2.2.0 \
  /nix/store/mr2a3frwg1rrcx24aqlvlr34v9jny19r-devmode \
  /nix/store/p9xfpx9xdhh623i8d9mcvcw20s1sicr0-bats-1.14.0 \
  /nix/store/58zcp5w0qihs7hsm1dnl9hnriamn5r8y-locate-dominating-file-0.0.1 \
  /nix/store/7kmnlf2vk9zx24varj1vzp5q7q9q41cy-parallel-20260922-man \
  /nix/store/7kmnlf2vk9zx24varj1vzp5q7q9q41cy-parallel-20260922-man \
  /nix/store/ainzclg82wz49m6yy6b8q6zzdi15zrs1-image_optim-0.31.4 \
  /nix/store/2w77s9dqsbnjyf1vj47zrdykgs2dbnyl-bash-preexec-0.7.0 \
  /nix/store/xas898pkmm6gh99bxikdhamnqw2aqm1z-profile-cleaner-2.46 \
  /nix/store/pg6jai85mannw3i4v29agyxv0ahb4f3c-last-1654 \
  /nix/store/xj5w77nbmrc3c4gz052886pjpjf686va-parallel-20260922-doc
```
---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- bats
- bash-preexec
- crypt4gh
- devmode
- jpeg-archive
- image_optim
- kicad-testing
- kicad-unstable
- kicad
- kicadAddons.kikit
- kikit
- last
- locate-dominating-file
- packcc
- parallel
- parallel-full
- profile-cleaner
- kicadAddons.kikit-library
- python314Packages.crypt4gh
- adapta-gtk-theme
- python313Packages.crypt4gh
- sonic-pi
- wikiman
- scap-security-guide
- serenityos-emoji-font

---
### `aarch64-linux`

  :white_check_mark: 24 packages built:

- bats
- bash-preexec
- crypt4gh
- devmode
- jpeg-archive
- image_optim
- kicad-testing
- kicad-unstable
- kicad
- kicadAddons.kikit-library
- kikit
- locate-dominating-file
- packcc
- parallel
- parallel-full
- profile-cleaner
- kicadAddons.kikit
- python314Packages.crypt4gh
- python313Packages.crypt4gh
- adapta-gtk-theme
- scap-security-guide
- wikiman
- sonic-pi
- serenityos-emoji-font

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- crypt4gh
- packcc
- python313Packages.crypt4gh
- python314Packages.crypt4gh

  :white_check_mark: 12 packages built:

- bash-preexec
- bats
- devmode
- image_optim
- jpeg-archive
- last
- locate-dominating-file
- parallel
- parallel-full
- profile-cleaner
- serenityos-emoji-font
- wikiman
