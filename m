From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: modernize
Date: Sat, 16 May 2026 09:11:48 +0000
Message-ID: <520747.c4466426042@nixpkgs.nixlore.dev>
In-Reply-To: <520747@nixpkgs.nixlore.dev>
References: <520747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520747#issuecomment-4466426042
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520747`
Commit: [`b1e7706745d73f36e44272beb92281dc7677406b`](https://github.com/NixOS/nixpkgs/commit/b1e7706745d73f36e44272beb92281dc7677406b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1e7706745d73f36e44272beb92281dc7677406b..pull/520747/head))
Merge: [`8606cb76cac9c8cf31a3d2b3d3f4d5380d110d41`](https://github.com/NixOS/nixpkgs/commit/8606cb76cac9c8cf31a3d2b3d3f4d5380d110d41)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957439317

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520747-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ixd378nfr54rsm7ljs9rn5z7z2mbxxx1-adl-3.2.8 \
  /nix/store/bgg6xjb2kk3bym6j02s9g5838p8zzy4x-ani-cli-4.14 \
  /nix/store/b799in34sf00n3fxxqyafkrgbyjq5xkd-ani-skip-1.0.1 \
  /nix/store/ncqgvndrwin4hvzjsybjmi2j81ny6grw-arsenal-1.2.7 \
  /nix/store/nk12s8xkyk4ylzs7d70fbsg5410v787d-arsenal-1.2.7-dist \
  /nix/store/in5s751dhd5hd7jvxarqndjqqfjnwily-python3.13-rdbms-connect-1.0.7 \
  /nix/store/9i52zszra41785q9mjm6w2vz0cw452gf-python3.13-rdbms-connect-1.0.7-dist \
  /nix/store/rx79wwi1c5wzpgy996m7dkhrii7kwrpv-clerk-0-unstable-2024-02-20 \
  /nix/store/ghah3zc0frf50wfmj7ww5knq32an7ain-dra-cla-3.0.5 \
  /nix/store/5m0yh510f29xc4h46393kdbbp2nfb77k-felix-2.16.1 \
  /nix/store/dhsy47rw9i6xyq7h1dn1qzsxa8rlfln6-fishplugin-fzf.fish-11.0 \
  /nix/store/p47rd5diws2anr45m7vxwshxfrmn2nns-fontpreview-1.0.6 \
  /nix/store/drf558lyjdj2pkbf1xwjbcmcgjjf4rw2-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/wf8lx2svpk1snbxg6mpvjj6k0x5npv8j-fzf-0.72.0 \
  /nix/store/a9hpsfwb3a5i3y4pwqs9w3xv7grd0pc5-fzf-0.72.0-man \
  /nix/store/myvsh5axysqslz4n5rdhkkibw2jzvjjj-gh-f-1.9.0 \
  /nix/store/brivjc6rlfrpa6gg7g20476z4g06hmzg-gh-notify-0-unstable-2024-08-01 \
  /nix/store/qz3xkpzj6lx8lrcnfi2nca2h3y8ah8s1-git-smash-0.1.2 \
  /nix/store/xgpwrn7b2jvnh53df04ipa6326iy9bgl-git-toolbelt-1.10.0 \
  /nix/store/ncpmby16r84xzp5i3aayc366hvif4g9f-git-worktree-switcher-0.2.8 \
  /nix/store/5qksmah6rwkcbgx9qw0j6bfz7rcswf18-gophertube-2.8.0 \
  /nix/store/dn895s9sqv4s0285jgz4sd0fmmfxvqs9-hyprpanel-0-unstable-2026-04-23 \
  /nix/store/wcy92ml5va4yapjrzxam43w5spiph5jp-jj-fzf-0.38.0 \
  /nix/store/9k9pjxysa9v10j3dl24y0ahqd71sv7j5-jq-zsh-plugin-0.6.1 \
  /nix/store/gg14k4b3yrmi380scvr8zzgcrlibv97b-kakplugin-fzf-kak-2022-10-11 \
  /nix/store/r4pk72rbv8jw1dhcnas1i9krwmhhxh7v-kns-0-unstable-2023-04-25 \
  /nix/store/id7yih308qd8h33zka2ysvsx3jykihcb-license-cli-3.2.1 \
  /nix/store/vms29311j91lb2qcakglnc6i8ziq6v7j-python3.13-mov-cli-4.4.19 \
  /nix/store/glcj3xjqgfpg5hp9h85z72q8k6wc9ynx-python3.13-mov-cli-4.4.19-dist \
  /nix/store/08cmbhcvjzasf20m0l0gaixg9n968nhw-mycli-1.44.2 \
  /nix/store/dn3jannfazhhvr7n8all9f1pc9w7pllc-mycli-1.44.2-dist \
  /nix/store/jh4jclw42flqy2wxg4v7dnwwzlmsg1i0-navi-2.24.0 \
  /nix/store/g0jljhr3c27l8gjxizszyr5ngki2c17m-noogle-search-0.2.0 \
  /nix/store/a6w2jh3z90ih9rapxkg8a1q3g8lxd7qa-ocaml5.4.1-fzf-0.17.0 \
  /nix/store/qwm3sb9z8pbbwzs678ypvwnsg1a951rv-ocaml5.4.1-magic-trace-1.2.4 \
  /nix/store/w6ywcspdrn372b255qk99n6a9izkrb2a-python3.13-iterfzf-1.9.0.67.0 \
  /nix/store/i9d6v8xwyzqdvwrg1qjc2s7kmf5r48mn-python3.13-iterfzf-1.9.0.67.0-dist \
  /nix/store/c9f8jfq6j3rh6kiz1f2r9h4xzf5wc3w5-python3.13-pyfzf-0.3.1 \
  /nix/store/lapix2gv696pg9hfhha6p9v6iplh5n9b-python3.13-pyfzf-0.3.1-dist \
  /nix/store/gxgbanhx4jc3qbxphsihaag0hpdfkgkg-python3.13-typer-shell-1.0.3 \
  /nix/store/rlp375v84my9lrxyld83nbxkpfjffi80-python3.13-typer-shell-1.0.3-dist \
  /nix/store/x24ybqq0whr6fd9ayskbafskwp3ljykd-python3.14-iterfzf-1.9.0.67.0 \
  /nix/store/99fbsi0qjwcsl9jhd71wkf7j971hl5q4-python3.14-iterfzf-1.9.0.67.0-dist \
  /nix/store/a8pnvy0abwafsffbhfngh5p4xrwsy07b-python3.14-pyfzf-0.3.1 \
  /nix/store/b8pwaf67s6f9rpnmf1m3775y4cmg0lzv-python3.14-pyfzf-0.3.1-dist \
  /nix/store/d0mszd3m965hm0xv11pdcx9wa1s68hjw-python3.14-spyder-6.1.2 \
  /nix/store/rkrllqbyb19618kzfygg46mwgxn6vip1-python3.14-spyder-6.1.2-dist \
  /nix/store/mmmj5qvn9psff9v4xvdhr97qkyc4p6di-python3.14-typer-shell-1.0.3 \
  /nix/store/7qaqhr6r70s3cqjicrn765l0zwah4jsi-python3.14-typer-shell-1.0.3-dist \
  /nix/store/8calsvvm5xrhzdbd05wisniaxa29k79h-ripgrep-all-0.10.10 \
  /nix/store/f1954bh665q22hl1c4b272kmybzy0874-python3.13-spyder-6.1.2 \
  /nix/store/1prq3kavllcs9qqwad488xq61592yvi1-python3.13-spyder-6.1.2-dist \
  /nix/store/4552z21rmmza6ma87p0i4q04pciql2x4-stevia-0.54.0 \
  /nix/store/bwgr7myx477l7aamw3f875d79n52x6gv-sway-launcher-desktop-1.7.0 \
  /nix/store/sdxb3wf6s64mr0sfsp55g1h0z11mppyf-sysz-1.4.3 \
  /nix/store/fac9cz73svwfz06gmc041i8ydzwmpg8j-tmuxplugin-extrakto-0-unstable-2025-07-27 \
  /nix/store/jsmf7bhnkcp2x8256fcy49xib6g8nwbh-tmuxplugin-fuzzback-unstable-2022-11-21 \
  /nix/store/m7nwip3bic2zqygrg8cn2wp45m1dvwpn-tmuxplugin-lazy-restore-0.1.2 \
  /nix/store/2y443h7izqvdynmh6qlvfmvhrsbliblq-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/sn4sw2nw57g4f7jpnqz3ircl40amr9ma-tmuxplugin-session-wizard-1.4.0 \
  /nix/store/h2vdac4wir0w6v7lnqja14slp1i3a7vj-tmuxplugin-t-smart-tmux-session-manager-2.8.0 \
  /nix/store/07447y6ga5kx89k5jdhc9jc74pz3phcn-tmuxplugin-tmux-fzf-unstable-2023-10-24 \
  /nix/store/g92xc4c63famzj26mqj4gnxq0mgbkmyh-tmuxplugin-sessionx-0-unstable-2024-09-22 \
  /nix/store/mi41dlvz0kmra8n60kcf2lrlvqmalr16-ugit-5.9 \
  /nix/store/y2217h8jrp527kaw0dblb08f2arxyh4j-unipicker-2.0.1 \
  /nix/store/kpyvyijw53dg7pn3g5pkydi2sj1a0jgx-vimplugin-luajit2.1-fzf-lua-0.0.2646-1-unstable-0.0.2646-1 \
  /nix/store/hlfrkmr79rgm7cg6hbj5p4f172lhlxqd-vimplugin-fzf-0.72.0 \
  /nix/store/kb8sb8z8l5h690sf9q6pp0462prmk9jn-vimplugin-vectorcode.nvim-0.7.20 \
  /nix/store/z520ncfak06r3fxhddp52xnmyy993xv7-wikiman-2.14.1 \
  /nix/store/vjyanbdbsfhdzdp74qbm1ksjmr7c5fby-wtwitch-2.6.3 \
  /nix/store/0fzf85ca8nl4l3b3b1p08vi8zs1c21h5-xmloscopy-0.1.3 \
  /nix/store/wa2p0fm4zxhnvxb6v9dpnj8w3n522arx-yazi-26.1.22 \
  /nix/store/pznyv1769qv9j243q9kkbn37qjkhxvjy-ytfzf-2.6.2 \
  /nix/store/76013mfcnqvccdaarl0903zgzdqm2ad8-zoxide-0.9.9 \
  /nix/store/qpjm75fdw0s5lbgiyv2kw25gfpqqfflz-zsh-forgit-26.05.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520747-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m0nvspfp5p871cgkalljxaqak3m5f46h-adl-3.2.8 \
  /nix/store/95p3fbdgfjx3w8km0yl0jjcx3qvz5g2z-ani-cli-4.14 \
  /nix/store/m9y898q2bavzzdcrihnwz0313977dgym-ani-skip-1.0.1 \
  /nix/store/d2f84zai6589rgbfz8ivb6350br6miqg-arsenal-1.2.7 \
  /nix/store/wkfcp0nnr06k8zh49i0nib543p8359j1-arsenal-1.2.7-dist \
  /nix/store/3yd1g54xss0s9iayvjg7z509zp12x1q6-python3.13-rdbms-connect-1.0.7 \
  /nix/store/4njl6illsp7qkmp7jh15n681wn7ix19l-python3.13-rdbms-connect-1.0.7-dist \
  /nix/store/cp3srlqi2w8dg71yps516rsw3206ga4w-clerk-0-unstable-2024-02-20 \
  /nix/store/97aymlsh3nz9dzq931zli9646b3mndsq-dra-cla-3.0.5 \
  /nix/store/z85mrl5wjmdslqfr4izyi69q97i19ibj-felix-2.16.1 \
  /nix/store/2by3f0di5i7fl82ygdf1cw393x1j4yjz-fishplugin-fzf.fish-11.0 \
  /nix/store/wp1qmr8xmpcszpwi6c3lxv9a5sg9pwmv-fontpreview-1.0.6 \
  /nix/store/1m68ckbdzsq73j01wkhqs7mq8hj07xzm-fzf-0.72.0 \
  /nix/store/a1kvyz1a7l4r9nhswgk0jwf9fnxhl8l1-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/g46v13gdzw11gjvndxbynql4k2a5gw7d-fzf-0.72.0-man \
  /nix/store/6izlz2nrcymsas96calmiyd28g4ym9y5-gh-f-1.9.0 \
  /nix/store/gxvl8dfbiiqx79w77y5m780zkmqria9c-gh-notify-0-unstable-2024-08-01 \
  /nix/store/ak4g9qj34wzfwvinqwx7g0haiq4f30z6-git-smash-0.1.2 \
  /nix/store/3frbiws91nl7pbawxv26iiy4xm4h4sxx-git-toolbelt-1.10.0 \
  /nix/store/v6gj6fqkzyw4rahi2ryyc21iyx4v2vah-git-worktree-switcher-0.2.8 \
  /nix/store/k8q430j4z8bzm9n408m472maq1pwxbh0-gophertube-2.8.0 \
  /nix/store/nl16czkjnbpwn40z69n639fdws14476q-hyprpanel-0-unstable-2026-04-23 \
  /nix/store/8mranvnidibvjxjs785762lj70i2w3iz-jj-fzf-0.38.0 \
  /nix/store/0mcd078w915fmz3nhcn6vzcpk8zdps3y-jq-zsh-plugin-0.6.1 \
  /nix/store/qwsl3z9g7jff8i2b2gx1rczp4rbimd0p-kakplugin-fzf-kak-2022-10-11 \
  /nix/store/2142qw8lphgairk0q8y514gcqc7q6ssq-kns-0-unstable-2023-04-25 \
  /nix/store/7r76khbjl9z7qg844b5mcy8ca78sq39p-license-cli-3.2.1 \
  /nix/store/9mnkardac4gcsa5kqmgqj1aap6qll33n-python3.13-mov-cli-4.4.19 \
  /nix/store/bakcwnyssr9zipghfpz6j7nfd4nh4xv7-python3.13-mov-cli-4.4.19-dist \
  /nix/store/rv8smm8gnh28lbayq68bsz53cp917g8n-mycli-1.44.2 \
  /nix/store/pyrnr8shyqrd1l1zxv2mm3apm5gfxvsg-mycli-1.44.2-dist \
  /nix/store/53rrc038rjkz8a34jjw7qv8m34fdnnzf-navi-2.24.0 \
  /nix/store/ygwdxsnc6ihnply4pkiwsg6il63s3i40-noogle-search-0.2.0 \
  /nix/store/yzyh37h5xjrjhfifmmr7pzks4vz7q1z2-ocaml5.4.1-fzf-0.17.0 \
  /nix/store/ymy7ck9bqs6xvahvqrxzjpgy5bnc12vy-python3.13-iterfzf-1.9.0.67.0 \
  /nix/store/1iyhg98lrq6ivxzaggli85r8gx4z3vys-python3.13-iterfzf-1.9.0.67.0-dist \
  /nix/store/d3rvj2rqgq0rwb62lbq8jpm2266px6f9-python3.13-pyfzf-0.3.1 \
  /nix/store/h13apad1jg489hnh15zrh4j30wdp8y4m-python3.13-pyfzf-0.3.1-dist \
  /nix/store/s6hv2vsxydmbra2vxxn0gy5666mciak6-python3.13-typer-shell-1.0.3 \
  /nix/store/6ldc4fh35q799xib1055xyv4v7aqx1bm-python3.13-typer-shell-1.0.3-dist \
  /nix/store/qn7zijz80wmq6ik2jqpm0bjwa7l6jk8q-python3.14-iterfzf-1.9.0.67.0 \
  /nix/store/drdd7i1fx2pdxlq754qf9fczq12021kh-python3.14-iterfzf-1.9.0.67.0-dist \
  /nix/store/59yazfap4lkf8pimhs9lwfd1fa7157vy-python3.14-pyfzf-0.3.1 \
  /nix/store/gnkqinf1gfvvb937yvqfnjf83clrs2h0-python3.14-pyfzf-0.3.1-dist \
  /nix/store/anj0x658wqd14iyy3g6bxm311999yvxk-python3.14-spyder-6.1.2 \
  /nix/store/5n39j6nzgbf182apb9cx0zfcqriri6rx-python3.14-spyder-6.1.2-dist \
  /nix/store/8inrimi211hxnffjb15lw6j8xarjz6pc-python3.14-typer-shell-1.0.3 \
  /nix/store/zn6947vh69713zz05wr8lcnpjjdl6vj7-python3.14-typer-shell-1.0.3-dist \
  /nix/store/i88aj1mfzmgr1lmyixvas0baz98ij6kb-ripgrep-all-0.10.10 \
  /nix/store/sk45dll3p9n5hcw656hmhqb63fsg79sd-python3.13-spyder-6.1.2 \
  /nix/store/44q8ycby1amr997216jsmg6gvj80h7vx-python3.13-spyder-6.1.2-dist \
  /nix/store/7v7drzi6z2ab6p5ms8w6xmzfv4ki04jx-stevia-0.54.0 \
  /nix/store/056n5bg4lsb48pr9daq6n04ycn45z4qd-sway-launcher-desktop-1.7.0 \
  /nix/store/lz8b8za75rzdd1x9459xkanx27yiksn3-sysz-1.4.3 \
  /nix/store/6k43j157s9pk9i1j8h3dac8hhq7lh30m-tmuxplugin-extrakto-0-unstable-2025-07-27 \
  /nix/store/m8146nwim2n6sy016mzk4i16arwsmwbk-tmuxplugin-fuzzback-unstable-2022-11-21 \
  /nix/store/c3v9rhx09jhbf2v358dyyc1d7mdbfwz6-tmuxplugin-lazy-restore-0.1.2 \
  /nix/store/3853dxrvgqrx3p83rihsbvg0lmvgs4hz-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/m9rizgqxncf8xzfhqamrrh6z0i6sn1nw-tmuxplugin-session-wizard-1.4.0 \
  /nix/store/pmwgn5q2yqn94mimjzrgrbb8h7q0wznj-tmuxplugin-t-smart-tmux-session-manager-2.8.0 \
  /nix/store/g0wxis3q1hwhjgyz9kgv5z05i8kz3a8b-tmuxplugin-tmux-fzf-unstable-2023-10-24 \
  /nix/store/w0m2rdapz793snwv2phph99mn8b85zwf-tmuxplugin-sessionx-0-unstable-2024-09-22 \
  /nix/store/aav0314b8f8bxnx4nhn2jfgg9x1xsav6-ugit-5.9 \
  /nix/store/gwkcr101nirdvfwcij8v3xaznd9gn65r-unipicker-2.0.1 \
  /nix/store/y146xd9fn5g9z39lnlbnf6jszw1iqnlw-vimplugin-luajit2.1-fzf-lua-0.0.2646-1-unstable-0.0.2646-1 \
  /nix/store/vjsgp2q4w6v8sylx651rz4a46zxj9d4h-vimplugin-fzf-0.72.0 \
  /nix/store/a6zlhnmmr2hxa21pfqmkygz57qgv7r88-wikiman-2.14.1 \
  /nix/store/mnrxl0hzrvpnj88zp50xchcpw9ppfl3v-wtwitch-2.6.3 \
  /nix/store/1fi1fawxq3gxi2b15w00bgd4k8ir07ir-xmloscopy-0.1.3 \
  /nix/store/2zlq3wzpixp17yk1737yy9iy711gqqyy-yazi-26.1.22 \
  /nix/store/aw9xvziii2byg5pp39gqaw78xsihqvda-ytfzf-2.6.2 \
  /nix/store/mhm1117bbp359315bsrh2h8rwh87y6dy-zoxide-0.9.9 \
  /nix/store/a2nwj2bwcbbmmpi37yf8ydhxiyjrjigd-zsh-forgit-26.05.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520747-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d6kqhzgdgj0xbbf8zx00wym7c76712q8-ani-cli-4.14 \
  /nix/store/ija7a29gwkzdi65v8r16hpj2qzn8n7cc-ani-skip-1.0.1 \
  /nix/store/9wcmnjw6ccgv6lafhcq3jb41yzrwgmyg-arsenal-1.2.7 \
  /nix/store/256w7qd5nkzljwnlsddnwa0j2xvjpwln-arsenal-1.2.7-dist \
  /nix/store/m1lcvz6x4y7g35qi2nabg6r46hlrsrw2-dra-cla-3.0.5 \
  /nix/store/p1yad425bj1cksn0f5l59q4h5xlpv70n-felix-2.16.1 \
  /nix/store/qhal45qrgw22rnzxm4wc84ghx1q3rvzj-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/5kqamabmnz55x557cdhb8bf7wj7b62xc-fzf-0.72.0 \
  /nix/store/8s1k52prkiygr89f3mk4j4hwqryckjhr-fzf-0.72.0-man \
  /nix/store/ivx8v6k7ywy8hvy9j9pad0126jhv1qx3-gh-f-1.9.0 \
  /nix/store/y4kq02w7kj8j60dwx06358n5zib2586z-gh-notify-0-unstable-2024-08-01 \
  /nix/store/hvsv81lzdl766z7x7h9adxpjdkv1z3m0-git-smash-0.1.2 \
  /nix/store/7adfbhbmz62jylp4sxjg950gr3dayksa-git-toolbelt-1.10.0 \
  /nix/store/634bjhkka4bcsmj4v4cfs1rh5w5fbihn-git-worktree-switcher-0.2.8 \
  /nix/store/y353jrbj79crqvn7xjxpb30193k6avgd-gophertube-2.8.0 \
  /nix/store/nn41nhp6rb6mgbbi0n10nqm9gp3z8vmb-jj-fzf-0.38.0 \
  /nix/store/gl5hb3xrgr91r93fi8xprcvzykyx3s6l-jq-zsh-plugin-0.6.1 \
  /nix/store/yrkw696cwa6q3702z607wz1i146dixhn-kakplugin-fzf-kak-2022-10-11 \
  /nix/store/ypqm55pd6x8xkqwkbwgj1j6c7hxxadrn-kns-0-unstable-2023-04-25 \
  /nix/store/c6fia4a58zv0sbn0bsp9waayvfxgspnd-python3.13-mov-cli-4.4.19 \
  /nix/store/hfribpxglbl5sjclhwhjdhpaid7ph3zr-python3.13-mov-cli-4.4.19-dist \
  /nix/store/y5jr2qkr2s3v77s36iz9v5gnas21dvp7-navi-2.24.0 \
  /nix/store/jr2k72sbsvcxiyr1n34lwlkaza2q1s1j-noogle-search-0.2.0 \
  /nix/store/g2nf6zj8iv57zf1y4g1gmyswcv47gdmc-ocaml5.4.1-fzf-0.17.0 \
  /nix/store/347ni8igajpgjq2bgg2hngc4gg3x3z50-python3.13-iterfzf-1.9.0.67.0 \
  /nix/store/2m2284m460ki5plaxbyrzchrw1pqawd5-python3.13-iterfzf-1.9.0.67.0-dist \
  /nix/store/alzlkl8pii9li5yaqdprylcaww9xq24b-python3.13-pyfzf-0.3.1 \
  /nix/store/6pjn81p7lh7ckg0yh5xfwk26mlh1gs2b-python3.13-pyfzf-0.3.1-dist \
  /nix/store/sdxsrpsc20ngf4fkasnxkgx1gcn4qf0k-python3.13-typer-shell-1.0.3 \
  /nix/store/nhh455qgvph5ca3ylq0swlqq3wyp7aj3-python3.13-typer-shell-1.0.3-dist \
  /nix/store/jb16yn38vwzbh0msdamvfj6qygy0vgdd-python3.14-iterfzf-1.9.0.67.0 \
  /nix/store/b6p98gqnpsajxkcqp277x7ccwf4mmh37-python3.14-iterfzf-1.9.0.67.0-dist \
  /nix/store/jl8h0jq418hznr4mj6q3cb29vxgqg821-python3.14-pyfzf-0.3.1 \
  /nix/store/gg93hms9n2caifhxfwxrj09p6xadjhc6-python3.14-pyfzf-0.3.1-dist \
  /nix/store/vsjyhr342vxcssmi8c49wm01gn6qk1py-python3.14-typer-shell-1.0.3 \
  /nix/store/4sglp8053g6g51svhz55mc44vsvf3j4y-python3.14-typer-shell-1.0.3-dist \
  /nix/store/jxn1nvgx51x99iw4pyabkk7m8lxpkiz6-ripgrep-all-0.10.10 \
  /nix/store/6vx9bmsr5wmx0rfln6pybz9fwdqymwvi-sysz-1.4.3 \
  /nix/store/2sdw5yhvmk7rrc4jclg77v4093nf5w5p-tmuxplugin-extrakto-0-unstable-2025-07-27 \
  /nix/store/7w1iw9iamvxalxk23rrmfdg1h296d7ad-tmuxplugin-fuzzback-unstable-2022-11-21 \
  /nix/store/xsmw1zvg6wdav6d3pr4hrh15isqds110-tmuxplugin-lazy-restore-0.1.2 \
  /nix/store/ddq9l0vpi8hmvqxqpqzzz4wvxxbwlf6k-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/6jc0pnyjqsb18da2xqy3mx0dv1ga8lpa-tmuxplugin-session-wizard-1.4.0 \
  /nix/store/6cspawmvrlxs0p79d3kvyvsk4vil4sb9-tmuxplugin-t-smart-tmux-session-manager-2.8.0 \
  /nix/store/4jd8pfhna9rxpqpxfzn2rpm4s6rcfmgz-tmuxplugin-tmux-fzf-unstable-2023-10-24 \
  /nix/store/c3yj3c9xml8cn8g6d6wix7q6snd3a1p5-tmuxplugin-sessionx-0-unstable-2024-09-22 \
  /nix/store/aqslfp75lwry51js614yp6kmsvcanvjz-ugit-5.9 \
  /nix/store/i0b5l56082pv7v6ak694a81p1w5rfyc7-unipicker-2.0.1 \
  /nix/store/7fda5nns6xd0pn8igw572chq1hx3nsid-vimplugin-luajit2.1-fzf-lua-0.0.2646-1-unstable-0.0.2646-1 \
  /nix/store/7b2jy8q5vppfcqkmqla95ng4d7ybjq96-vimplugin-fzf-0.72.0 \
  /nix/store/3ni1cy5jxcsiv47rkhbbldx7svfkr71a-wikiman-2.14.1 \
  /nix/store/i3f4bzrlqb0c2dz5fkrc8w9im2b4vdx9-wtwitch-2.6.3 \
  /nix/store/74sy45n6fsbmvpp9j2wz5f9d6pckv9zn-xmloscopy-0.1.3 \
  /nix/store/9jigw24zrf8pa5x68kfryz0mywh0fca6-yazi-26.1.22 \
  /nix/store/kdk3d2kh0cl1d65gwjbmmgy25gywhaqh-ytfzf-2.6.2 \
  /nix/store/692is1kih6k6pkikimm3l585gx1z99s9-zoxide-0.9.9 \
  /nix/store/3xk204dn4s45bjxy1b8j7mwvjp9fxvhg-zsh-forgit-26.05.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520747-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cf2mnqzsnx1vcsg60nvyy7y9s7svyqfq-ani-cli-4.14 \
  /nix/store/0srjdifbk0hy2a2jdxmwrj1wcyscaqmc-ani-skip-1.0.1 \
  /nix/store/spjajindss7964x24wihy62vpdm4nr2y-arsenal-1.2.7 \
  /nix/store/r3b3233cx7wcng8gcncm1wwkx85sm1al-arsenal-1.2.7-dist \
  /nix/store/37jj95mx43a60xgfrgs4p8l15n144xzs-python3.13-rdbms-connect-1.0.7 \
  /nix/store/0r2hyfvixwby98w2inxfcc7aw493sr9a-python3.13-rdbms-connect-1.0.7-dist \
  /nix/store/yiy2afmjq4rfl106pkb1a0nya3c66vma-dra-cla-3.0.5 \
  /nix/store/daqvg46f2sr87hadj10i0087sr9453ci-felix-2.16.1 \
  /nix/store/w5pj4znvr44ynsx5m98i96m8jzwcmk0x-fzf-0.72.0 \
  /nix/store/i73d32g9q4k5fas3cp2vp8cv6hmsik0f-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/lgirrw5p0g0ia9hr9ix28xcx0clz0ic1-fzf-0.72.0-man \
  /nix/store/51lp2v9x1zr6ngcx6w20rkhlvb00mw84-gh-f-1.9.0 \
  /nix/store/agv1b55r9bmfahzxvam25w2iyblh8k7n-gh-notify-0-unstable-2024-08-01 \
  /nix/store/78cnhfp13hqz5ymjkjgsj4d54j2qcvxf-git-smash-0.1.2 \
  /nix/store/kmqfindc61qvzmm32l3cnab9zksich89-git-toolbelt-1.10.0 \
  /nix/store/bfhbl26gpmvpha5mhvqs01h5r3f69ali-git-worktree-switcher-0.2.8 \
  /nix/store/db5kb0zl1lrds8y345s202944mnc8m06-gophertube-2.8.0 \
  /nix/store/4a967r8kj28w3lkhvwwimksiznrzx1pk-jj-fzf-0.38.0 \
  /nix/store/5al1rrjzp6pmi0mdpz2c84z1v02zd8vr-jq-zsh-plugin-0.6.1 \
  /nix/store/ml98zb4faspvxnxgn5zdrpm3gvq9qnqz-kakplugin-fzf-kak-2022-10-11 \
  /nix/store/514sgbl1wxf0a3afpwz0p4h9f86qcyld-kns-0-unstable-2023-04-25 \
  /nix/store/p12349xcwqibz02jwh6zfibfmn71f1x2-python3.13-mov-cli-4.4.19 \
  /nix/store/20x3m35x50bdk274jb1nnnnxnv5y48wq-python3.13-mov-cli-4.4.19-dist \
  /nix/store/fm4qmv2qyqqhysgn7vr04izqr0ydvkwq-mycli-1.44.2 \
  /nix/store/h3w7zhrfxk2lg2q99ajqikqhl4xp5vbc-mycli-1.44.2-dist \
  /nix/store/7x9amxca2yp8ai9dw0yyqrhsb5a8x2sx-navi-2.24.0 \
  /nix/store/4jpgsziippn57vihpwch4s5qbpmq1w2b-noogle-search-0.2.0 \
  /nix/store/8rcs9mrdjdmbsnvb1j2ril7bs9j3i7jd-ocaml5.4.1-fzf-0.17.0 \
  /nix/store/lr6zsxdipm3qs34jc5vhgljbfkjkwcn0-python3.13-iterfzf-1.9.0.67.0 \
  /nix/store/1nrz2a1flx5kgmr4p41bpzqk6k1n4kh4-python3.13-iterfzf-1.9.0.67.0-dist \
  /nix/store/fxkvxfvxg3ki9w3idswyvq8dv3jx7p5k-python3.13-pyfzf-0.3.1 \
  /nix/store/s5hsd4v8l2kbkb9vibbkf1izpi1k4d2c-python3.13-pyfzf-0.3.1-dist \
  /nix/store/nj5x1c98nfc5kinazq6n1b1knfwz3h10-python3.13-typer-shell-1.0.3 \
  /nix/store/mnm7qqx1bcfcjjla0smnid7kpn46paxs-python3.13-typer-shell-1.0.3-dist \
  /nix/store/l1qp1pakj78szgqv8bzs48kn76rcq2nr-python3.14-iterfzf-1.9.0.67.0 \
  /nix/store/75a36lzb9f81fm4xanp6hh6qw4zcn1af-python3.14-iterfzf-1.9.0.67.0-dist \
  /nix/store/l61wxi22hj7k6j3hfgvy8x2cf9xmvdii-python3.14-pyfzf-0.3.1 \
  /nix/store/az2vvbdi9hqan9kr4f6wlhl8ks57y4xf-python3.14-pyfzf-0.3.1-dist \
  /nix/store/nxwaiksd13p63p4y0finqvs66h98dsss-python3.14-typer-shell-1.0.3 \
  /nix/store/jcw83bnwrgbnvqk29sqdvlna1sqhxfb0-python3.14-typer-shell-1.0.3-dist \
  /nix/store/v3ss8vkaxmfr6i8hxrgimxlkvl7prgyb-ripgrep-all-0.10.10 \
  /nix/store/kl6h26syjs7xvz4m8v19wzzhfdx1qkqi-sysz-1.4.3 \
  /nix/store/04vcqbacm5xj8y53fvfrajdmvzqa8bl5-tmuxplugin-extrakto-0-unstable-2025-07-27 \
  /nix/store/hgx5hq73b8l8sr8ymqvfv8sfjh7z09zc-tmuxplugin-fuzzback-unstable-2022-11-21 \
  /nix/store/apmd39961zrh3hyjagkvai7wwbl05r2v-tmuxplugin-lazy-restore-0.1.2 \
  /nix/store/kbcjk313czld4pnxv6sf1dr0vm7jfllk-tmuxplugin-pass-0-unstable-2025-02-20 \
  /nix/store/13x2hwn3j3ia2zdyigiwq7p7j2c8bgr0-tmuxplugin-session-wizard-1.4.0 \
  /nix/store/g2izgr6lambmd1vrcvvp95d0msfqbgmz-tmuxplugin-t-smart-tmux-session-manager-2.8.0 \
  /nix/store/m0vrhj1h355b9wfxrqnj9xnqsv602lng-tmuxplugin-tmux-fzf-unstable-2023-10-24 \
  /nix/store/zzw8nmjr7jiiyccmx4krc4qbd8f74sf5-tmuxplugin-sessionx-0-unstable-2024-09-22 \
  /nix/store/sja9311d9cmc5i8pi87bw9l9wjlr2cmb-ugit-5.9 \
  /nix/store/wrwagd67796whlhl3nv0jjszxad15a16-unipicker-2.0.1 \
  /nix/store/s1pvir56sydhhskml7035d2qrvr7bgbm-vimplugin-luajit2.1-fzf-lua-0.0.2646-1-unstable-0.0.2646-1 \
  /nix/store/isigg62zzm52c7sx273wr4mbygwv4pza-vimplugin-fzf-0.72.0 \
  /nix/store/8cjfppk62xv48s5pa66ig5zz57amydmp-wikiman-2.14.1 \
  /nix/store/v3wbs4saz03563nl2dbn279bf1ib0iyh-wtwitch-2.6.3 \
  /nix/store/ylkxsrkbzhzlq473hxa19w51gdbmskxd-xmloscopy-0.1.3 \
  /nix/store/sikqmbjb9k947in6y5b6cd93azvx9d5z-yazi-26.1.22 \
  /nix/store/pfd35alms7p3jgghlx175h70gb2qyqz1-ytfzf-2.6.2 \
  /nix/store/mgfrq9y2papwayvw3sxn0whxnnc8921a-zoxide-0.9.9 \
  /nix/store/n3ksicv6g6k313jcwjlc98giiy44h379-zsh-forgit-26.05.0
```
---
### `x86_64-linux`

  :white_check_mark: 75 packages built:

- adl
- ani-cli
- ani-skip
- arsenal
- arsenal.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- clerk
- dra-cla
- felix-fm
- fishPlugins.fzf-fish
- fontpreview
- fzf
- fzf-git-sh
- fzf.man
- gh-f
- gh-notify
- git-smash
- git-toolbelt
- git-worktree-switcher
- gophertube
- hyprpanel
- jj-fzf
- jq-zsh-plugin
- kakounePlugins.fzf-kak
- kns
- license-cli
- mov-cli
- mov-cli.dist
- mycli
- mycli.dist
- navi
- noogle-search
- ocamlPackages.fzf (ocamlPackages.janeStreet.fzf, ocamlPackages_latest.fzf, ocamlPackages_latest.janeStreet.fzf)
- ocamlPackages.magic-trace (ocamlPackages_latest.magic-trace)
- python313Packages.iterfzf
- python313Packages.iterfzf.dist
- python313Packages.pyfzf
- python313Packages.pyfzf.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.typer-shell
- python313Packages.typer-shell.dist
- python314Packages.iterfzf
- python314Packages.iterfzf.dist
- python314Packages.pyfzf
- python314Packages.pyfzf.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.typer-shell
- python314Packages.typer-shell.dist
- ripgrep-all
- stevia
- sway-launcher-desktop
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.fuzzback
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.session-wizard
- tmuxPlugins.t-smart-tmux-session-manager
- tmuxPlugins.tmux-fzf
- tmuxPlugins.tmux-sessionx
- ugit
- unipicker
- vimPlugins.fzf-lua
- vimPlugins.fzf-wrapper
- vimPlugins.vectorcode-nvim
- wikiman
- wtwitch
- xmloscopy
- yazi
- ytfzf
- zoxide
- zsh-forgit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ocamlPackages.magic-trace (ocamlPackages_latest.magic-trace)

  :white_check_mark: 73 packages built:

