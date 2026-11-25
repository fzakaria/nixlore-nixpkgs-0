From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFishPlugin: enable structuredAttrs and strictDeps by default
Date: Wed, 25 Nov 2026 23:38:05 +0000
Message-ID: <593115.c7177837023@nixpkgs.nixlore.dev>
In-Reply-To: <593115@nixpkgs.nixlore.dev>
References: <593115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593115#issuecomment-7177837023
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593115`
Commit: [`08737f901395cdba973bc80233f17ad403dd7bc4`](https://github.com/NixOS/nixpkgs/commit/08737f901395cdba973bc80233f17ad403dd7bc4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08737f901395cdba973bc80233f17ad403dd7bc4..pull/593115/head))
Merge: [`d3f5d4300edc55880e02998aa01a89a18dc4c71f`](https://github.com/NixOS/nixpkgs/commit/d3f5d4300edc55880e02998aa01a89a18dc4c71f)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/45722201889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/gkg10vjvzzvp6h1dmxz9lm24n144r088-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-09-29 \
  /nix/store/7fhp2dgq3y1w58gibq1yamwxxj8cq4y0-fishplugin-colored-man-pages-0-unstable-2022-04-30 \
  /nix/store/0v85fwa6rnj8h32d8vywwphjd4349hfw-fishplugin-fish-you-should-use-0-unstable-2022-02-13 \
  /nix/store/klaj7icy3g0sqpr26i3kywvjk1bxc9wl-fishplugin-bass-1.0-unstable-2023-12-17 \
  /nix/store/dywddgc0zbh9mvv7nz283xbjwz67dc8a-fishplugin-clownfish-0-unstable-2021-01-17 \
  /nix/store/fc4hyfnj6vcr100wndrbv1q3123czl9l-fishplugin-fishtape-3.0.1 \
  /nix/store/5vmd35svrg4i7x431882wmfdvmhljyn6-fishplugin-fish-git-abbr-0.2.1-unstable-2023-06-19 \
  /nix/store/lcfjvvlz1hphbzn7yly17zw1i90xn369-fishplugin-wakatime-fish-0.0.6 \
  /nix/store/wm484d5rfw0hg8rz89knzhw6mw32hq2j-fishplugin-fzf-0.16.6-unstable-2021-05-12 \
  /nix/store/353ykmcd29xmppg1cxk06g6vzbxnqaz1-fishplugin-github-copilot-cli.fish-0.1.33.1 \
  /nix/store/0siydsqqh9lpr4xfd3iz1b6z6h3k5x8l-fishplugin-autopair-1.0.4 \
  /nix/store/sh4n69i4kp3nbbx7hq7fyhr3mwr0q98j-fishplugin-fish-bd-1.3.3 \
  /nix/store/02aayjk8fph74rimqkimn0jqjc5wvh6p-fishplugin-fishtape-2.1.3 \
  /nix/store/qclncqz9ffr0ss3ycsxd4l7b1f6b7bss-fishplugin-transient-fish-0-unstable-2024-03-10 \
  /nix/store/zw55zr0il59jjjn3ssm1syg1sp7il266-fishplugin-async-prompt-1.3.0 \
  /nix/store/6kjcbd8903c1v19yvizyi2186kpj93bb-fishplugin-gruvbox-0-unstable-2021-10-12 \
  /nix/store/3bg4c6l8v1g44s4qizqs739gghlgrx52-fishplugin-ai-0-unstable-2025-02-14 \
  /nix/store/g34skmbggczgg6yxzi2dl9y05iq3xl97-fishplugin-macos-7.3.0 \
  /nix/store/d8pqr6fhr2n4yrbgfl6cfbqs8aghqwr1-fishplugin-plugin-git-0.4 \
  /nix/store/j8pmmmc5r3awhqnm1wqb1lnk67n4zgdb-fishplugin-hydro-0-unstable-2026-02-24 \
  /nix/store/pnlsri631hgz91b9a2dxxvpvxa9kghzz-fishplugin-pisces-0.7.0 \
  /nix/store/8wxfr12jndcyg4pmdma3h5g49kqknwvx-fishplugin-fzf.fish-11.0 \
  /nix/store/zfx5skpsawajclps2jyl7k1xf77jsd44-fishplugin-aws-0-unstable-2023-08-03 \
  /nix/store/mbr15pdc90lrl76z6qgq0mhnli3gpr3d-fishplugin-pure-4.19.0 \
  /nix/store/4f9zvpspxiffhzsw7ahj3ybfcfrznr7w-fishplugin-done-1.21.1 \
  /nix/store/y8z1v131jg5fy3rhn231z24smx8ymvn2-fishplugin-tide-6.2.1 \
  /nix/store/8hry3s964lfnidl50dyhp34fvm94kkyw-fishplugin-grc-0-unstable-2022-05-24 \
  /nix/store/a5w1haax9sw12550f842nbr0rdsag8zr-fishplugin-z-0-unstable-2022-04-08 \
  /nix/store/h3hmv7mnbk6254dww0wdvws61dcsjznw-fishplugin-fifc-0.3.4 \
  /nix/store/2and12mg1w51c111f56ivjns0m2m258w-fishplugin-sponge-1.1.0 \
  /nix/store/rc8yxaknwkvap4s18fybiwlm9zdrlmix-fishplugin-puffer-1.1.0 \
  /nix/store/cckmlwwkg3mc1qwkn4323slyrnfgq71p-fishplugin-forgit-26.11.0 \
  /nix/store/gnxdg38cc760b3nsxh9g2dwjpi7ps394-fishplugin-fishbang-0-unstable-2025-01-10 \
  /nix/store/k6fp8vs77wic3j6yspraidk460hd78lj-fishplugin-bobthefisher-0-unstable-2023-10-25 \
  /nix/store/vamkxna84zvmq5brpyr8kdfsyxl1zhb1-fishplugin-foreign-env-0-unstable-2023-08-23 \
  /nix/store/ahygidm29ngkk1yvqaddbm16iwwkq22d-fishplugin-humantime-fish-1.0.0-unstable-2022-04-08 \
  /nix/store/an625bz36j7iiqfs7pshrl8fmn864hyz-fishplugin-nvm-2.2.18 \
  /nix/store/xzc00vc7b1pgfx50rpnawg1cjmpws016-fishplugin-spark-1.2.0 \
  /nix/store/jl8fpd5qvnfpfhj5k4mznianam7df9f9-fishplugin-plugin-sudope-0-unstable-2025-09-16 \
  /nix/store/i86karnggwdnnwbi99xk94brlpf7gzx7-fishplugin-bobthefish-0-unstable-2026-05-20 \
  /nix/store/kb2367x7gpww2il90ll65maz5zv3hkqd-fishplugin-bang-bang-0-unstable-2023-07-23 \
  /nix/store/ygqk6wsvpb843kd46r8cn157d4qw1yka-fishplugin-sdkman-for-fish-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/gfmsy18wmsff32cgm175p8ibz6dsnjrk-fishplugin-ai-0-unstable-2025-02-14 \
  /nix/store/hwqrar88l1m5f9kh8f4wv725rph8zgjl-fishplugin-pure-4.19.0 \
  /nix/store/vr5nrd98j042cxdyp9pzm981djq1i4cf-fishplugin-github-copilot-cli.fish-0.1.33.1 \
  /nix/store/yyb5ys1wjdkc25qialn6k6hxhd4vz8sy-fishplugin-bang-bang-0-unstable-2023-07-23 \
  /nix/store/i4k563iy9bjg3m5h97yk22bi5n4z7b2x-fishplugin-spark-1.2.0 \
  /nix/store/3750bvmxmfg0v6wxadr8f9lv3ivprh49-fishplugin-humantime-fish-1.0.0-unstable-2022-04-08 \
  /nix/store/3zg43rnwpwb40xqahf1d3y0jvsyv83zv-fishplugin-fishtape-3.0.1 \
  /nix/store/b0p48lrvvfgk8qfz2af6fd0rzh06l3bz-fishplugin-fish-bd-1.3.3 \
  /nix/store/zwmx7gm9q0q0s3hxz2cmk0cxim1fwjzm-fishplugin-fifc-0.3.4 \
  /nix/store/cyh0vsrmd5vzsi7hzr3cz7npbrajfgbx-fishplugin-grc-0-unstable-2022-05-24 \
  /nix/store/xkq6q65h8z9cpg10bcyp37pwmyl38xfi-fishplugin-forgit-26.11.0 \
  /nix/store/sa5rqpcq9pkr10d6ylh377ciadc2qf36-fishplugin-fishbang-0-unstable-2025-01-10 \
  /nix/store/zz71kwmw0v6halz6pbl39dpzzndj1802-fishplugin-gruvbox-0-unstable-2021-10-12 \
  /nix/store/d4znr6zqmlabw6ffsp9bix28vd2rv8f0-fishplugin-fzf-0.16.6-unstable-2021-05-12 \
  /nix/store/3j1lilpm2fw73d8200p707dkwlrgvi81-fishplugin-colored-man-pages-0-unstable-2022-04-30 \
  /nix/store/ffqf0s0jpfcvysv0y3rd6bzid1gv2m5i-fishplugin-transient-fish-0-unstable-2024-03-10 \
  /nix/store/dr95zpry87gmwcvb0ka9bf45n3yyhh0d-fishplugin-puffer-1.1.0 \
  /nix/store/7m3wwlixikllhk0naqr9b1b55xabz0mx-fishplugin-fishtape-2.1.3 \
  /nix/store/hzfm0q6cvb62lxm1shz8gq6qb133iw9m-fishplugin-async-prompt-1.3.0 \
  /nix/store/iz77d4hg76bqgwlxl8d4ipbj9xp7jpd5-fishplugin-bobthefish-0-unstable-2026-05-20 \
  /nix/store/pssk44z24yym2srgq143q3dsqdq8swh9-fishplugin-aws-0-unstable-2023-08-03 \
  /nix/store/vvf42999hscagl3f9vhhmqgqhl31d1ax-fishplugin-bass-1.0-unstable-2023-12-17 \
  /nix/store/72jwhn03x3fpj3a4gfx4zkp3hrky5mqm-fishplugin-sdkman-for-fish-2.1.0 \
  /nix/store/q2q0a2wn27nhai7gmiq72chpf00h6iaq-fishplugin-fish-you-should-use-0-unstable-2022-02-13 \
  /nix/store/ff23x3pf3bh8pfhjh0nqapd46r4awvha-fishplugin-macos-7.3.0 \
  /nix/store/m2vn66yxmg62wljmivxclhgscw3xb0qm-fishplugin-fzf.fish-11.0 \
  /nix/store/8ps0vnghgyaz2xl7nl3mwrh9cadqm6cl-fishplugin-tide-6.2.1 \
  /nix/store/9afi8dsfbpaxjzvgyrmwr33lsrikccdl-fishplugin-plugin-sudope-0-unstable-2025-09-16 \
  /nix/store/i20alyn3akdxkaal3gh5n8i46zmd3gyh-fishplugin-sponge-1.1.0 \
  /nix/store/yg0npd2rd7iklbqmpj34kxwfp8gl9hj2-fishplugin-done-1.21.1 \
  /nix/store/xixcd7hl2dldkrnlkjk83ddy70kc06hh-fishplugin-z-0-unstable-2022-04-08 \
  /nix/store/fnnzrdab94ks5rh793gpwz9dk5dwsb6l-fishplugin-foreign-env-0-unstable-2023-08-23 \
  /nix/store/lp5n0hv4yrrq3lfqj3lz9s9sg96y1npf-fishplugin-nvm-2.2.18 \
  /nix/store/q5vvjjj1qskkqz0jwsx9ggd8hqgzafch-fishplugin-fish-git-abbr-0.2.1-unstable-2023-06-19 \
  /nix/store/h6cg5sdcgmmk6f9y4xy2gzz01agl1nvd-fishplugin-clownfish-0-unstable-2021-01-17 \
  /nix/store/a6zjxa35wpadlyyzrm0c05kalszciwjv-fishplugin-bobthefisher-0-unstable-2023-10-25 \
  /nix/store/x7cya8ikdizg49wpmzmhhcrvn4ycj7jd-fishplugin-pisces-0.7.0 \
  /nix/store/wjsrvayq8pdsyxm848cs3and79bwb15h-fishplugin-autopair-1.0.4 \
  /nix/store/bn0l3l1bdk60czpr5qm4681k5d59s812-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-09-29 \
  /nix/store/3glfyn2kndm53lhqi9s9dacryysnwm6b-fishplugin-wakatime-fish-0.0.6 \
  /nix/store/bgi8grmnljh7r61ny9irlyjak84srajh-fishplugin-plugin-git-0.4 \
  /nix/store/231aycbgb8msgq65610wibply1j67p6g-fishplugin-hydro-0-unstable-2026-02-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/x0w8ji4cjsgmva102rjhzhfshg834ccn-fishplugin-wakatime-fish-0.0.6 \
  /nix/store/svl144ly26s5i30bd6rg8lvry93jc208-fishplugin-gruvbox-0-unstable-2021-10-12 \
  /nix/store/0dwj1rvmxq5blj1c3wnxnzdxwn88c0si-fishplugin-humantime-fish-1.0.0-unstable-2022-04-08 \
  /nix/store/86p52ayjc1vxqr1r7qdx103v6m24cx5l-fishplugin-sdkman-for-fish-2.1.0 \
  /nix/store/nzfqlhz6rzib5isp721az1dmnkv82ysv-fishplugin-github-copilot-cli.fish-0.1.33.1 \
  /nix/store/y0saaaqjqa87ypigqsw1apfrvw0l6lpd-fishplugin-fish-you-should-use-0-unstable-2022-02-13 \
  /nix/store/bvpzqapf808w81291h5bf6p7cghbg1gj-fishplugin-pisces-0.7.0 \
  /nix/store/05vn1qjns4xnav459f12rawpaw3hz1rv-fishplugin-bang-bang-0-unstable-2023-07-23 \
  /nix/store/hk9h17lfhnbga5il23flvj2bm1nh11yw-fishplugin-transient-fish-0-unstable-2024-03-10 \
  /nix/store/9fc60l0r0mlm1j3dwmz8dzh4h91rwlrw-fishplugin-clownfish-0-unstable-2021-01-17 \
  /nix/store/zlwl9skf6cqd687n3rl8j0lpr3nsj6qj-fishplugin-plugin-git-0.4 \
  /nix/store/xbjphkcrk6hng6naikzwy4cndwsl34p4-fishplugin-grc-0-unstable-2022-05-24 \
  /nix/store/dqybp6fks1la1c8hjf9pprb3dx261dzg-fishplugin-fzf-0.16.6-unstable-2021-05-12 \
  /nix/store/yfc1vg35p7yaljnfxfbry57c0xbnci5i-fishplugin-fishbang-0-unstable-2025-01-10 \
  /nix/store/5vjphnv4h1xllbaz3zhh4xp78g1snmvd-fishplugin-done-1.21.1 \
  /nix/store/8hg8dkwm72v2yr007vc1n0v84hi7pl7n-fishplugin-nvm-2.2.18 \
  /nix/store/w3jr3mnkv8rigvn878dsmrazjn9pjdc7-fishplugin-fish-git-abbr-0.2.1-unstable-2023-06-19 \
  /nix/store/9wgbk1bwbjg06n7n40ixbj2vi2957q5g-fishplugin-fishtape-2.1.3 \
  /nix/store/h461rh3mi50yinbkfijci73kxpzanmps-fishplugin-tide-6.2.1 \
  /nix/store/8i3dzarghzmpp7mdz1jcnibz0afs704a-fishplugin-spark-1.2.0 \
  /nix/store/y1x674d36d33cllph6qc3r7sbk4qhcdx-fishplugin-fifc-0.3.4 \
  /nix/store/alq4qky8gb60pldhak49fgj2rb7qnbq0-fishplugin-autopair-1.0.4 \
  /nix/store/w3wfhxacwf31fj90wll6qv2xa0q8yrhs-fishplugin-async-prompt-1.3.0 \
  /nix/store/a3dyydzps59gnwzc9nbqczyhgv5ph82j-fishplugin-ai-0-unstable-2025-02-14 \
  /nix/store/y9vswksy8ps0a70wbn4mkw9vy6w2zggc-fishplugin-z-0-unstable-2022-04-08 \
  /nix/store/6v9b5w0dsq28wqbh9hnqsg3vjv3hf41v-fishplugin-plugin-sudope-0-unstable-2025-09-16 \
  /nix/store/yhx8587fis3bbkkf05jqiqp3bnl2bfvk-fishplugin-colored-man-pages-0-unstable-2022-04-30 \
  /nix/store/zpz03xnvz2dir7dr58ggzrw5hq13riz9-fishplugin-bobthefisher-0-unstable-2023-10-25 \
  /nix/store/a8v63r1nykn73si5910kgr2iq9cac8qp-fishplugin-sponge-1.1.0 \
  /nix/store/9anbv2bq1vba3rgmj2csscvk3b2wwmjl-fishplugin-aws-0-unstable-2023-08-03 \
  /nix/store/74pzspqwqh277idw25d44fiid688s565-fishplugin-puffer-1.1.0 \
  /nix/store/ksr8djz0b2hfag5laljip5zkib7fcgdq-fishplugin-macos-7.3.0 \
  /nix/store/a6ki4yns39i0iqllj3dp5z2lrhll5zpl-fishplugin-foreign-env-0-unstable-2023-08-23 \
  /nix/store/wb0cj7z4z923sikagnqglbxp58d2xg19-fishplugin-hydro-0-unstable-2026-02-24 \
  /nix/store/vw3qmyhahvmwid4calwraa4h3xn3k5lc-fishplugin-forgit-26.11.0 \
  /nix/store/8cjbgvh0rvc6q34465pckf8p0dn1k2ll-fishplugin-pure-4.19.0 \
  /nix/store/vq6kms8yzibynrf0855802hz663zi2dl-fishplugin-bass-1.0-unstable-2023-12-17 \
  /nix/store/vb792wdkkajk2yj0ki3d34wn41bxjbdg-fishplugin-bobthefish-0-unstable-2026-05-20 \
  /nix/store/l4xhb0924nxxxm47p95kajpf83jwaryk-fishplugin-exercism-cli-fish-wrapper-0-unstable-2026-09-29 \
  /nix/store/3alav7s40fq44gwcaxv1k8zw3pbgd5fn-fishplugin-fishtape-3.0.1 \
  /nix/store/fgh2z911q11dprvh2a1i5sxakfc4wm72-fishplugin-fish-bd-1.3.3
```
---
### `x86_64-linux`
:white_check_mark: 42 packages built:

