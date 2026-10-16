From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtach: cleanup
Date: Fri, 16 Oct 2026 08:11:54 +0000
Message-ID: <477356.c6211096845@nixpkgs.nixlore.dev>
In-Reply-To: <477356@nixpkgs.nixlore.dev>
References: <477356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477356#issuecomment-6211096845
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 477356`
Commit: [`8ef9b256c19be57222d12d71afd8733befdbd0e9`](https://github.com/NixOS/nixpkgs/commit/8ef9b256c19be57222d12d71afd8733befdbd0e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ef9b256c19be57222d12d71afd8733befdbd0e9..pull/477356/head))
Merge: [`313ac63d533dafa5d4a01c6185788818bda64b62`](https://github.com/NixOS/nixpkgs/commit/313ac63d533dafa5d4a01c6185788818bda64b62)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38868742270/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apnn9fdin36fyvmyglcvb6r22mc6ygff-notmuch-0.40-bindingconfig \
  /nix/store/3vdh5s548c3vm896ki6g11jacfjq6493-notmuch-mailmover-0.8.0 \
  /nix/store/93v7j5ar6zbzcyic97p2clq9af19614n-python3.13-notmuch2-0.40-dist \
  /nix/store/zjfm23zykrkld6yf78b7phrhzfpks8ki-notifymuch-0.1 \
  /nix/store/39x5wq7kkqfixfkyyy24phcazxc28q8m-python3.14-notmuch-0.40-dist \
  /nix/store/ir72ig7gna5n0bgankzi4d25haqw8nfr-python3.13-notmuch-0.40-dist \
  /nix/store/wfr9i1rfgkfxw3zc3hf3jx047ghsrd0z-afew-4.0.2-man \
  /nix/store/r821qlivydkhz255v79r9spjkh3id68z-notifymuch-0.1-dist \
  /nix/store/v58x68y3dlbvm0qby8b01qhil78ni1ay-meli-0.8.13 \
  /nix/store/fnjvfc144xxg0sv68skws4llx88aicsg-python3.14-notmuch2-0.40 \
  /nix/store/77pk1ix0r3m9gx4dwbv25f7az5s2ppj7-lieer-1.6-dist \
  /nix/store/vv0vk4z5nrp3rfr69wqpnm5w0n1b4h4j-lieer-1.6 \
  /nix/store/mp5icnn4r2mb68dsxy802ay15mgd0gjh-neomutt-20260616 \
  /nix/store/3416imrdp6kc82xlmpjlxgp03l7yr9ff-dtach-0.9-unstable-2025-06-20 \
  /nix/store/wjcxq3lc7w56gpzf1np9mm7r3wfy0ldy-afew-4.0.2-doc \
  /nix/store/a4k721cx67ad2b230yj5advfnw8vs1hv-muchsync-7 \
  /nix/store/2qil91c4y8aqfw96zdkxaglwdc85b8vi-afew-4.0.2-dist \
  /nix/store/fdr7dk88iqlpjafha4wibmw1ri3zbj1f-notmuch-0.40 \
  /nix/store/yisiwfdmaqsyknqr9g6k11vm433pnshv-vimplugin-notmuch-0.40 \
  /nix/store/wqrfrsf5pfqqjc7ryddgbgz8an0dc45i-alot-0.12 \
  /nix/store/a99rfs5hsk25y3ah9gawsmyl2jpabbfq-afew-4.0.2 \
  /nix/store/a7iw61y9k3nsbq40lrigzpbddbwswnzv-alot-0.12-dist \
  /nix/store/7zv2s78byk5vxja13cyh623i24axd0lx-notmuch-0.40-emacs \
  /nix/store/r5janf93db7w3iygfbg230kjjxlban3l-notmuch-0.40-man \
  /nix/store/vv139xgljyd7wis6h48i613i68d1xila-python3.14-notmuch-0.40 \
  /nix/store/x0h2f5974p25bp6kwafsa2ygdmlawfn1-aerc-0.22.0 \
  /nix/store/1gq113lmga0q0lhp5alb0sy3lyxavakl-python3.13-notmuch2-0.40 \
  /nix/store/15qfiwfv3f8xvvz31ylr95q3va48skb1-notmuch-0.40-vim \
  /nix/store/8zlq0405m42bdmas00mnpccs2danmcqb-notmuch-0.40-info \
  /nix/store/5m5hycch3vpr3zxgglzxslxb4v5wvqjq-astroid-0.17 \
  /nix/store/175l18s5pfj7khclsxvrbfql2jwyfflv-notmuch-addrlookup-10 \
  /nix/store/jf5j993iqc6zbfnr23l7as2v10i4s6zg-notmuch-0.3.2 \
  /nix/store/30m3fwy1lqacv5y61c95aycfniiml5zl-mujmap-0.2.0 \
  /nix/store/ys673gd57kbx1szvkh7mfvx1k91fw8m2-python3.14-notmuch2-0.40-dist \
  /nix/store/dyirqzm6vsh20z2mqfhwikl9v1j2lcmn-python3.13-notmuch-0.40 \
  /nix/store/p4jd4fnyda6x5b5gs39axwbiyr4qckkx-notmuch-0.3.2-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bx1lm70lad3qbrilh0wpip6zgl6il13r-mujmap-0.2.0 \
  /nix/store/x5fgd2yrxahn8hp6ysgqpi5nyfbvb18w-alot-0.12 \
  /nix/store/fl8g1jrddicx2yg60badn95pvanqz08d-aerc-0.22.0 \
  /nix/store/pfdhyxqn4r6ka576a7iim9ip7zg2dsl9-notmuch-mailmover-0.8.0 \
  /nix/store/zqr4z3rv9mk3d4wyzhmdrrr5rxga8la0-notmuch-0.40 \
  /nix/store/pww53ln25cz3ilfbh706lqrrli4f5358-vimplugin-notmuch-0.40 \
  /nix/store/m6933mamqswp0n4mc2n5x5j4n4p47h3d-notmuch-0.40-bindingconfig \
  /nix/store/r7lc23frl6jabp4bw58nk90kngha3y4y-python3.13-notmuch-0.40-dist \
  /nix/store/427509ynv89sbdkhhswgld3p1np00gxf-notifymuch-0.1-dist \
  /nix/store/nd1sjjrga9q1ki1r789jnkhiswf386l9-afew-4.0.2-doc \
  /nix/store/67h5pgjd45lsp199pbi0dqn4s0bd81rd-neomutt-20260616 \
  /nix/store/3d8h77r9rz6xh0a06g6z5gqr2fqi6lyk-notmuch-0.40-emacs \
  /nix/store/1n9ggyzkkmrp6pbh9nzwz7aq4029blw8-afew-4.0.2-dist \
  /nix/store/155qihxjcc625zdw0nkyfz09bmlq434q-notmuch-0.40-vim \
  /nix/store/slyfd10rpsd684bsbihjscrb3szhc9ml-notmuch-addrlookup-10 \
  /nix/store/lhmxrhgi53bn7my228q23dasvvydvrvi-python3.14-notmuch-0.40-dist \
  /nix/store/p074kic2cmpkjjph9m47i7scv972k881-alot-0.12-dist \
  /nix/store/31sq4sj5hp9l3vk3jxixwkaqs9xwkhyi-afew-4.0.2-man \
  /nix/store/lxq1rjwqzdznk9g578ah0pk4753s0riq-python3.13-notmuch-0.40 \
  /nix/store/ig0wkw73c7k2syf1c0bcqr2vcbbnsl6f-python3.14-notmuch-0.40 \
  /nix/store/r30wpgmafgb8f3pk14nljyj3sx4j6hrw-astroid-0.17 \
  /nix/store/hixsiqrwzqzyzdqf9fx540r3q249cx04-dtach-0.9-unstable-2025-06-20 \
  /nix/store/bnpk3dc4rzmgk7d0nvak53mnqjv241sy-muchsync-7 \
  /nix/store/2zaa8wvy1bg8mjv67hfb58nkrh8ap5m1-lieer-1.6-dist \
  /nix/store/spqvwvz19mm4rbz4mdkv17flapikxfdb-notmuch-0.40-info \
  /nix/store/mjwj30fi4nhs3630h61z1r9x1xx37817-notmuch-0.3.2 \
  /nix/store/fjx5g9v7wlq4s9vka770dfw7133k7vz1-meli-0.8.13 \
  /nix/store/gsq5djzbjvj68d92r0hp9v1gjdy9l5n9-python3.13-notmuch2-0.40-dist \
  /nix/store/8nm892fygzzky7zcmg7jmh42i2xa8pmd-python3.14-notmuch2-0.40 \
  /nix/store/9jvzm4si87qbqs7vj2gkzqyvwyxqaiax-notmuch-0.40-man \
  /nix/store/gq1hrkmncakdlvs23ldk011vcp8r09rz-python3.14-notmuch2-0.40-dist \
  /nix/store/2pa8wfsiwglj6vafhcyjxrpmpbpcgn82-afew-4.0.2 \
  /nix/store/a0m3bvp3wv68208h4v9jl3whk73q7xxm-notmuch-0.3.2-doc \
  /nix/store/7sa615cfpwnvnjv24sd9msx9q8qnjy7f-notifymuch-0.1 \
  /nix/store/7ii613blf7p3d4imqppj6a8x36y01mi3-lieer-1.6 \
  /nix/store/bkc8m3xq61d4xnscqkb46w96jh00j0xm-python3.13-notmuch2-0.40
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4vj120yn7g0rsfj8n1wdsyiwal29jpx-dtach-0.9-unstable-2025-06-20
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- aerc
- afew
- dtach
- haskellPackages.notmuch
- alot
- meli
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.notmuch
- python314Packages.notmuch2
- vimPlugins.notmuch-vim
- lieer
- astroid

---
### `aarch64-linux`

  :white_check_mark: 20 packages built:

- aerc
- afew
- dtach
- haskellPackages.notmuch
- alot
- meli
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.notmuch
- python314Packages.notmuch2
- vimPlugins.notmuch-vim
- lieer
- astroid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dtach