- adl
- ani-cli
- ani-skip
- arsenal
- arsenal.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- clerk
- dra-cla
- felix-fm
- fishPlugins.fzf-fish
- fontpreview
- fzf
- fzf-git-sh
- fzf.man
- gh-f
- gh-notify
- git-smash
- git-toolbelt
- git-worktree-switcher
- gophertube
- hyprpanel
- jj-fzf
- jq-zsh-plugin
- kakounePlugins.fzf-kak
- kns
- license-cli
- mov-cli
- mov-cli.dist
- mycli
- mycli.dist
- navi
- noogle-search
- ocamlPackages.fzf (ocamlPackages.janeStreet.fzf, ocamlPackages_latest.fzf, ocamlPackages_latest.janeStreet.fzf)
- python313Packages.iterfzf
- python313Packages.iterfzf.dist
- python313Packages.pyfzf
- python313Packages.pyfzf.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.typer-shell
- python313Packages.typer-shell.dist
- python314Packages.iterfzf
- python314Packages.iterfzf.dist
- python314Packages.pyfzf
- python314Packages.pyfzf.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.typer-shell
- python314Packages.typer-shell.dist
- ripgrep-all
- stevia
- sway-launcher-desktop
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.fuzzback
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.session-wizard
- tmuxPlugins.t-smart-tmux-session-manager
- tmuxPlugins.tmux-fzf
- tmuxPlugins.tmux-sessionx
- ugit
- unipicker
- vimPlugins.fzf-lua
- vimPlugins.fzf-wrapper
- wikiman
- wtwitch
- xmloscopy
- yazi
- ytfzf
- zoxide
- zsh-forgit