- fishPlugins.ai
- fishPlugins.aws
- fishPlugins.bang-bang
- fishPlugins.autopair
- fishPlugins.bobthefish
- fishPlugins.bobthefisher
- fishPlugins.clownfish
- fishPlugins.colored-man-pages
- fishPlugins.async-prompt
- fishPlugins.exercism-cli-fish-wrapper
- fishPlugins.fifc
- fishPlugins.fish-bd
- fishPlugins.fish-you-should-use
- fishPlugins.fishbang
- fishPlugins.fishtape
- fishPlugins.done
- fishPlugins.foreign-env
- fishPlugins.forgit
- fishPlugins.fzf
- fishPlugins.bass
- fishPlugins.fishtape_3
- fishPlugins.github-copilot-cli-fish
- fishPlugins.grc
- fishPlugins.gruvbox
- fishPlugins.humantime-fish
- fishPlugins.hydro
- fishPlugins.macos
- fishPlugins.nvm
- fishPlugins.pisces
- fishPlugins.plugin-git
- fishPlugins.plugin-sudope
- fishPlugins.puffer
- fishPlugins.git-abbr
- fishPlugins.fzf-fish
- fishPlugins.spark
- fishPlugins.sponge
- fishPlugins.tide
- fishPlugins.transient-fish
- fishPlugins.wakatime-fish
- fishPlugins.z
- fishPlugins.sdkman-for-fish
- fishPlugins.pure