---

Error logs: `aarch64-linux`

ocamlPackages.magic-trace
<pre>Done: 97% (866/888, 22 left, 2 failed) (jobs: 2)

Done: 97% (868/888, 20 left, 2 failed) (jobs: 2)

Done: 97% (870/888, 18 left, 2 failed) (jobs: 1)

Done: 98% (872/888, 16 left, 2 failed) (jobs: 1)

(cd _build/default &amp;&amp; /nix/store/hq7zbwfsnah2iji6jf549yx1a44ad1kl-ocaml-5.4.1/bin/ocamlopt.opt -w -40 -g -I src/.magic_trace_lib.objs/byte -I src/.magic_trace_lib.objs/native -I /nix/store/09dv7adhy83fiaqqky6v08abkvwxv1aj-ocaml5.4.1-ppx_expect-0.17.3/lib/ocaml/5.4.1/site-lib/ppx_expect/config -I /nix/store/09dv7adhy83fiaqqky6v08abkvwxv1aj-ocaml5.4.1-ppx_expect-0.17.3/lib/ocaml/5.4.1/site-lib/ppx_expect/config_types -I /nix/store/09dv7adhy83fiaqqky6v08abkvwxv1aj-ocaml5.4.1-ppx_expect-0.17.3/lib/ocaml/5.4.1/site-lib/ppx_expect/make_corrected_file -I /nix/store/09dv7adhy83fiaqqky6v08abkvwxv1aj-ocaml5.4.1-ppx_expect-0.17.3/lib/ocaml/5.4.1/site-lib/ppx_expect/runtime -I /nix/store/0m8q4f5dg7cambfajdh038d4v1ac684v-ocaml5.4.1-base_bigstring-0.17.0/lib/ocaml/5.4.1/site-lib/base_bigstring -I /nix/store/0qzb23x9f4wsdhpigr3gf738svhg06g0-ocaml5.4.1-cstruct-6.2.0/lib/ocaml/5.4.1/site-lib/cstruct -I /nix/store/1f2h104rcdncyby1l7gq6hqkgffvw83x-ocaml5.4.1-ppx_sexp_conv-0.17.1/lib/ocaml/5.4.1/site-lib/ppx_sexp_conv/runtime-lib -I /nix/store/1raaaxiwwl0bxpmvigvxvzs1a1vsc17v-ocaml5.4.1-camlzip-1.11/lib/ocaml/5.4.1/site-lib/zip -I /nix/store/1s2c77ab0whll4cn99d3jq7pgca1gj8x-ocaml5.4.1-base_quickcheck-0.17.1/lib/ocaml/5.4.1/site-lib/base_quickcheck -I /nix/store/1s2c77ab0whll4cn99d3jq7pgca1gj8x-ocaml5.4.1-base_quickcheck-0.17.1/lib/ocaml/5.4.1/site-lib/base_quickcheck/ppx_quickcheck/runtime -I /nix/store/1xahzynr2a9n2rmql74jiclmkg6bfh5h-ocaml5.4.1-async_log-0.17.0/lib/ocaml/5.4.1/site-lib/async_log -I /nix/store/1xahzynr2a9n2rmql74jiclmkg6bfh5h-ocaml5.4.1-async_log-0.17.0/lib/ocaml/5.4.1/site-lib/async_log/kernel -I /nix/store/2jl39ggbaxalvg99ri8b90sxvb3vf5rx-ocaml5.4.1-time_now-0.17.0/lib/ocaml/5.4.1/site-lib/time_now -I /nix/store/2qqyd1kazm8sg0cdixzf1z4lprmv5dwv-ocaml5.4.1-uri-4.4.0/lib/ocaml/5.4.1/site-lib/uri -I /nix/store/2qqyd1kazm8sg0cdixzf1z4lprmv5dwv-ocaml5.4.1-uri-4.4.0/lib/ocaml/5.4.1/site-lib/uri/services -I /nix/store/2r665r9cd6zznpysqrsndnrj9f7safzv-ocaml5.4.1-textutils-0.17.0/lib/ocaml/5.4.1/site-lib/textutils/console -I /nix/store/2wpikfdnxc1z05g35v9g4jddczl6zh3q-ocaml5.4.1-gel-0.17.0/lib/ocaml/5.4.1/site-lib/gel -I /nix/store/31zbkc4rznpl52g2mngs0jmbxyk4q8sj-ocaml5.4.1-shell-0.17.0/lib/ocaml/5.4.1/site-lib/shell -I /nix/store/31zbkc4rznpl52g2mngs0jmbxyk4q8sj-ocaml5.4.1-shell-0.17.0/lib/ocaml/5.4.1/site-lib/shell/low_level_process -I /nix/store/31zbkc4rznpl52g2mngs0jmbxyk4q8sj-ocaml5.4.1-shell-0.17.0/lib/ocaml/5.4.1/site-lib/shell/shell_internal -I /nix/store/31zbkc4rznpl52g2mngs0jmbxyk4q8sj-ocaml5.4.1-shell-0.17.0/lib/ocaml/5.4.1/site-lib/shell/unix_extended -I /nix/store/32j0i6jb3chh9y854qlw6bc47bys578x-ocaml5.4.1-sexp_pretty-0.17.0/lib/ocaml/5.4.1/site-lib/sexp_pretty -I /nix/store/33ciljl86fbqn4dik2myk2hv3ha97p01-ocaml5.4.1-ppx_string-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_string/runtime -I /nix/store/3v92s0l39xzvik5kl010rhsd6lrgqfmq-ocaml5.4.1-conduit-8.0.0/lib/ocaml/5.4.1/site-lib/conduit -I /nix/store/3ylcdf9qnfv7lh2ld8xrbkcf1wb2yww0-ocaml5.4.1-async_ssl-0.17.0/lib/ocaml/5.4.1/site-lib/async_ssl -I /nix/store/3ylcdf9qnfv7lh2ld8xrbkcf1wb2yww0-ocaml5.4.1-async_ssl-0.17.0/lib/ocaml/5.4.1/site-lib/async_ssl/bindings -I /nix/store/406zrslhzjvdad2qvh1k3zl8hix75yaz-ocaml5.4.1-conduit-async-8.0.0/lib/ocaml/5.4.1/site-lib/conduit-async -I /nix/store/43fgw6l5qjz6a45pzl4cf8vz4pk4q2i4-ocaml5.4.1-ppx_stable_witness-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_stable_witness/runtime -I /nix/store/43fgw6l5qjz6a45pzl4cf8vz4pk4q2i4-ocaml5.4.1-ppx_stable_witness-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_stable_witness/stable_witness -I /nix/store/4bggg8cmb2lg62kr5c87a9rj801z6i7w-ocaml5.4.1-owee-0.8/lib/ocaml/5.4.1/site-lib/owee -I /nix/store/4fwk5yhf9x4mjvl6ajbgzxivk77k9i7g-ocaml5.4.1-spawn-0.15.1/lib/ocaml/5.4.1/site-lib/spawn -I /nix/store/4p4gh0z6lfaff22mrl7xwzda9j8sbnsp-ocaml5.4.1-ppx_inline_test-0.17.1/lib/ocaml/5.4.1/site-lib/ppx_inline_test/config -I /nix/store/4p4gh0z6lfaff22mrl7xwzda9j8sbnsp-ocaml5.4.1-ppx_inline_test-0.17.1/lib/ocaml/5.4.1/site-lib/ppx_inline_test/runtime-lib -I /nix/store/5dl7lh6sx5nph229s86plwprbw3z4k9v-ocaml5.4.1-ppx_bench-0.17.1/lib/ocaml/5.4.1/site-lib/ppx_bench/runtime-lib -I /nix/store/5xd9vsgkrywi8jb6cljzvj6qgr2vndsp-ocaml5.4.1-ppx_assert-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_assert/runtime-lib -I /nix/store/6f950v8zj26g5l2b1dk627s1rwdh23f8-ocaml5.4.1-expect_test_helpers_core-0.17.0/lib/ocaml/5.4.1/site-lib/expect_test_helpers_core -I /nix/store/6f950v8zj26g5l2b1dk627s1rwdh23f8-ocaml5.4.1-expect_test_helpers_core-0.17.0/lib/ocaml/5.4.1/site-lib/expect_test_helpers_core/expect_test_helpers_base -I /nix/store/6w1iiz6sr1nisj4y3ny1ciknw7sh2s8w-ocaml5.4.1-stringext-1.6.0/lib/ocaml/5.4.1/site-lib/stringext -I /nix/store/7vqpfia84s43jnbnnq8vgqd2bncxnz73-ocaml5.4.1-re-1.12.0/lib/ocaml/5.4.1/site-lib/re -I /nix/store/84kxav20ycigh1hw8x61hn63hjbmjwdb-ocaml5.4.1-stdlib-shims-0.3.0/lib/ocaml/5.4.1/site-lib/stdlib-shims -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/ansi_kernel -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/bounded_int_table -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/bus -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/caml_threads -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/caml_unix -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/flags -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/iobuf -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/moption -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/nonempty_list -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/pairing_heap -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/reversed_list -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/sexp_hidden_in_test -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/thread_pool_cpu_affinity -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/thread_safe_queue -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/timing_wheel -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/tuple_pool -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/univ -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/uuid -I /nix/store/8b58h0dh78lkiw4b6f4yl4vfg4y0l1s6-ocaml5.4.1-core_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/core_kernel/version_util -I /nix/store/8v6bd2hil9r4bwzjv08mrhn4j588z2l4-ocaml5.4.1-protocol_version_header-0.17.0/lib/ocaml/5.4.1/site-lib/protocol_version_header -I /nix/store/95dwdk0gzkxmn9wg3c369npkk10j7jzf-ocaml5.4.1-splittable_random-0.17.0/lib/ocaml/5.4.1/site-lib/splittable_random -I /nix/store/979rqdhbm6g8z4g8sii1lwkpaxfyybjx-ocaml5.4.1-ipaddr-5.6.2/lib/ocaml/5.4.1/site-lib/ipaddr -I /nix/store/979rqdhbm6g8z4g8sii1lwkpaxfyybjx-ocaml5.4.1-ipaddr-5.6.2/lib/ocaml/5.4.1/site-lib/ipaddr/unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/bigstring_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/command_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/core_thread -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/error_checking_mutex -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/filename_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/iobuf_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/linux_ext -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/nano_mutex -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/ocaml_c_utils -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/signal_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/squeue -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/sys_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/time_float_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/time_ns_unix -I /nix/store/9dq32lx481as837gj96r0g83nf966yi0-ocaml5.4.1-core_unix-0.17.1/lib/ocaml/5.4.1/site-lib/core_unix/time_stamp_counter -I /nix/store/9mj4pzaw4lv0q1svdqli7ylfzb4chkag-ocaml5.4.1-core-0.17.2/lib/ocaml/5.4.1/site-lib/core -I /nix/store/9mj4pzaw4lv0q1svdqli7ylfzb4chkag-ocaml5.4.1-core-0.17.2/lib/ocaml/5.4.1/site-lib/core/base_for_tests -I /nix/store/9mj4pzaw4lv0q1svdqli7ylfzb4chkag-ocaml5.4.1-core-0.17.2/lib/ocaml/5.4.1/site-lib/core/command -I /nix/store/9mj4pzaw4lv0q1svdqli7ylfzb4chkag-ocaml5.4.1-core-0.17.2/lib/ocaml/5.4.1/site-lib/core/filename_base -I /nix/store/9mj4pzaw4lv0q1svdqli7ylfzb4chkag-ocaml5.4.1-core-0.17.2/lib/ocaml/5.4.1/site-lib/core/heap_block -I /nix/store/9mj4pzaw4lv0q1svdqli7ylfzb4chkag-ocaml5.4.1-core-0.17.2/lib/ocaml/5.4.1/site-lib/core/univ_map -I /nix/store/9mj4pzaw4lv0q1svdqli7ylfzb4chkag-ocaml5.4.1-core-0.17.2/lib/ocaml/5.4.1/site-lib/core/validate -I /nix/store/9y6rins90wh4amhxkgvrfgrgvyxp4193-ocaml5.4.1-typerep-0.17.1/lib/ocaml/5.4.1/site-lib/typerep -I /nix/store/ahjpqvan25yiyfs3p5fzfq46dx5296z7-ocaml5.4.1-async_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/async_kernel -I /nix/store/ahjpqvan25yiyfs3p5fzfq46dx5296z7-ocaml5.4.1-async_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/async_kernel/config -I /nix/store/ahjpqvan25yiyfs3p5fzfq46dx5296z7-ocaml5.4.1-async_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/async_kernel/eager_deferred -I /nix/store/ahjpqvan25yiyfs3p5fzfq46dx5296z7-ocaml5.4.1-async_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/async_kernel/persistent_connection_kernel -I /nix/store/ahjpqvan25yiyfs3p5fzfq46dx5296z7-ocaml5.4.1-async_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/async_kernel/read_write_pair -I /nix/store/al9bzdpnvmk72nwsbzhlhpsb5m0mmm7k-ocaml5.4.1-sexplib-0.17.0/lib/ocaml/5.4.1/site-lib/sexplib -I /nix/store/al9bzdpnvmk72nwsbzhlhpsb5m0mmm7k-ocaml5.4.1-sexplib-0.17.0/lib/ocaml/5.4.1/site-lib/sexplib/unix -I /nix/store/bkfahw9m8f913id2bdfxb4zd4fr2k2xy-ocaml5.4.1-stdio-0.17.0/lib/ocaml/5.4.1/site-lib/stdio -I /nix/store/ca61y6nfzxapv3mggpvcs35c0l9d3fcl-ocaml5.4.1-cohttp_static_handler-0.17.0/lib/ocaml/5.4.1/site-lib/cohttp_static_handler -I /nix/store/cqcwyad7yb7ikkh9g5wbz81ybdaka3c2-ocaml5.4.1-ppx_log-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_log/syntax -I /nix/store/cqcwyad7yb7ikkh9g5wbz81ybdaka3c2-ocaml5.4.1-ppx_log-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_log/types -I /nix/store/czra4xpkj16jrsp9q7ki0q4vmwcrh3k1-ocaml5.4.1-ppx_diff-0.17.1/lib/ocaml/5.4.1/site-lib/ppx_diff/diffable -I /nix/store/czra4xpkj16jrsp9q7ki0q4vmwcrh3k1-ocaml5.4.1-ppx_diff-0.17.1/lib/ocaml/5.4.1/site-lib/ppx_diff/diffable_cinaps -I /nix/store/d0g3cmih1gzyl8izdvin1zkjkcaxl46c-ocaml5.4.1-async_rpc_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/async_rpc_kernel -I /nix/store/dz08x097m5z36l54mdbhp56hy4h6amgq-ocaml5.4.1-cohttp-6.2.1/lib/ocaml/5.4.1/site-lib/cohttp -I /nix/store/fw8jh79k905x0w991b36qshn3vazw2j6-ocaml5.4.1-bigstringaf-0.10.0/lib/ocaml/5.4.1/site-lib/bigstringaf -I /nix/store/fyj3jgdfcgqrw6j4ivwrljwvi409jyyy-ocaml5.4.1-ctypes-0.24.0/lib/ocaml/5.4.1/site-lib/ctypes -I /nix/store/fyj3jgdfcgqrw6j4ivwrljwvi409jyyy-ocaml5.4.1-ctypes-0.24.0/lib/ocaml/5.4.1/site-lib/ctypes/stubs -I /nix/store/gxcs7i3wcrvm1kijkbl56n9ydgar1q8n-ocaml5.4.1-base64-3.5.2/lib/ocaml/5.4.1/site-lib/base64 -I /nix/store/hq7zbwfsnah2iji6jf549yx1a44ad1kl-ocaml-5.4.1/lib/ocaml/str -I /nix/store/hq7zbwfsnah2iji6jf549yx1a44ad1kl-ocaml-5.4.1/lib/ocaml/threads -I /nix/store/hq7zbwfsnah2iji6jf549yx1a44ad1kl-ocaml-5.4.1/lib/ocaml/unix -I /nix/store/hqrcdl92zw5kixb5mxxx844a1aypw46x-ocaml5.4.1-ppx_here-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_here/runtime-lib -I /nix/store/hzzckl5f7cs77bckkkz1qfvyfcphpkh9-ocaml5.4.1-parsexp-0.17.0/lib/ocaml/5.4.1/site-lib/parsexp -I /nix/store/imqnp42mkm59isa21lxfrwxfdxcfj7d0-ocaml5.4.1-astring-0.8.5/lib/ocaml/5.4.1/site-lib/astring -I /nix/store/ip7gn3h3j3qf8gdh2xddvnk3irjh3d0s-ocaml5.4.1-ppx_hash-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_hash/runtime-lib -I /nix/store/j45zix7bw2bb89ywg3fa68rw72ap0b66-ocaml5.4.1-ctypes-foreign-0.24.0/lib/ocaml/5.4.1/site-lib/ctypes-foreign -I /nix/store/jnfhqz0sapg82xf1wzz7ca1q61wd6ivr-ocaml5.4.1-bin_prot-0.17.0/lib/ocaml/5.4.1/site-lib/bin_prot -I /nix/store/jnfhqz0sapg82xf1wzz7ca1q61wd6ivr-ocaml5.4.1-bin_prot-0.17.0/lib/ocaml/5.4.1/site-lib/bin_prot/shape -I /nix/store/jq39xj4wis7j6d4wadrz3fr6pmpaz64q-ocaml5.4.1-uopt-0.17.0/lib/ocaml/5.4.1/site-lib/uopt -I /nix/store/k0wmy9z05m006m3l08bn80wq2bymk644-ocaml5.4.1-ppx_compare-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_compare/runtime-lib -I /nix/store/kgsc94w9sncqcr7zfi8prn03ih1ri400-ocaml5.4.1-ppx_enumerate-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_enumerate/runtime-lib -I /nix/store/l4y7x0ma9kmcqai81ry0i4g5gim9dbl9-ocaml5.4.1-cohttp-async-5.3.1/lib/ocaml/5.4.1/site-lib/cohttp-async -I /nix/store/lkfphlbg5fk6x732wr245wlmz9a96gfq-ocaml5.4.1-timezone-0.17.0/lib/ocaml/5.4.1/site-lib/timezone -I /nix/store/mrww42nbmzc2dsy8fqsk4c3v0b91rb8j-ocaml5.4.1-ocaml_intrinsics_kernel-0.17.0/lib/ocaml/5.4.1/site-lib/ocaml_intrinsics_kernel -I /nix/store/n8f0k29hyrryqxildjpwqgv71f1hx77j-ocaml5.4.1-int_repr-0.17.0/lib/ocaml/5.4.1/site-lib/int_repr -I /nix/store/nq3g4d5w31kiaw6fdwlzdhnp0j0q1ca3-ocaml5.4.1-angstrom-0.16.1/lib/ocaml/5.4.1/site-lib/angstrom -I /nix/store/p2c1h73v9wkwqqcrrc3iksaxdz4bxjas-ocaml5.4.1-async-0.17.0/lib/ocaml/5.4.1/site-lib/async -I /nix/store/p2c1h73v9wkwqqcrrc3iksaxdz4bxjas-ocaml5.4.1-async-0.17.0/lib/ocaml/5.4.1/site-lib/async/async_command -I /nix/store/p2c1h73v9wkwqqcrrc3iksaxdz4bxjas-ocaml5.4.1-async-0.17.0/lib/ocaml/5.4.1/site-lib/async/async_quickcheck -I /nix/store/p2c1h73v9wkwqqcrrc3iksaxdz4bxjas-ocaml5.4.1-async-0.17.0/lib/ocaml/5.4.1/site-lib/async/async_rpc -I /nix/store/pw4r0km4cxii1sv0m8pqbkbhijqf7732-ocaml5.4.1-variantslib-0.17.0/lib/ocaml/5.4.1/site-lib/variantslib -I /nix/store/qgyz3z166g3zxdbjwr2jldrs10j441y9-ocaml5.4.1-sexplib0-0.17.0/lib/ocaml/5.4.1/site-lib/sexplib0 -I /nix/store/qsyqy01znmsxqd9avxlmrkafr4mnm3yg-ocaml5.4.1-ipaddr-sexp-5.6.2/lib/ocaml/5.4.1/site-lib/ipaddr-sexp -I /nix/store/rkb0hmvpcrkb9s1b5klw9qzr42k0nb7d-ocaml5.4.1-domain-name-0.5.0/lib/ocaml/5.4.1/site-lib/domain-name -I /nix/store/sd3a4a51nfawfykqj2c8bpppnhm0gch9-ocaml5.4.1-base-0.17.2/lib/ocaml/5.4.1/site-lib/base -I /nix/store/sd3a4a51nfawfykqj2c8bpppnhm0gch9-ocaml5.4.1-base-0.17.2/lib/ocaml/5.4.1/site-lib/base/base_internalhash_types -I /nix/store/sd3a4a51nfawfykqj2c8bpppnhm0gch9-ocaml5.4.1-base-0.17.2/lib/ocaml/5.4.1/site-lib/base/md5 -I /nix/store/sd3a4a51nfawfykqj2c8bpppnhm0gch9-ocaml5.4.1-base-0.17.2/lib/ocaml/5.4.1/site-lib/base/shadow_stdlib -I /nix/store/sna6h95sb9vfqcdhdkvh8kxcfkdaayz5-ocaml5.4.1-integers-0.7.0/lib/ocaml/5.4.1/site-lib/integers -I /nix/store/vvcfj49qlbx6naf7825z76d25hgyy56x-ocaml5.4.1-jane-street-headers-0.17.0/lib/ocaml/5.4.1/site-lib/jane-street-headers -I /nix/store/wa4l0fh3avbvqyplz27j6siiacdh2qf8-ocaml5.4.1-seq-0.1/lib/ocaml/5.4.1/site-lib/seq -I /nix/store/waw5n6xkv5vmxrwxgg6nw27vvb4ljf91-ocaml5.4.1-fmt-0.11.0/lib/ocaml/5.4.1/site-lib/fmt -I /nix/store/wj5lgakvm09bnwxjmay4r9xkwdsf9fjc-ocaml5.4.1-logs-0.10.0/lib/ocaml/5.4.1/site-lib/logs -I /nix/store/wj5lgakvm09bnwxjmay4r9xkwdsf9fjc-ocaml5.4.1-logs-0.10.0/lib/ocaml/5.4.1/site-lib/logs/fmt -I /nix/store/wyny6bm008zcv486qww02535im8f2pmq-ocaml5.4.1-magic-mime-1.3.1/lib/ocaml/5.4.1/site-lib/magic-mime -I /nix/store/x71a8bv57kz7326hwv0abzpx6ihsa099-ocaml5.4.1-zstandard-0.17.0/lib/ocaml/5.4.1/site-lib/zstandard -I /nix/store/x71a8bv57kz7326hwv0abzpx6ihsa099-ocaml5.4.1-zstandard-0.17.0/lib/ocaml/5.4.1/site-lib/zstandard/bindings -I /nix/store/xakdkmbvkgxm2igyypnndcsc42ard347-ocaml5.4.1-async_unix-0.17.0/lib/ocaml/5.4.1/site-lib/async_unix -I /nix/store/xakdkmbvkgxm2igyypnndcsc42ard347-ocaml5.4.1-async_unix-0.17.0/lib/ocaml/5.4.1/site-lib/async_unix/thread_pool -I /nix/store/xakdkmbvkgxm2igyypnndcsc42ard347-ocaml5.4.1-async_unix-0.17.0/lib/ocaml/5.4.1/site-lib/async_unix/thread_safe_ivar -I /nix/store/xdlfiaz0rhhpyjyxl45zshxicxgj0aii-ocaml5.4.1-ppxlib-0.38.0/lib/ocaml/5.4.1/site-lib/ppxlib/print_diff -I /nix/store/xmi5kpd4wg36chfxa998r88avr91aj27-ocaml5.4.1-macaddr-5.6.2/lib/ocaml/5.4.1/site-lib/macaddr -I /nix/store/y10fbydwhicqvpwypw938cqgrik8iw5k-ocaml5.4.1-fieldslib-0.17.0/lib/ocaml/5.4.1/site-lib/fieldslib -I /nix/store/z097nvl2r8b1k17nm1c6wrc6z99hymaq-ocaml5.4.1-ppx_module_timer-0.17.0/lib/ocaml/5.4.1/site-lib/ppx_module_timer/runtime -I /nix/store/z62ki02ahx0563jy28jka5998rgja1c1-ocaml5.4.1-uri-sexp-4.4.0/lib/ocaml/5.4.1/site-lib/uri-sexp -I lib/magic_trace/src/.magic_trace.objs/byte -I lib/magic_trace/src/.magic_trace.objs/native -I vendor/fzf/src/.fzf.objs/byte -I vendor/fzf/src/.fzf.objs/native -I vendor/tracing/src/.tracing.objs/byte -I vendor/tracing/src/.tracing.objs/native -I vendor/tracing/zero/.tracing_zero.objs/byte -I vendor/tracing/zero/.tracing_zero.objs/native -cmi-file src/.magic_trace_lib.objs/byte/magic_trace_lib__Trace.cmi -no-alias-deps -open Magic_trace_lib -o src/.magic_trace_lib.objs/native/magic_trace_lib__Trace.cmx -c -impl src/trace.pp.ml)
File &quot;src/trace.ml&quot;, line 481, characters 4-13:
481 |     Ivar.fill exited_ivar ();
          ^^^^^^^^^