---
### `aarch64-linux`
:white_check_mark: 42 packages built:

- fishPlugins.autopair
- fishPlugins.aws
- fishPlugins.bang-bang
- fishPlugins.async-prompt
- fishPlugins.bobthefish
- fishPlugins.bobthefisher
- fishPlugins.clownfish
- fishPlugins.colored-man-pages
- fishPlugins.ai
- fishPlugins.exercism-cli-fish-wrapper
- fishPlugins.fifc
- fishPlugins.fish-bd
- fishPlugins.fish-you-should-use
- fishPlugins.fishbang
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.foreign-env
- fishPlugins.forgit
- fishPlugins.fzf
- fishPlugins.done
- fishPlugins.git-abbr
- fishPlugins.github-copilot-cli-fish
- fishPlugins.grc
- fishPlugins.gruvbox
- fishPlugins.humantime-fish
- fishPlugins.hydro
- fishPlugins.macos
- fishPlugins.nvm
- fishPlugins.pisces
- fishPlugins.plugin-git
- fishPlugins.plugin-sudope
- fishPlugins.puffer
- fishPlugins.bass
- fishPlugins.sdkman-for-fish
- fishPlugins.spark
- fishPlugins.fzf-fish
- fishPlugins.tide
- fishPlugins.transient-fish
- fishPlugins.wakatime-fish
- fishPlugins.z
- fishPlugins.sponge
- fishPlugins.pure

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 41 packages built:

- fishPlugins.ai
- fishPlugins.async-prompt
- fishPlugins.autopair
- fishPlugins.aws
- fishPlugins.bang-bang
- fishPlugins.bass
- fishPlugins.bobthefish
- fishPlugins.bobthefisher
- fishPlugins.clownfish
- fishPlugins.colored-man-pages
- fishPlugins.done
- fishPlugins.exercism-cli-fish-wrapper
- fishPlugins.fifc
- fishPlugins.fish-bd
- fishPlugins.fish-you-should-use
- fishPlugins.fishbang
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.foreign-env
- fishPlugins.forgit
- fishPlugins.fzf
- fishPlugins.git-abbr
- fishPlugins.github-copilot-cli-fish
- fishPlugins.grc
- fishPlugins.gruvbox
- fishPlugins.humantime-fish
- fishPlugins.hydro
- fishPlugins.macos
- fishPlugins.nvm
- fishPlugins.pisces
- fishPlugins.plugin-git
- fishPlugins.plugin-sudope
- fishPlugins.puffer
- fishPlugins.pure
- fishPlugins.sdkman-for-fish
- fishPlugins.spark
- fishPlugins.sponge
- fishPlugins.tide
- fishPlugins.transient-fish
- fishPlugins.wakatime-fish
- fishPlugins.z