Alert deprecated: Async.Ivar.fill
[since 2023-04] Use [fill_exn]
Done: 98% (872/888, 16 left, 2 failed) (jobs: 1)

Done: 98% (874/888, 14 left, 2 failed) (jobs: 2)

Done: 98% (877/888, 11 left, 2 failed) (jobs: 1)
                                                </pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 57 packages built:

- ani-cli
- ani-skip
- arsenal
- arsenal.dist
- dra-cla
- felix-fm
- fzf
- fzf-git-sh
- fzf.man
- gh-f
- gh-notify
- git-smash
- git-toolbelt
- git-worktree-switcher
- gophertube
- jj-fzf
- jq-zsh-plugin
- kakounePlugins.fzf-kak
- kns
- mov-cli
- mov-cli.dist
- navi
- noogle-search
- ocamlPackages.fzf (ocamlPackages.janeStreet.fzf, ocamlPackages_latest.fzf, ocamlPackages_latest.janeStreet.fzf)
- python313Packages.iterfzf
- python313Packages.iterfzf.dist
- python313Packages.pyfzf
- python313Packages.pyfzf.dist
- python313Packages.typer-shell
- python313Packages.typer-shell.dist
- python314Packages.iterfzf
- python314Packages.iterfzf.dist
- python314Packages.pyfzf
- python314Packages.pyfzf.dist
- python314Packages.typer-shell
- python314Packages.typer-shell.dist
- ripgrep-all
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.fuzzback
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.session-wizard
- tmuxPlugins.t-smart-tmux-session-manager
- tmuxPlugins.tmux-fzf
- tmuxPlugins.tmux-sessionx
- ugit
- unipicker
- vimPlugins.fzf-lua
- vimPlugins.fzf-wrapper
- wikiman
- wtwitch
- xmloscopy
- yazi
- ytfzf
- zoxide
- zsh-forgit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 61 packages built:

- ani-cli
- ani-skip
- arsenal
- arsenal.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- dra-cla
- felix-fm
- fzf
- fzf-git-sh
- fzf.man
- gh-f
- gh-notify
- git-smash
- git-toolbelt
- git-worktree-switcher
- gophertube
- jj-fzf
- jq-zsh-plugin
- kakounePlugins.fzf-kak
- kns
- mov-cli
- mov-cli.dist
- mycli
- mycli.dist
- navi
- noogle-search
- ocamlPackages.fzf (ocamlPackages.janeStreet.fzf, ocamlPackages_latest.fzf, ocamlPackages_latest.janeStreet.fzf)
- python313Packages.iterfzf
- python313Packages.iterfzf.dist
- python313Packages.pyfzf
- python313Packages.pyfzf.dist
- python313Packages.typer-shell
- python313Packages.typer-shell.dist
- python314Packages.iterfzf
- python314Packages.iterfzf.dist
- python314Packages.pyfzf
- python314Packages.pyfzf.dist
- python314Packages.typer-shell
- python314Packages.typer-shell.dist
- ripgrep-all
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.fuzzback
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.session-wizard
- tmuxPlugins.t-smart-tmux-session-manager
- tmuxPlugins.tmux-fzf
- tmuxPlugins.tmux-sessionx
- ugit
- unipicker
- vimPlugins.fzf-lua
- vimPlugins.fzf-wrapper
- wikiman
- wtwitch
- xmloscopy
- yazi
- ytfzf
- zoxide
- zsh-forgit
