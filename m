From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: 2.0.23 -> 2.0.26
Date: Sat, 22 Nov 2025 16:43:16 +0000
Message-ID: <463914.c3566873137@nixpkgs.nixlore.dev>
In-Reply-To: <463914@nixpkgs.nixlore.dev>
References: <463914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463914#issuecomment-3566873137
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463914`
Commit: [`44791019d952559f94266aa911f9c452a3056757`](https://github.com/NixOS/nixpkgs/commit/44791019d952559f94266aa911f9c452a3056757) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44791019d952559f94266aa911f9c452a3056757..pull/463914/head))
Merge: [`ec7b41d14c5ea77b0ccd308aa637a72127065c4e`](https://github.com/NixOS/nixpkgs/commit/ec7b41d14c5ea77b0ccd308aa637a72127065c4e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19589473657

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463914-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m78f7r9girfiiyn4km7yzf75rmrbw9mf-coreaction-5.0.0 \
  /nix/store/jlxm3m9ggx5f5v6sjgiwn8qx5a8f0xgg-corearchiver-5.0.0 \
  /nix/store/1pcisnvgdszw2n08k32vsrm223m2n2dc-corefm-5.0.0 \
  /nix/store/9khpncmig6ggg585rc5p2s1xwb2wmfqq-coregarage-5.0.0 \
  /nix/store/r4dvrys9g2cxyh2g7m3r5azk4vj7lrhc-corehunt-5.0.0 \
  /nix/store/hq8axy2xvpiqvv1i991vbkzk81cal7sb-coreimage-5.0.0 \
  /nix/store/4cclpva69lnmcbq0avb06lmkqvglk61w-coreinfo-5.0.0 \
  /nix/store/vycvd74jcwz7db8q2nsynf26ln3jhcx3-corekeyboard-5.0.0 \
  /nix/store/zjivn4bpj9b86zfhvdvrsfayja1chjph-corepad-5.0.0 \
  /nix/store/9inqk56yycv1s231ggcbqafsqb0jyfas-corepaint-5.0.0 \
  /nix/store/6p3hzpwbjmqjjw4nwk8k0b62rq6qkzly-corepdf-5.0.0 \
  /nix/store/rpnzhqqpqcmxhwjw0kmhkld4i99fzdih-corepins-5.0.0 \
  /nix/store/0wz1hg5bd5d7gxg4mmp7ir0bxva52nyx-corerenamer-5.0.0 \
  /nix/store/3hy4k4xxslpnc7jw2w419g2z2bsw9ap7-coreshot-5.0.0 \
  /nix/store/cqnw33i4rjp5cbf12ffb6f9lgc5jc0rf-corestats-5.0.0 \
  /nix/store/6ljn3h7vz7fpiglzh5dnc0h1ljp33v6p-coreterminal-5.0.0 \
  /nix/store/65r12n53xraq0a21dl8g8k1dx964b8bq-coretime-5.0.1 \
  /nix/store/pi6fmhgz6rkyxl8rh0789v0hkrg52vbs-coretoppings-5.0.0 \
  /nix/store/0krj8phkjkbk12yiggq8kyam66300x7n-coreuniverse-5.0.0 \
  /nix/store/lplcpsxlqm6hsynbj6c67s27g64b84hr-libcsys-5.0.0 \
  /nix/store/r2vvad26x6jhfpqr4dasxib6xwzzy58c-adapta-gtk-theme-3.95.0.11 \
  /nix/store/g1fwww5gjayk0zyn6qsbj2szg6w9nw6w-almanah-0.12.4 \
  /nix/store/3n5cjl398drip1cvm89lq2ddzj7vdx5z-appvm-0.6 \
  /nix/store/7p22f25j44fdh3lksf4qxw0i8w4myk0j-ascii-3.30 \
  /nix/store/cx7am4xq389pr0ai6n6r3h6wfa6pzcii-asciidoctor-2.0.26 \
  /nix/store/my408f50jbaj183qb7xd5ynj2jc8cm2c-astal-mpris-0-unstable-2025-11-07 \
  /nix/store/qph1m96xxzlxj6kgpvr6g09vhmw3gyp5-awesome-4.3 \
  /nix/store/x3hw4qziiqr93ihlmmdmg89q90mx1bz7-awesome-4.3-doc \
  /nix/store/kb03zifgpcip6b6cicxvfy1ja1ni0x98-ayatana-indicator-datetime-25.4.0 \
  /nix/store/zlz4p89ayq7yb9s63k90v7agbvqnvsap-blivet-gui-2.6.0 \
  /nix/store/ss70i2q6ik1m8ivr33mwz08p30f5g8q2-blivet-gui-2.6.0-dist \
  /nix/store/5lh4qxjlfann218xmnl3nmbsshf6mds6-bluespec-2024.07 \
  /nix/store/zfkzh700z8b2yidhal37vdpv1z6k6nf5-bluespec-2024.07-doc \
  /nix/store/2cf3djzn32x52jvzcwrav3ql4q83dn7i-bpftrace-0.24.1 \
  /nix/store/i25iyhy904c526j6dhsxnvjf2n7s9aia-bpftrace-0.24.1-man \
  /nix/store/l3r1r2szmqm0npq01in0zhj7xz210r8q-btrbk-0.32.6 \
  /nix/store/2wwlf6ylix95ad7h582882r0hc5c9jw0-bubblemail-1.9 \
  /nix/store/ai5816cimp71a556nybqdx5jl8f5sm7z-bubblemail-1.9-dist \
  /nix/store/2bs3vm9c26c6w8h0dw9xxck0h4d31p7g-budgie-control-center-1.4.1 \
  /nix/store/gik3j103x9bcqik6p8k49x9alcg1y126-budgie-control-center-1.4.1-debug \
  /nix/store/60sf1mfi15d5pzj9hgsagyql2w2p8rmj-bundix-2.5.2 \
  /nix/store/if9fqr99kqkbgk8inkzanns23k2zx2da-cabal2nix-2.20.1 \
  /nix/store/vdnc6c7sjfdw2qjz6zcxgh4fqfa5hdr9-cantata-3.3.1 \
  /nix/store/lzxjqi7qfcdnph6vc7fp7d44j0dxx6ip-ccache-4.12.1 \
  /nix/store/r5dizjg23nbichvlzd7kmfyi9683pgcz-ccache-4.12.1-man \
  /nix/store/24pi2mrjszfbphv5w1q3dhlji5qgbih9-stdenv-linux \
  /nix/store/xlhra7m639w691q5an5s64gjrqxnynfq-ccache-links-wrapper-4.12.1 \
  /nix/store/35hnf9b9bajnm8rlb8ghlc767vs5l6pj-cheese-44.1 \
  /nix/store/zhjz4fcphbq6hv3qgvb5xj48lirzr4ny-cheese-44.1-devdoc \
  /nix/store/p3grrd216lw43cyhs4jp1msijww1hl8s-cheese-44.1-man \
  /nix/store/r5iks2wn1adkwfvvq2hbpryw6agjwha1-chirpstack-concentratord-4.5.3 \
  /nix/store/7c73n471hq96wfj8d9c42lavs5sym1mp-cinnamon-gsettings-overrides \
  /nix/store/r4wmqkm8mifcxj75iis92hc3kfp5sfcf-cinnamon-screensaver-6.4.1 \
  /nix/store/ymrmx4gqk7d46x5bmhlc08v47542l97d-cinnamon-6.4.13 \
  /nix/store/smsx0w2ndwpb4d6xar2zhp1brz4qh5b6-clementine-1.4.1-58-gbae968a2f \
  /nix/store/q19pam17zyk4r7jx599zmg0dcc20pp8m-collectd-5.12.0 \
  /nix/store/84xz64whi7an8q3yiqsd210mfrqzwdwf-compactor-1.2.3 \
  /nix/store/la27494rjss7n1q3l13zwj025jyzlib3-corto-2025.07 \
  /nix/store/ab35nvvkbdh4wx1d3sq29nrjx89c4vcv-crate2nix-0.14.1 \
  /nix/store/6hffdln1nc3wq448gr3ax0g532rvk7ba-crush-0.18.3 \
  /nix/store/j2gy1ln5j3gph7p3bbm69ml8mpzccp2i-crystal2nix-0.3.1 \
  /nix/store/gwxzfic58vcw9lgsm5p30vvj2r7zi0w9-darkradiant-3.9.0 \
  /nix/store/jbsr4kf8ykgwmkkpwb794p28vki3girm-dbmonster-0-unstable-2022-09-17 \
  /nix/store/8s1k37fszpqyvvzar2yra5qlzbpk811f-diffoscope-309 \
  /nix/store/i2lkch5w295b2i6zz54nv0f919pgnn3h-diffoscope-309-dist \
  /nix/store/xrld3qb27h10d0md0fxh66vfkkzvb824-diffoscope-309-man \
  /nix/store/rg84j3my5kri73ygnyhjw2c55ildgsh0-diffoscope-309 \
  /nix/store/yd6pk5kikwkqc9a8plyw6213y8f2jqqv-diffoscope-309-dist \
  /nix/store/196k2ix8h0gbv558h2k5sdnfn7xwif4l-diffoscope-309-man \
  /nix/store/gpzxsrnhz79gr0q4zngjh57a1vhk8mhv-doas-sudo-shim-0.1.2 \
  /nix/store/6brfvc01hbz0x2qbmaai8bgxziisp3mn-docker-machine-kvm2-1.37.0 \
  /nix/store/8jv4w34lkdva4fqhhas0adzkpfkl3lph-drbd-9.33.0 \
  /nix/store/0vm3bg1kyzy6v0v3wkzhdmg2s4yx1576-dub-to-nix \
  /nix/store/iyj2lkzvrv7j7mj9pr2brh6q4jjgdl33-easyrpg-player-0.8.1.1 \
  /nix/store/rcds7682aqia1klpsp2zhx8z2qjjk3fq-emilua-0.11.7 \
  /nix/store/zkcmjh5nnvibimpr5kvfxhgcnsrwnzyj-emilua_beast-1.1.2 \
  /nix/store/fzyfp5zkcizlw9icjgkq6y7pzfhzi0mp-emilua-bech32-1.1.1 \
  /nix/store/n5ar8whjv8dflwc8y60kfncgj7vq41hm-emilua-botan-1.2.1 \
  /nix/store/wfjcf3nxbmwqcp1vls3r972jk8whqxj4-emilua-qt5-1.0.2 \
  /nix/store/1xcysk2q0q69a4h2d7gpw7fzbwxg89yq-emilua-qt6-1.2.2 \
  /nix/store/qhv8v39bq5941ry44pp0n8ps0f9xi550-emilua-secp256k1-0.5.1 \
  /nix/store/bm88zsr4c96f9ps3c6cdj4wh06xq7jyq-emilua-this-thread-1.0.3 \
  /nix/store/p2acw2rpxy2sbjy1h2rapfflrycg47rj-endeavour-43.0 \
  /nix/store/3j70jkjx5mw123rgr211i31xnfvgljkr-enlightenment-0.27.1 \
  /nix/store/1llfg5gp20fiqqnpgs7hfd3x5haadk52-envision-2.0.1 \
  /nix/store/ykqj9jcizyxlq7nrj1v4sgawrk6a3bvk-eos-installer-5.1.0 \
  /nix/store/91h982rl7n2h22fw0918nfzv2yksa67c-esh-0.1.1 \
  /nix/store/q3yiipgpbv3gyn23w1ii53ir71227szc-evolution-data-server-3.58.1 \
  /nix/store/an18hkiqnhkyy07p8a0jxcjkyd40lmr0-evolution-data-server-3.58.1-dev \
  /nix/store/pxx4g86nw9y0j5hfwkbm42cpw5i1jy2h-evolution-data-server-3.58.1 \
  /nix/store/47mplmiyx7s07aayb2dqiazk3s47pihx-evolution-data-server-3.58.1-dev \
  /nix/store/cnc1r8q29spa3n85waqzmvwfda6vnbxn-evolution-ews-3.58.1 \
  /nix/store/vqk3l095hznmh95ac4ay3agqzbgilbba-evolution-3.58.1 \
  /nix/store/4y308c7dr2f5j39nz4r9lyqn7km7r3gn-evolution-3.58.1-man \
  /nix/store/03rqjbwkvcr0dcy0fw9mlmgw696m375z-evolution-with-plugins \
  /nix/store/w2r3lpiplsbkwwpmmsgn27cd48vl9xw3-exaile-4.2.0 \
  /nix/store/srafccmpjapri6cbpddnp792ax0fbgs2-fdroidserver-2.4.2 \
  /nix/store/ihgx5hilf39mxhrk0bcl71m8il5prxvm-fdroidserver-2.4.2-dist \
  /nix/store/bzsz0bjncxjplx9i0gz29ix9h1ix87cn-folks-0.15.9 \
  /nix/store/d7y5h7vfil6pz5ih6w07r9bfa7bwkwcj-folks-0.15.9-dev \
  /nix/store/asly2lk54b05m46k5irrrz4833fmlqgn-folks-0.15.9-devdoc \
  /nix/store/jmmf09rwb2h4nyfbmy9hzl31989h223z-fvwm3-1.1.0 \
  /nix/store/vq435bk0v0j4b4xvgmlgm60ajj1z613i-galaxis-1.11 \
  /nix/store/5hf9k50skq0b2fr9drfyg8xxkdzz41jb-galaxis-1.11-man \
  /nix/store/all90qdfxzrpi61v1rw3q6y5dg12d8mz-gcalcli-4.5.1 \
  /nix/store/3ad3ycirr5a1y92142519n0g7ydgfmwk-gcalcli-4.5.1-dist \
  /nix/store/mszhapxhvsrsj4gi0wy9wd4i2nnkpqpc-geary-46.0 \
  /nix/store/hc48iazj61lcz135lyir0gi7f47l1n10-git-lfs-3.7.1 \
  /nix/store/hrr1rw8zr5kcpw2v30vkqka6lsqqhdia-git-unroll-0-unstable-2025-08-14 \
  /nix/store/3a50ls2ch0b124ip6bg597jbi67z55rd-gitg-44 \
  /nix/store/bycxjgym5x0rp9wpc007s73ba500hgpr-github-backup-0.51.3 \
  /nix/store/l6bhp6bhr6mq4h1kkb4gysfjkxpd51jq-github-backup-0.51.3-dist \
  /nix/store/s25w9gp4hy6z40s3qf3g600kfr6z95gj-gnome-applets-3.58.0 \
  /nix/store/jz3w0x2f4l6f1dvsgfidf1xh42x4k4zg-gnome-boxes-49.0 \
  /nix/store/v4yk2gii46vnnk698ww9yn6y1jq9zhh7-gnome-browser-connector-42.1 \
  /nix/store/nk2jwjxg54ywnwqmmafq91l2y9xilj4f-gnome-calendar-49.0.1 \
  /nix/store/gam9zf3sqazqfd38h6ca10x3qj300in8-gnome-contacts-49.0 \
  /nix/store/kd9pk8951krza1rz06l52hnr7gjia835-gnome-control-center-49.1 \
  /nix/store/nxi2zk1i6zinqm3sxrqymgjyh1awmp0v-gnome-control-center-49.1-debug \
  /nix/store/a0awfvf8dmafiwph5s9fv1yw5jjdmnp2-gnome-disk-utility-46.1 \
  /nix/store/fsd5z5c7hqpffbsi7c528kliin30c9w8-gnome-flashback-3.58.0 \
  /nix/store/dd2cc5vwni4rpgigcjjpir2ywq6xsxy4-gnome-multi-writer-3.35.90 \
  /nix/store/yry978rhhcliijpgrq7mjf817x4qyipd-gnome-music-49.1 \
  /nix/store/rn9m6xcsvwpvzndfb7rzg3ch6svrkhs2-gnome-notes-40.2 \
  /nix/store/z51kw7y5cckdyp4k3q568zyy5bjac7k9-gnome-online-accounts-gtk-3.50.8 \
  /nix/store/fang0gchjq6i8ddgj6m21qdr23ykgf2i-gnome-online-accounts-3.56.1 \
  /nix/store/3xhv2q75d8nvhzrxb4d38ssab473qgw0-gnome-online-accounts-3.56.1-debug \
  /nix/store/7wsf3mby8fpzg0x4rn52i2m4vdk4s4z9-gnome-online-accounts-3.56.1-dev \
  /nix/store/3gzzpcxwji873xma7gswzbnsc8lj4a1l-gnome-online-accounts-3.56.1-devdoc \
  /nix/store/vlqijn9wxvi76dxywmzl649y6mcla8wp-gnome-online-accounts-3.56.1-man \
  /nix/store/b35z4s4vb703pw9wxsh497l4binwdz6n-gnome-panel-with-modules-3.58.1 \
  /nix/store/jk4dg9d5v4rk3f0zczmifn83ffd7sq7s-gnome-panel-3.58.1 \
  /nix/store/v64irk44wnk6yb1sp12kcjhl2k0dnyby-gnome-panel-3.58.1-dev \
  /nix/store/9h11knw4s72hqq6gg09y7mcada1q8vnn-gnome-panel-3.58.1-man \
  /nix/store/xp889kb4cdmaqjas9bc86iq2nb1913cp-gnome-photos-44.0 \
  /nix/store/mnyhk1p6pg4bs6rgyq6fcsnadb0kw3sd-gnome-photos-44.0-installedTests \
  /nix/store/kfixdf4sffd0mn3xdlvzaabv35337x84-gnome-session-49.1 \
  /nix/store/h64x7bsd7hf0r84d3ivmxaf4xqlwafjl-gnome-session-49.1-debug \
  /nix/store/6wj37254ywd09a6qjbv6aj9l00963na7-gnome-session-49.1-sessions \
  /nix/store/bbaam9xps4wfvy67w2n0zdmn0yvlrhq1-gnome-shell-49.1 \
  /nix/store/fwxm34bxh680ikcw18giwzsx8df4xkhv-gnome-shell-49.1-debug \
  /nix/store/l2l29i5995i5pcpszh8z447fdrwxkxlv-gnome-shell-49.1-devdoc \
  /nix/store/wibsdqpplpaarjdj7sgr7dhzqgagzrhw-gnome-tweaks-49.0 \
  /nix/store/lqh6xcigzy91kk2m536r3p75d1xr0sj1-gvfs-1.58.0 \
  /nix/store/68w2z7hihw5mgs88cmx6kgks06p11lnm-gvfs-1.58.0-debug \
  /nix/store/zyl1vcpzr64vk4ffcjm048cd5qkxxbib-gnome-gsettings-overrides \
  /nix/store/r5cq73rvb6wmpzpgfys5rp5gzdn7xzy2-gnome-shell-extension-EasyScreenCast-1.12.0 \
  /nix/store/0v180fnamq3d9k70d4g8ipmps5n2bj4z-gnome-shell-extension-gsconnect-71 \
  /nix/store/jrfkqsijm8yp5zd48z8ijnp2iassa25j-gnome-shell-extension-gsconnect-71-installedTests \
  /nix/store/ipayxc90nrhajw8hn9586qvb4ynl7qk1-greed-4.3 \
  /nix/store/ccdxfgg6cpg4ny4sm70lz9wpbdw4bam1-grilo-plugins-0.3.18 \
  /nix/store/84fsndvsnbgb8w3hv8z264r9r2wphmvf-grml-zsh-config-0.19.25 \
  /nix/store/rp0wy9fa8j912c3fzdchlhggpl8jb7iz-gvfs-1.58.0 \
  /nix/store/a92d05bzg4h4q40qy382kkd951vd64bi-gvfs-1.58.0-debug \
  /nix/store/s4nlknvf4fzizfz4hqaryayjxwxrp789-hardinfo2-2.2.13 \
  /nix/store/ga0dljmdg95rxw9vm9xcxqz0pl5xadz8-cli-nix-0.2.0.2 \
  /nix/store/x2p3pz6pg0978mg93dqj81hpszw33rgk-cli-nix-0.2.0.2-doc \
  /nix/store/n83r4bkxz5m4hagciqczpy19k3p90zsh-nix-thunk-0.7.2.2 \
  /nix/store/fl1jw5v1cb9jdwg35ipfhr18amd611yj-nix-thunk-0.7.2.2-doc \
  /nix/store/kn4bkq7zvdbpdj1vyr0b2clgw968l7ag-nvfetcher-0.7.0.0 \
  /nix/store/j8i23ppql2pxwlkl70749nqadl8fi5xi-nvfetcher-0.7.0.0-doc \
  /nix/store/ach9b555svfad99nxlh6r4jv32p8cd8k-update-nix-fetchgit-0.2.11 \
  /nix/store/l7jgnw3c2h1sdv6kslb5mxzxnwsisqn9-update-nix-fetchgit-0.2.11-doc \
  /nix/store/fm3b1ijcncbc7iw4i4x69zpr0ajqkwiz-hfinger-0.2.2 \
  /nix/store/gqp3kass88smpx762wk5njxg90ba3z9r-hfinger-0.2.2-dist \
  /nix/store/yrw1s287sqyv8m9ljwrykllfxy5fs4qj-hyprpanel-0-unstable-2025-11-07 \
  /nix/store/is274i6ixl3ay6rlrb8ga76qii362qxy-jtdx-unstable-2022-03-01 \
  /nix/store/iinb50d5va6kshbd3299zdvr09qrz3sx-kcl-0.11.4 \
  /nix/store/jhvllfrax8i0p12p6718vm91sjyxchc0-keepassxc-2.7.10 \
  /nix/store/7vfq7irx6ndr8x590n13g4bj0aym84q7-krunvm-0.2.4 \
  /nix/store/1dly1x1124d0yxas7yzkhl4ss351b7gv-libblockdev-3.4.0 \
  /nix/store/lsbj5qj12gkbki5yizh26q3pvm13m3jb-libblockdev-3.4.0-dev \
  /nix/store/kl9jhhrjwkj8ihlp9s46zjbgbsdlnryn-libblockdev-3.4.0-devdoc \
  /nix/store/pcwwvip7js140mzgkysh6ymfxxhyhjkv-libblockdev-3.4.0-python \
  /nix/store/k3jlv01axxk6kmfwwc8w84k99hnam0j3-libguestfs-1.56.2 \
  /nix/store/jsc5d8dpar6n02qy9qhh130f2kw0cjdy-libguestfs-1.56.2-guestfsd \
  /nix/store/zb7g4s9ksdzzkmhnqrzqigvkqz8wdafr-libmsgraph-0.3.3 \
  /nix/store/frf5r8m98i8sasb23v17mk0fqnp1mg2s-libmsgraph-0.3.3-dev \
  /nix/store/mdqqkms3japd06f01fwq5q8f7ms72az5-libmsgraph-0.3.3-devdoc \
  /nix/store/lkh1820ics01avlpr7hpa7pbqwq01j8r-libndctl-83 \
  /nix/store/a1rf3m2b3a8hids9rbffn7gjan9y9lfc-libndctl-83-dev \
  /nix/store/6jb04m1vrx7pivqhmp5w7rnaj2xaf9dx-libndctl-83-man \
  /nix/store/h9ljn1b5mrn1yf2yy1w5qjv0p6qgjl6c-librenms-25.10.0 \
  /nix/store/fb5v4wlrrrw14ym4h9x34qfjny93z2gh-libretro-easyrpg-0.8.1.1 \
  /nix/store/msw1pmix7pwz2qfhkicnp383kc55g481-libvirt-dbus-1.4.1 \
  /nix/store/b05i7ql13dqcfnhc43g3hm5c0vcsa6mj-libvirt-dbus-1.4.1-man \
  /nix/store/a0b0wvcal5n4pkaa0vpd8y70rdkf5f9z-libvirt-glib-5.0.0 \
  /nix/store/qb748fm3f7imqy4c6q6vhbkvmcai6hjz-libvirt-glib-5.0.0-dev \
  /nix/store/gb7k2757dqr89hgn4s2kgszkbjfn7ngz-libvirt-glib-5.0.0-devdoc \
  /nix/store/m2jlh84i9vrimz3nck0rl8nj9vvv46i7-libvirt-11.7.0 \
  /nix/store/jcjfcxblpl1m6k80vnx4zlsjb4nwdamy-libvmi-0.14.0-unstable-2025-04-09 \
  /nix/store/zn0mwammhx3sf681nr1q1lmnj6dmmzgl-libvmi-0.14.0-unstable-2025-04-09-dev \
  /nix/store/j691vi5n7z8p2b8k96lnwwp70knrmqrp-libvmi-0.14.0-unstable-2025-04-09-lib \
  /nix/store/yvzq2qyq59914dsfr43n7gdni116z7m8-listenbrainz-mpd-2.3.9 \
  /nix/store/hm8fw7rf9b7i4in77bcm1209ks3vv8bx-nix-update-1.13.1 \
  /nix/store/d0r73varvz27qii68ln1519rd0ldxgxi-nix-update-1.13.1-dist \
  /nix/store/9n36czld3bs27818fmrnxlap0v4gs4dg-nix-update-1.13.1 \
  /nix/store/i8kfq3fphy7fdrx543clq7c8zq6rli10-nix-update-1.13.1-dist \
  /nix/store/bviy5fx2pbmsrfprhkf9jw1mrfcjnblr-localtunnel-2.0.2 \
  /nix/store/vr1za269xb5p95pdjq9m6akgpfvc27xd-lomiri-music-app-3.3.0 \
  /nix/store/ws2srk75wmvkm27bs2aqql4wag2apby4-mediascanner2-0.118 \
  /nix/store/0rnmy8v3mv7qwgq7p0vzzf8qlwqr4mqa-mediascanner2-0.118-dev \
  /nix/store/sbxxi1i06qj3mb9mkbzpk8q3mk04k4lf-lon-0.8.0 \
  /nix/store/i341bb9yw7cs7m3b52x4fshw9bk909aj-luarocks-packages-updater-0.0.1 \
  /nix/store/mi0smchh3vfbhlrjldbsd80a1lj5l7jy-luarocks-packages-updater-0.0.1-dist \
  /nix/store/yjxkfmgv349wp5p9l0zhq5a5sr43g78k-marble-shell-theme-48.3.2 \
  /nix/store/6dw0f1wrfshl1cszn3anbar29yp39syy-mate-control-center-1.28.1 \
  /nix/store/q678f8rsvf64l9ghg813ppibj929510r-mate-panel-with-applets-1.28.7 \
  /nix/store/r0h9jdlj3rnapzwilrxfql29akihqq8q-mate-panel-with-applets-1.28.7-man \
  /nix/store/ks9ah7r0nw39wm0cg28zfyisy1dnswkf-mate-settings-daemon-wrapped-1.28.0 \
  /nix/store/f5dpssc2awrv81fsqb4i2xn0flyvkn0a-mate-settings-daemon-wrapped-1.28.0-man \
  /nix/store/imm1a015fapxrs9mgbmxdv1icdqgyq13-mate-utils-1.28.0 \
  /nix/store/nlnm53d65cdy3j5y8paig0fnrn2hdf2l-mate-utils-1.28.0-man \
  /nix/store/q2vrzk0ry0388zjibr4z37fz81i8w7jp-matrix-gtk-theme-0-unstable-2025-10-15 \
  /nix/store/2hg81l7ibnj4ma76vdi6lb98ch33dj06-mdcat-2.7.1 \
  /nix/store/7s6md34pw8630a703ir6b492fhbmfl62-mdwatch-0.1.15 \
  /nix/store/bzm2hh8zh2h2a6spxkkhb3hd7nsh993n-mediawriter-5.2.9 \
  /nix/store/y40m9zr0p41qc33ifkjz0zc91yqs4dmw-meshlab-2025.07 \
  /nix/store/a04p7865a40zs563z8pvqchiq76bhjis-mgmt-1.0.1 \
  /nix/store/yczn76svccjwx98kvjj40c637kmr05pc-minikube-1.37.0 \
  /nix/store/04mvpf6lrzfk70cqg2z1w010jmjfkab0-mlv-app-1.15 \
  /nix/store/arv8izrw97gph1kfja7ibhazy2x3n356-mojave-gtk-theme-2024-11-15 \
  /nix/store/xkwf2ij0g0zvycf074ic736cbchfzaw0-nemo-fileroller-6.4.0 \
  /nix/store/fmrpkfzyc6wf3bqb0ndr1ddb7af271rm-nemo-preview-6.4.0 \
  /nix/store/6k3a25l5gzaa832raqp2qwkc1qdlvwgh-nemo-python-6.4.0 \
  /nix/store/in31gnnss9wwcznh8id0abfwvs2s4jzw-nemo-seahorse-6.4.0 \
  /nix/store/0lfdxdpprk6hrcklkxj76xbh24d7qykm-nemo-with-extensions-6.4.5 \
  /nix/store/82fl508x2kaxv2n961743qfrlbz21njy-nemo-6.4.5 \
  /nix/store/m1r05glkglrn2ayqzvk2q1zf85xjjpkj-nemo-6.4.5-dev \
  /nix/store/fgfp86h1qva49ky3hvkc646lnmkq6801-nemo-6.4.5-man \
  /nix/store/3kk68fbjqwlhpvqcpxr44y10kh7bcmr4-newsboat-2.41 \
  /nix/store/3plkk586gxbng62sw3gcr6fxrcjraf71-nim_lk-20250309 \
  /nix/store/7b5z99w43d7wja8skgwiirfqyak3myj3-nix-prefetch-git \
  /nix/store/bhi5npij5cc66q4p8l9k51lrnnjjyp4a-nix-prefetch-scripts \
  /nix/store/andaj87jg00fqkw3jympklqz3vwiiqsd-nix-update-source-0.7.0 \
  /nix/store/mfpifn9gg1k7rbrlsvxwk764lqgff0lx-nix-update-source-0.7.0-dist \
  /nix/store/6akcznayd2hb7y41c137dxq1y6x0lnj6-nix-update-1.13.1 \
  /nix/store/n57f9yca8lbba1asvk3d5mbx4q34qdpf-nix-update-1.13.1-dist \
  /nix/store/ldxp7frxnd02jqdp7g4d80cm0vn06nag-npins-0.3.1 \
  /nix/store/cdhmdr2wyv28v09hifirxncpj3h5hrpp-ns-usbloader-7.2 \
  /nix/store/6qnm55jiy1crhn44jl5xx2ks6vz8rpgk-nvfetcher-0.7.0.0 \
  /nix/store/drkq739zjf03d0h5np17k9adxh3ryhlb-ocaml-libvirt-0.6.1.5 \
  /nix/store/d0b92bw0lkw4j6cbg8kc5zda60nxpfb9-ocf-resource-agents \
  /nix/store/4dw7l3n4645k5jfa8xxhrdk14adkvfsy-ollama-0.12.11 \
  /nix/store/fjm2fdcdbhc7a32ak2ni76yga5p75zxi-open-adventure-1.20 \
  /nix/store/qwdq0x5k3m8fl1nph98jfz0scvgjgnch-openwebrx-1.2.2 \
  /nix/store/zgaxqx5ginaa2xwqfi8xax2imqarqyln-openwebrx-1.2.2-dist \
  /nix/store/6gr3yd78q4yywdxlw92av51pds100zrz-ostinato-1.3.0 \
  /nix/store/vhd3j4c663ccmxydfpzrwcrkwbzcw0w3-outline-1.1.0 \
  /nix/store/yrkxj2biq14b59sd9ljyxaskk813p210-pacemaker-3.0.1 \
  /nix/store/fpw5q1i931bgihk0y6k9q85xkwrzsxil-elementary-calendar-8.0.1 \
  /nix/store/vvawvdi4wm3sqvk6n5dpmc2lgvc32qvn-elementary-greeter-8.1.0 \
  /nix/store/rhxb9z3k2c3fcvmgrsxpkkv7jjwhxs77-elementary-mail-8.0.1 \
  /nix/store/b271xi17q2xykfgl15n3wl1mb0ylgz3h-elementary-monitor-8.0.0 \
  /nix/store/2znbgdl9al0pj4g17gv7c4crvndz4ipc-elementary-session-settings-8.1.0 \
  /nix/store/l9p8zaqnk8vvyp2z51hwg7amr9zkz8dp-elementary-tasks-6.3.3 \
  /nix/store/n4b30fvp3gp8xx07590zmirw70lp2ifs-switchboard-plug-about-8.2.2 \
  /nix/store/jd9v4qx8lzz6lfnhx323l9a9n88mxc4a-switchboard-plug-onlineaccounts-8.0.2 \
  /nix/store/r3miz7269nzrwq0b2jpznikc99k932d1-switchboard-with-plugs-8.0.3 \
  /nix/store/iycfg04a5scalr5s80avjd7jh00r0vws-wingpanel-applications-menu-8.0.1 \
  /nix/store/q4njg2hh9k3hsjxbjzz0f4n6xzz4vgsv-wingpanel-indicator-datetime-2.4.2 \
  /nix/store/v6qgrbllamnmmxc2w6bm43gjlkn52y67-wingpanel-with-indicators-8.0.3 \
  /nix/store/p9nb81wx9fq6y23ppa7aspp67vlw6fil-perl5.38.2-Sys-Virt-11.6.0 \
  /nix/store/8ki9w136b9614w6m3i79fkpssnrmm81h-perl5.38.2-Sys-Virt-11.6.0-devdoc \
  /nix/store/fwjpgaf9xjy2fi5prpvz2bjskhcvi3m3-perl5.40.0-Sys-Virt-11.6.0 \
  /nix/store/hg69b55cvqpih3773nqw6fjkdpyddbk9-perl5.40.0-Sys-Virt-11.6.0-devdoc \
  /nix/store/b6jfcyq4dwrhnh8xaf1nb05qlr375f7i-phosh-mobile-settings-0.50.0 \
  /nix/store/0bfgg45z5vdqx98389gr7yj71ax97rgb-phosh-0.50.0 \
  /nix/store/ggqnj6j986v0pqgqsiv3fw3axf51hh0p-picom-pijulius-8.2-unstable-2025-11-01 \
  /nix/store/4gpz508mzbk1b11wcwyp2fwm5ni0nblf-picom-12.5 \
  /nix/store/q9akbjjwvld5x6lw8q08syz02x3h07i6-pistol-0.5.3 \
  /nix/store/k20b039a8xkc7sq59pk80xlrnczc8ngd-planify-4.16.0 \
  /nix/store/kmh0h3z29yr7vmx1hj9kp6wkdij3ncrk-plasticity-25.2.11 \
  /nix/store/rdm4jsjfiygyir6i42n99yw4b0lh6izs-podman-bootc-0.1.2 \
  /nix/store/9h4i4vv6h74xrmamr4g46dphy0yyrkmy-prefetch-yarn-deps \
  /nix/store/5m1qnxhqdff1z48a8sndaqrnylfwbfp9-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/1120qziza9l0w5iic5wc27zm5y0nbl9j-prowlarr-2.1.5.5216 \
  /nix/store/6bpl18ff5x170r5jw11ly6vl809w316c-python3.12-blivet-3.12.1 \
  /nix/store/rbdhqm00sh4gl6b1abi7yc7icr1fhv0n-python3.12-blivet-3.12.1-dist \
  /nix/store/zf8h2fcsaq8byjpw0lkj9hf3ykkblxwj-python3.12-dissect-cobaltstrike-1.2.1 \
  /nix/store/sww1xqp8hgvwvxbmfh615n1slgb408iv-python3.12-dissect-cobaltstrike-1.2.1-dist \
  /nix/store/0cp89cw1ja5kg84dm9d6p4hg9bmnb6bb-libguestfs-1.56.2 \
  /nix/store/xaizn4cnj7hpmlayv09wc10g4k981z8g-libguestfs-1.56.2-guestfsd \
  /nix/store/psil5z6xw9k4dff12dn2whpq63ixyfag-python3.12-libvirt-11.7.0 \
  /nix/store/wqx8836q6b743dsp0b72b2mh51x5s6p6-python3.12-libvirt-11.7.0-dist \
  /nix/store/f11wyqhzab2g0a4lwn4039zbajfhblfd-python3.12-manuf-1.1.5 \
  /nix/store/2sfnwg9xx1vz2ahxwrqrvjmbyzpacqrv-python3.12-manuf-1.1.5-dist \
  /nix/store/f34nxsws2zpf6sm58s2fjrn5vz6a0njh-pymeshlab-2025.7 \
  /nix/store/s9lhbr92zhlmh4fikz7990p68hl2d321-python3.12-pyshark-0.6 \
  /nix/store/hmv6f9sllcl2qgfca69qrvmbv2900msb-python3.12-pyshark-0.6-dist \
  /nix/store/k7ab7niv00nnf3j1d6739n0bc5dcgnbz-xen-4.20.2 \
  /nix/store/jq3dvp7xyaycrjypbgwxrlgl6yrdk3d5-xen-4.20.2-boot \
  /nix/store/rwdikm1w06pd7ff5bk90839li869ihcz-xen-4.20.2-dev \
  /nix/store/4kddrbxazz70hqc4x5gqqmjhrx5a2ng5-xen-4.20.2-doc \
  /nix/store/cmrxcrdj4zap4cdaag78fx1bgd1nynfx-xen-4.20.2-man \
  /nix/store/v8ph88ggfgzw665lfcigaw2gz7mvjq2a-python3.13-blivet-3.12.1 \
  /nix/store/lwxxnv2nb4xszix504yzc8kkrhq383rz-python3.13-blivet-3.12.1-dist \
  /nix/store/25wc2cf0b7rf5mj0b1jgnjz132qj0yk7-python3.13-dissect-cobaltstrike-1.2.1 \
  /nix/store/r98djr9icb4lriz4vxra5h6mdnm81lqx-python3.13-dissect-cobaltstrike-1.2.1-dist \
  /nix/store/f4a8k6kv9ivnv7kzfy4khn7gsnwasz6z-python3.13-libvirt-11.7.0 \
  /nix/store/h0lqw1pq60gv7fkx7hhqvykzm4sla1mg-python3.13-libvirt-11.7.0-dist \
  /nix/store/r07q0y68jxd22k02p0gsmvbdkdfdyl55-python3.13-manuf-1.1.5 \
  /nix/store/l9iy1bdy5qips89vi9aqk7gf2bhvlvgp-python3.13-manuf-1.1.5-dist \
  /nix/store/brdcz796lslvzpyvpjddlajnzc7155pn-python3.13-nixpkgs-updaters-library-3.0.0 \
  /nix/store/8r53p0vikr7j4l7d0k85ivf0g6n3kj1b-python3.13-nixpkgs-updaters-library-3.0.0-dist \
  /nix/store/22jzsahzka5vj5qzaidyjk5kd6bz14w8-python3.13-pyshark-0.6 \
  /nix/store/9fac835q7s3v45fvirwp01qn9xi7cd2j-python3.13-pyshark-0.6-dist \
  /nix/store/ppdjkqrw2fzgikszlipvpqwmvz95vwa0-qemu-xen-10.1.2 \
  /nix/store/vqsqvbqcfsmmxfsp834dalj9qqcm19h3-qemu-xen-10.1.2-debug \
  /nix/store/0sca7zg6cid4nbavjaxvjz6xbhx7wnid-qemu-xen-10.1.2-doc \
  /nix/store/ccdfm2c2i79prwg378x7k2vf61ykl2yw-qemu-xen-10.1.2-ga \
  /nix/store/ym3kfrgk9fcf61kcgqy6my4ggp578648-qrtool-0.13.1 \
  /nix/store/zm61s075aavy7ingdv1fmw9lf22kqg3v-radarr-6.0.4.10291 \
  /nix/store/r2z7gv711zq9k9wx2vi2m3wkgnp9sm4g-radicle-ci-broker-0.22.0 \
  /nix/store/4m74cjg897vkxh9chswf3ws3nhgx36z7-radicle-desktop-0.8.0 \
  /nix/store/yr85fs1qy32da2iq4vairvaw96wmpqc2-radicle-httpd-0.20.0 \
  /nix/store/xdsqgygl1agl4xcqhfzlscww5d17h6x2-radicle-job-0.4.0 \
  /nix/store/l2wkcnnpk6h8pg1gyml7hslclzspfpwi-radicle-native-ci-0.11.1 \
  /nix/store/lzdl7ra29h3hr648jaik4i6qknj1axqs-radicle-node-1.5.0 \
  /nix/store/ba07gciw5dr62bp9xh7r9lbiy9z6g1ki-radicle-tui-0.6.0 \
  /nix/store/cyqa24ywcg6xyyzgfq5rzzarfqb7431s-rapid-photo-downloader-0.9.36 \
  /nix/store/0j8v676ijzzgy6y039nlhc4s74yhrfgq-rapid-photo-downloader-0.9.36-dist \
  /nix/store/yiirq9hy8la8vnyphvakkhrs1ynqwhk0-rapidraw-1.4.5 \
  /nix/store/izydchi4sk67v22jf2qvyp4rlp3vps1s-repgrep-0.16.1 \
  /nix/store/f2q0sx7kbix92q38df5in5ajfrxyhh21-reposurgeon-4.26 \
  /nix/store/11qqcdh8qj1r7d2rgiail03lvj4zqghi-retroarch-with-cores-1.21.0 \
  /nix/store/jibb7phrrzmrqdriq8vh6kk61n0b81rl-retroarch-with-cores-1.21.0 \
  /nix/store/1wqivh1n56i2q5f9bvc4aajqyvm0zvlm-rink-0.8.0 \
  /nix/store/3p22agarky9klv6ywc406m0h81i2fxfi-rnp-0.18.0 \
  /nix/store/dxlix7qfw8bmrx0bk87r1k15sc3pp5k9-rnp-0.18.0-dev \
  /nix/store/50rniaf3s6l5fbv0xdrjsd62xzz1xkjr-rnp-0.18.0-lib \
  /nix/store/kkzn2pk5ibyna9xl711zcnxqhcpmn251-ruby3.3-ruby-libvirt-0.8.4 \
  /nix/store/fqxw2k08mkhzplfz528ii718f3rjp4ml-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/62cxd5v83b3ws4qnaw5advby8cvv09fw-ruby3.5-ruby-libvirt-0.8.4 \
  /nix/store/bd30lqyanpxx4r2hvqx4dr0dr6va8xx3-sng-1.1.1 \
  /nix/store/nx8f1bsxynw3vrp99pdnd9prxq5baqda-sng-1.1.1-man \
  /nix/store/rcjgyhyxz2h4qair0ai1d7lcbr0rliz4-snphost-0.7.0 \
  /nix/store/05w371f6bcam9arbh07j6k8dapihv95r-sonarr-4.0.16.2944 \
  /nix/store/pcfvhrilh608lwc8j5xq63zcgk373jvd-spacefm-1.0.6 \
  /nix/store/lkhrl3vz9jr7yzwjdj0icyy2pz74v0g6-src-1.41 \
  /nix/store/nyrvszfrz35alcn9y5xqyl72a5zz6856-styx-0.7.5 \
  /nix/store/z050nl1bf1dy0gmvcy6l6si7gw3zgbvs-styx-0.7.5-lib \
  /nix/store/bkn87zdq5pyny99fk8zwpr60jcy55vhr-styx-0.7.5-themes \
  /nix/store/jab2b8qkjpvdnqkcdi8j4ii0n9l3kb6p-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/da3kqyy7y887z5lmgvx3mwajl03x0rjy-SwayNotificationCenter-0.12.3 \
  /nix/store/94dc6hm0gm8y43ziy4d537pnp8n3v5hr-swaysettings-0.5.0 \
  /nix/store/sl3px8b50fivhi025a0ss76n1cbviyi3-tapview-1.15 \
  /nix/store/hz6q2kb08i5gpz8yk5vhvpynmkwsw20b-termshark-2.4.0 \
  /nix/store/qikimgq8krn4ymfnak4l34c9q0wb63b0-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/vjljx5pk9i7rh31jm6nlrdkvr8kvah3z-equal-contents-builddotnetmodule-produces-the-same-output-when-called-with-attrs-or-a-recursive-function \
  /nix/store/n02y6xmk107csdipdh3hp8kqcldsphly-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/8kjgwy5zjd4aqp2nmawj0321md5vgl3a-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/yh1adansfiw19l3sq3pvvag5ggg6i26a-equal-contents-builddotnetmodule-sets-assemblycopyrightattribute-with-structured-attributes \
  /nix/store/p9dbrdh1ln407hi8mfs2fp2hd07jir6l-equal-contents-builddotnetmodule-sets-fallback-dotnet_root-in-wrapper \
  /nix/store/0s1gyapf2ywk35qryirk22wf8drgi9za-equal-contents-builddotnetmodule-uses-dotnet_root-from-dotnet-in-path-in-wrapper \
  /nix/store/rqvcg5d0awzbhp08jsh09z4wd56vz36c-equal-contents-builddotnetmodule-uses-dotnet_root-from-environment-in-wrapper \
  /nix/store/f1m6jriw7m1a8i578wc0rj6ppivkk9bd-cached-prefetch-avoids-fetch \
  /nix/store/8k0z7g8bnyibh32k9nkfbqlck06rq5rg-nix-prefetch-git-no-add-path-salted-ggn8rrqs20cb \
  /nix/store/100iw6sikzrs6pq3q0d3pqrfmagj2jnv-equal-contents-replacevars-succeeds \
  /nix/store/fhwwmisqjkzjf5h3h9i68j6r7645s887-equal-contents-replacevars-succeeds \
  /nix/store/mg7cixndgxw47ns4r0x32z4q9z59q7aq-equal-contents-replacevars-succeeds \
  /nix/store/31612jnrbr5pbf991pn2hlq1dx6rnz9l-equal-contents-replacevars-succeeds \
  /nix/store/r1x5n3kswrdlk3xc1is7fg1zjc05yyzl-equal-contents-substitute-single-arg \
  /nix/store/rpy9raphz811sni41k4n2lwinag06kyx-equal-contents-substitute-single-replace \
  /nix/store/3ydhwkkdrydlijs998cyja2m658jiri1-equal-contents-substitute-string \
  /nix/store/h2ajivib4mq6964h9f3mf09jggf2n12c-equal-contents-substitute-var \
  /nix/store/r6wvwvr0711gjmbgsnh4p022k86xgmm7-equal-contents-substitutions-spaces \
  /nix/store/pz40l4d9xzr4c4br051pb9dzsv0jyb9c-equal-contents-empty-file-and-directory-are-not-recognized-as-equal \
  /nix/store/kdp9jlz938v0xndpzlqdw7b5m098d5hc-equal-contents-the-same-directory-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/93fl7mp6jn5wrv85ys2k76djdribndan-equal-contents-the-same-executable-file-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/sjb7zfl48pgyqrxyfcpp5pha7kdssn56-testEqualContents-fileDiff \
  /nix/store/z672y0shmlk0b02nzzcqwykmzz0aq5v5-fileMissing-failure-and-log-check \
  /nix/store/rryczgcw7wfqfq2rgf6l1j5vcjp5d61v-equal-contents-non-existent-paths-are-not-recognized-as-equal \
  /nix/store/qr911m4d2630ywq35y1k4b93x1k6xnpg-equal-contents-different-file-mode-bits-are-not-recognized-as-equal \
  /nix/store/sqk1ib5w1qqz42ambrhkab0rqm03c0km-equal-contents-different-file-mode-bits-are-not-recognized-as-equal-in-directory \
  /nix/store/w6yp8gcma2fv2mg9qlkxlwfh88rd2mnp-equal-contents-symlinkjoin-strip-paths-skip-missing \
  /nix/store/cpc6vp7yv0v5i7y29a39362xfqw7w73g-equal-contents-symlinkjoin-strip-paths-skip-not-directories \
  /nix/store/kcvqxzy1qzha99gwdndmyqdmqng4x4yc-equal-contents-symlinkjoin-strip-paths \
  /nix/store/gwzjx71cn68rzsp93l7vh44ljngbyy4x-equal-contents-symlinkjoin \
  /nix/store/9jmpqs6lcr5qbj8r55ygq54s2q53ddk0-equal-contents-data.json-matches \
  /nix/store/qdnxb5qyam1cmc0vxcn9i26i3af0as6a-equal-contents-data.toml-matches \
  /nix/store/daq21qm92f2l0qa237qnh7b999w1fhs1-equal-contents-data.yaml-matches \
  /nix/store/8z3ss53b5z0yj4fnm17plgxl7n37srp9-themechanger-0.12.1 \
  /nix/store/if25qf170amzsghq2gjf5nhnf15nv2rl-timewarrior-1.9.1 \
  /nix/store/fnjgslgsk9yqj1jqmy7rknp7m107fad8-tlsrpt-reporter-0.5.0 \
  /nix/store/2f2914a7yr4f5qldbr79j0giws8jf981-tlsrpt-reporter-0.5.0-dist \
  /nix/store/va3hrzd3vgszd3vr7whrnivh3l8vdqbx-tlsrpt-reporter-0.5.0-man \
  /nix/store/b2xqsp0ybba0r1r82f3qf6nvw90ndmly-tokyonight-gtk-theme-0-unstable-2025-10-23 \
  /nix/store/lc633swzvkb5ay864zyd8rpinrm6z3pc-totem-43.2 \
  /nix/store/8bszl6iisvzhcrshm1153hzyyk552y78-wireshark-cli-4.6.0 \
  /nix/store/f379aaixxmnmahdzgwj9a2jzng7dpjzn-wireshark-cli-4.6.0-dev \
  /nix/store/x497z3qf76fgjsacvxmnq8nb870jb72i-tuned-2.26.0 \
  /nix/store/2dkpnjccgk8h6yfdj2d23z32lpq9qnai-tuned-2.26.0-doc \
  /nix/store/m437pfqzi73idlrjhnb3q6p96a1iy9hi-tuned-2.26.0-man \
  /nix/store/944xpj1qck7gfgzw3mfds0305vdnjk47-typescript-language-server-5.1.3 \
  /nix/store/64ylk37axwmhn1h2a708rkm8ap8vg4yi-udiskie-2.5.8 \
  /nix/store/f7d5p0f6hc1il9d65r4iy5fv15b1fm8b-udiskie-2.5.8-dist \
  /nix/store/hs6ca77ddpq9aigy6wm1h0xiavaxxsyn-udisks-2.10.2 \
  /nix/store/n4wlvf8rm594jzy0pz7hp1rgjsh3sp62-udisks-2.10.2-dev \
  /nix/store/fyglsg4dy9xk6adggg8f96sxznvj4j9y-udisks-2.10.2-devdoc \
  /nix/store/ry2h08pmcmzmamkd5srx7mj1z86idx4v-udisks-2.10.2-man \
  /nix/store/kcp2va532kybzxfwmv9x5rz7lh0lkpml-update-nix-fetchgit-0.2.11 \
  /nix/store/a24bp6z1l8cq4z8wqqp0nkyd9ymv9qng-update-python-libraries \
  /nix/store/x97n6kfizday12izz0j7nvajmivmn1b6-usbimager-1.0.10 \
  /nix/store/vlk4c1mbhf55cxdw2yjz0mmgnc3cny1k-usermount-0.1 \
  /nix/store/dnaiv6w6jcpkr0z24q9vbc10h0f16vpl-vagrant-2.4.9 \
  /nix/store/w57psk8fvanblmc5dpflclfalrsnhfy3-valent-1.0.0.alpha.49 \
  /nix/store/l3s23a0xjyfy2v8csmnv36hbxn1n5y2h-nexus-2025.05-bin \
  /nix/store/1v0wa6hvqa0a251wr6iv4lnp5ji8a54r-vifm-full-0.14.3 \
  /nix/store/vmm1839frs4z1630mimwb9s5cdv4c6w1-vim-plugins-updater-0.1 \
  /nix/store/7csmfn8q773g93lh6r1j6rdkxfx3kp4a-vimix-gtk-themes-2025-06-20 \
  /nix/store/zsr195b8xvns7r32gdm9scjimhlss2i9-virt-manager-5.1.0 \
  /nix/store/xv8zh9ca1cfndickxlhf979piqlnqxax-virt-top-1.1.2 \
  /nix/store/lszvklyk3ym7ya4vls6fd9n9158pmpss-virt-v2v-2.8.1 \
  /nix/store/328k2m9bij89xvas121jwjg55mw9fhl3-virt-viewer-11.0 \
  /nix/store/nlf2pq1vmi876c8fsi581j8xg2wg5sv5-virtnbdbackup-2.39 \
  /nix/store/7i68nmrclzri1jv9n9mxmx3p6n1dqvpk-virtnbdbackup-2.39-dist \
  /nix/store/8dp4jfd6v1wbcpb8pplkbii5rf2nm02f-vscode-extension-asciidoctor-asciidoctor-vscode-3.4.2 \
  /nix/store/b9472ga0bf6n0hmbdakgl7fsidj6sr4f-warzone2100-4.6.1 \
  /nix/store/hmmd94p2iz2iy6pm9pcchi2lbyg8a6ch-webcat-0.2.0 \
  /nix/store/iws3g28dlvfjchb55ib2d6yajazwr153-weechat-4.7.1 \
  /nix/store/qn23n1lkl6v4miinsyaf6l6iz1v6ki7r-weechat-4.7.1-guile \
  /nix/store/rfs4k84vsrzavz18qqmrkdzgfrra0409-weechat-4.7.1-lua \
  /nix/store/kgxdj03pq9blbkhsmlh2wijrniah5wzs-weechat-4.7.1-man \
  /nix/store/313smrai8khxl72vwaix8vf6cfln3fsw-weechat-4.7.1-perl \
  /nix/store/4ifc3971wsj4gbdw3lnib0af21xq4arn-weechat-4.7.1-php \
  /nix/store/4jwbsnm9dxalrrjqrqdb1jxcx0f4nq51-weechat-4.7.1-python \
  /nix/store/0llk81ij93k0yiz4cnw41v2xi17dqbvy-weechat-4.7.1-ruby \
  /nix/store/ldq9rrahywz3p0cxpdzs6957lpjp6nrx-weechat-4.7.1-tcl \
  /nix/store/087rprm9gfy2qsd2xffhnh7w30f7m6k0-weechat-bin-env-4.7.1 \
  /nix/store/yf125zdajpi14xbf0mmk276rb1divvf9-wifite2-2.7.0 \
  /nix/store/g6hzhfhp4v4q8qpvddw5n8fw56gii89j-wifite2-2.7.0-dist \
  /nix/store/dqrhwwaxz3r91w3cnrw3fim31pi994am-wireshark-qt-4.6.0 \
  /nix/store/dlrdrwj701rsc7vywmnn5dxhv3qcylmy-wireshark-qt-4.6.0-dev \
  /nix/store/brasg6f211y5znl9644b0pllb2wfqn35-wsjtx-2.7.0 \
  /nix/store/rhzp8k68k06m6gxb9axi5y9x44sda1dz-wsjtz-2.7.0-rc7-1.48 \
  /nix/store/408v68085fnqs2gyxh71mfiwzfwlivzp-xen-guest-agent-0.4.0-unstable-2024-05-31 \
  /nix/store/5v5qrkndx9iy98ahkipqn5azinh8l7xl-xen-4.20.2 \
  /nix/store/92x42x53fih0s9gnirkcdvv3kl9c3f1q-xen-4.20.2-boot \
  /nix/store/n09wr92fbryanka7z8i3y08wh59b31md-xen-4.20.2-dev \
  /nix/store/b13k8zh4g9ihjaimzikc2lk9ldc0bsmy-xen-4.20.2-doc \
  /nix/store/scmswy47x0ay1ag6yw6ywnj36fra8l3k-xen-4.20.2-man \
  /nix/store/76bi2lr68q9ykhiq1v3gij9plc16x05l-xosd-xft-1.1.0 \
  /nix/store/y6llkzlsv245i5dnlisi8q33ba566300-yadm-3.5.0 \
  /nix/store/j22vyssfn0rwzh9zp96vljvmnl134zdh-yarn2nix-1.0.0 \
  /nix/store/lzl2x6f11m91jb9ffny5g3xj4g561s8w-yosys-bluespec-2021.09.08 \
  /nix/store/rz3nc0k9pzbpgw7n8npkblppb61ql73s-zzz-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463914-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z2ylhpg3d795s7y8k3rx2gmlcvcvfvml-coreaction-5.0.0 \
  /nix/store/8pzydg8fkf3fgx0v6z56vbvsb90nc205-corearchiver-5.0.0 \
  /nix/store/mpqva3470b6ziz645y2xwwnm5fmzpcqf-corefm-5.0.0 \
  /nix/store/wx67bfzysmvjv4w7aqf82l2196w3m2ry-coregarage-5.0.0 \
  /nix/store/msq68k6nn3qkbfxx637rqlns17q0b76i-corehunt-5.0.0 \
  /nix/store/8ygm90mfvav5ijm2rblvps08gfgvk47c-coreimage-5.0.0 \
  /nix/store/3m90r9qi9bydip147jsmcprs496r4mj6-coreinfo-5.0.0 \
  /nix/store/nddcgdlp36yblzyzavv0a0ivfh5zf53w-corekeyboard-5.0.0 \
  /nix/store/y9ir84zd7f7blad0l6v9c0csyh2vnkiw-corepad-5.0.0 \
  /nix/store/y8cckf4jly9mj4nvbznjw3vgk6354ah9-corepaint-5.0.0 \
  /nix/store/jcbyb1zggzsd3bqbzwsfz43la53v99jg-corepdf-5.0.0 \
  /nix/store/i6sc0f2yhpwcxsb1hmn7b1gcw2vmsrbg-corepins-5.0.0 \
  /nix/store/0r3gcdgcla6pv4mnyf5lkrry7qjaqssb-corerenamer-5.0.0 \
  /nix/store/nk2z79c7q7ki2p9ab66yxdjd6x5fn31s-coreshot-5.0.0 \
  /nix/store/j1551b3dp1nryg73gsxxic7q91qf04q6-corestats-5.0.0 \
  /nix/store/cmzi35kzalm7p6rksyxwpx59hlakjvd4-coreterminal-5.0.0 \
  /nix/store/bpzi5c6p54divf7jzyn8cc6z3q6avj7d-coretime-5.0.1 \
  /nix/store/98bscv97bklcjzrkqg68jfldy8nl617c-coretoppings-5.0.0 \
  /nix/store/2mkbm1s1a76b1awfhd370kmiavg60q0r-coreuniverse-5.0.0 \
  /nix/store/bas2nk534i1k8jfakps8xpzjgg2mas7d-libcsys-5.0.0 \
  /nix/store/cydd9zxnpjc6izwxzbsg676ki1li4sja-adapta-gtk-theme-3.95.0.11 \
  /nix/store/mqzv3jrdqisxn52d8zd8fv5gqxnjk4mf-almanah-0.12.4 \
  /nix/store/h66l3zijq3khpckwvhl7n9qfl2gqgjzw-ascii-3.30 \
  /nix/store/0w2swlzxm4mhnpj03rqmxrih711q1g2g-asciidoctor-2.0.26 \
  /nix/store/mma2ai1i2b78f8n3rnl7l7j7ngymwshv-astal-mpris-0-unstable-2025-11-07 \
  /nix/store/xq6pncwwhapxjz7ibzzd3ll6nmld4dy6-awesome-4.3 \
  /nix/store/rb2mikjb6f1kplyknyk93lf9wnpp6fhc-awesome-4.3-doc \
  /nix/store/0nnyq4biimggp9iq0xg394jw9il2k63j-ayatana-indicator-datetime-25.4.0 \
  /nix/store/p1qhyyanprqdkf213yh2m1cnaczpvysk-bluespec-2024.07 \
  /nix/store/3labzsa49nk8qwgh2nbakgsx8g9myxv3-bluespec-2024.07-doc \
  /nix/store/56ripw3r0kzilwg8vxci1d5my9jnnd37-bpftrace-0.24.1 \
  /nix/store/7bjpjb9bzlq34p7iw7i4adafzi7brjzn-bpftrace-0.24.1-man \
  /nix/store/a6kji3awnhybiwf5z1xypg2w6a4b5mjb-btrbk-0.32.6 \
  /nix/store/14xz44xcr0pfrps80cb2qlwirnr39biy-bubblemail-1.9 \
  /nix/store/a9idykby9i7sfl5c8df1lp5c8lwq3kwd-bubblemail-1.9-dist \
  /nix/store/0k6cg8nl67n7jkjjyam5wpx4cc9vbcqg-budgie-control-center-1.4.1 \
  /nix/store/mvfy4zym8mlvzdj2nzdgg1y24x7i02q2-budgie-control-center-1.4.1-debug \
  /nix/store/ndh23yxzb46jpdd9y0aqa9spnaimbqc7-bundix-2.5.2 \
  /nix/store/1n2mp3nfgh7gcsbrwawncgy0vgrq09gz-cabal2nix-2.20.1 \
  /nix/store/qrmfns7cfr6j5hcq6nw1l7qqm50zzx56-cantata-3.3.1 \
  /nix/store/91gbqwbag6lr4v38r4q3nvil4a5j0zvb-ccache-4.12.1 \
  /nix/store/2yarg5188xp1m0qvdwghh40xfxr1g5a5-ccache-4.12.1-man \
  /nix/store/ljraxwdg6lfmzpif4rj9nphka8rwprji-stdenv-linux \
  /nix/store/186r8sp5gc6gbxsynh9fy9prjsqyl07f-ccache-links-wrapper-4.12.1 \
  /nix/store/7xazpvgdb7znhiqjhz7v4nnfw45rx6ql-cheese-44.1 \
  /nix/store/0qy69vr3151xs4syy82lvaqjqjxmxa13-cheese-44.1-devdoc \
  /nix/store/mnrhck0wg5vri0mzn5jw6g06n35i8d02-cheese-44.1-man \
  /nix/store/cn7asch5gixd63jimlfazcikh1aiqplz-chirpstack-concentratord-4.5.3 \
  /nix/store/83dzwilpl35jj6dgbqvnkg2mlqgmyjvs-cinnamon-6.4.13 \
  /nix/store/gsnj8zbrd675kjyy5yvabl9lx5lar525-cinnamon-gsettings-overrides \
  /nix/store/b22dlybiqba8w78yzl8gs8nhl3bjmjxf-cinnamon-screensaver-6.4.1 \
  /nix/store/5ljandxgx76fjykgx9ngi20jsc8x452p-clementine-1.4.1-58-gbae968a2f \
  /nix/store/6f683b9w13ppf2hbq778yrm94m2hwqsx-compactor-1.2.3 \
  /nix/store/6zyzs6qmn9cgklqq0wm32762xx84xxa9-corto-2025.07 \
  /nix/store/af6gidai3qcnwbfqgi8ls02v3lq88dk8-crate2nix-0.14.1 \
  /nix/store/01m6gs5dvkrz4rc2zs4l2p45znxwkipm-crush-0.18.3 \
  /nix/store/k8cfj4bhi0vkbdnkp0pk20vi8wi6p0d8-crystal2nix-0.3.1 \
  /nix/store/hxzjrxbdnn6plnj7mmfxpb5c17865n1g-darkradiant-3.9.0 \
  /nix/store/06gfzvifqhc9d4b3mqj3745k3m6knaxq-dbmonster-0-unstable-2022-09-17 \
  /nix/store/drpkrwkvh78gj602ra3g302n8yhms62d-diffoscope-309 \
  /nix/store/x1ls5nl1wacdwjcf57n82q19sb0x023y-diffoscope-309-dist \
  /nix/store/26w2c68al27rhi1ildvc5mxw4qf4z64x-diffoscope-309-man \
  /nix/store/vjyghdfxhvrf6l99ym91brmqan6am420-doas-sudo-shim-0.1.2 \
  /nix/store/5xh7afc0n837f5k9lxxdizil384075ii-drbd-9.33.0 \
  /nix/store/cfm4kahaikhv6iqg3vbp78f0lzkbdgrg-dub-to-nix \
  /nix/store/m4i37h42r540bfzzl1qcc218an1bk3rx-easyrpg-player-0.8.1.1 \
  /nix/store/4nzj26qqfap1f253jml4y6jy318isnl9-emilua-0.11.7 \
  /nix/store/bxj7ki4hvnsv1x3kc0jhrg670vf34jwf-emilua_beast-1.1.2 \
  /nix/store/b22814qw1l150pf1zgzdbn9mdzk89sq1-emilua-bech32-1.1.1 \
  /nix/store/n0n1makp1k77l7nra6vp41pw4233w1s1-emilua-botan-1.2.1 \
  /nix/store/3x9bkphdqgnxxibizrcjxrj9kq180xgl-emilua-qt5-1.0.2 \
  /nix/store/4jff63qvjvhj7jfsgwkc6ffzisvdyqnb-emilua-qt6-1.2.2 \
  /nix/store/mzj1k2s059dbkppjirqvky9qjkcdmjxm-emilua-secp256k1-0.5.1 \
  /nix/store/lib8k4rxxbp0dbqbxkvxpznllrhz2aah-emilua-this-thread-1.0.3 \
  /nix/store/2in9c8jgafdjxhc76v03gnqczss1n9k8-endeavour-43.0 \
  /nix/store/jmr6f2rkfnsssgv047ld0gwzj2xvrhwz-enlightenment-0.27.1 \
  /nix/store/s7c4ryisc5ffp7ana8nmwh2rc8yssfzf-envision-2.0.1 \
  /nix/store/fvy6fhasvjsl15d44rndqs82l0ng6rac-eos-installer-5.1.0 \
  /nix/store/dcrii60x9adwvh87p3267xnjkp1smxwn-esh-0.1.1 \
  /nix/store/caylk7w20i4y87dvqfpq61il2kjpavww-evolution-3.58.1 \
  /nix/store/q81478cg683xb30994h0v4fjylsx1x2g-evolution-data-server-3.58.1 \
  /nix/store/51qh1m44i1ck8ayldrk2hgd50fjawwqp-evolution-data-server-3.58.1 \
  /nix/store/64s7nfyx4xbgc6m8h56096sw6ns15z32-evolution-data-server-3.58.1-dev \
  /nix/store/93raq4b2lvgvvrqcyh0kbdx2ysvr5w3m-evolution-data-server-3.58.1-dev \
  /nix/store/2y4nps4ck1bxyay95d6agslaar19p3jr-evolution-ews-3.58.1 \
  /nix/store/nhdqr9gfqscic9nvcv5ji3hgn9wbi9nw-evolution-3.58.1-man \
  /nix/store/5k07fy3yzw0qq224p44lv9sh64542xws-evolution-with-plugins \
  /nix/store/gx97hvcahjrf2ngki5bfa1yr4awl36q5-exaile-4.2.0 \
  /nix/store/s7v88if7p5l9f38w1dri2nbis66mx408-folks-0.15.9 \
  /nix/store/f6cgf16krjhh3v7lykq329vq9shnw59f-folks-0.15.9-dev \
  /nix/store/qkl4zd7v14lhjm0br84b7bc8sqyiyrri-folks-0.15.9-devdoc \
  /nix/store/9c1qhkjmfmgwkz1237kdlplkffsd0ihs-fvwm3-1.1.0 \
  /nix/store/jwm0avscc89imgyfsmkqkq3p4s7kmk20-galaxis-1.11 \
  /nix/store/p7z53dv7jcl5qgajrhv4v19vq3sgh7r4-galaxis-1.11-man \
  /nix/store/71pk06n7pgfjybk255nf98706q4fmsks-gcalcli-4.5.1 \
  /nix/store/92sb5ywz9gq7kp2k66qbx6v2gav1j40n-gcalcli-4.5.1-dist \
  /nix/store/ckd7sy1jac2b05c61s4i75nsr3b67v7y-geary-46.0 \
  /nix/store/cb9c31fq841rnqbdj7a4n9w08agww2yz-git-lfs-3.7.1 \
  /nix/store/i93s0zh62cggbd07wddc2cyvna1bqs0z-git-unroll-0-unstable-2025-08-14 \
  /nix/store/2ld6vngw2mw0ay5z7raz2zfndg7zmk8j-gitg-44 \
  /nix/store/plwvqba27scknk8n1yas9ax9xdgv922n-github-backup-0.51.3 \
  /nix/store/95ns7rd4jqx1pbs93vilj5lhiprl7mq9-github-backup-0.51.3-dist \
  /nix/store/afzmzzqya88c3clrrr8zjjw5c6ns5g6p-gnome-applets-3.58.0 \
  /nix/store/rfjb6knz1gksim4x0hwcj34i1b8z4kdy-gnome-browser-connector-42.1 \
  /nix/store/4zl1gvgpd3dkr04wxxppbr2zdpb3xrxi-gnome-calendar-49.0.1 \
  /nix/store/4fibzdrcz2bqq87j4p36yn95mzafaazb-gnome-contacts-49.0 \
  /nix/store/8r72dkhpws14g84l0n6h4a9w9h2qh236-gnome-control-center-49.1 \
  /nix/store/0rvj9fx04d57n5ss6anib44r3ldgmjlr-gnome-control-center-49.1-debug \
  /nix/store/zfsvzj7saqg0l4k7xqib4p5b189n5lka-gnome-disk-utility-46.1 \
  /nix/store/nnkfh4k33x538xw4ahrm7hdq2zm8ybpi-gnome-flashback-3.58.0 \
  /nix/store/w1522681v5x8n2n64kqkvm2h9m97dlzn-gnome-multi-writer-3.35.90 \
  /nix/store/29ay1lyrb5b54k68mrpqd4812awci4v4-gnome-music-49.1 \
  /nix/store/h0m2hzlwy2cbhjzhaa5w8qisj0m08rxk-gnome-notes-40.2 \
  /nix/store/8r218bqx23sbyaqx25hhiv6drvbvv2nh-gnome-online-accounts-3.56.1 \
  /nix/store/ngjwjizpm6zw7kngj9acrwvhzljn9dcc-gnome-online-accounts-gtk-3.50.8 \
  /nix/store/cv0ixayclsfwignsrhky488f1fswplm4-gnome-online-accounts-3.56.1-debug \
  /nix/store/55smzjjdrhqly4l40fi4n9m4qfa8fdlj-gnome-online-accounts-3.56.1-dev \
  /nix/store/wjwxiis6i22aqa89xflrmv5xiazg5ril-gnome-online-accounts-3.56.1-devdoc \
  /nix/store/lrw8f9c24vyf6ph4a5zkvq72wgwp7fw6-gnome-online-accounts-3.56.1-man \
  /nix/store/mndp06pa6mq6flr21s4lw7g6rhinza60-gnome-panel-3.58.1 \
  /nix/store/k7h7hww5lk8cz1vfz87fipmjk0jc855n-gnome-panel-with-modules-3.58.1 \
  /nix/store/svjcn8cz0x0jndpcs786scwnf33vn73a-gnome-panel-3.58.1-dev \
  /nix/store/n3bin94r1k4333vdnhif72ag9kpmlxdk-gnome-panel-3.58.1-man \
  /nix/store/q544rf6lvyya9dyxpraf9d55zwwqi22k-gnome-photos-44.0 \
  /nix/store/pi4p22shmv2bjgzc10mgzcl8bb0cfzli-gnome-photos-44.0-installedTests \
  /nix/store/j5mz5303zw0mk5xziha2ar2nhj363azz-gnome-session-49.1 \
  /nix/store/yyg4aycnhhns3j39dg209qqj1h2ffdmr-gnome-session-49.1-debug \
  /nix/store/12bpd727vjlpghlrx5bgq0cnbg4raxjj-gnome-session-49.1-sessions \
  /nix/store/cirzz00wna4mrnz0csn4fnxka6i9z9si-gnome-shell-49.1 \
  /nix/store/xs6290apnh0nv1hql1llpxdf2dqf5cmx-gnome-shell-49.1-debug \
  /nix/store/vg1666m0rb1ll4lm7207a4f96i7l3cw8-gnome-shell-49.1-devdoc \
  /nix/store/9j8w1w9fx0pyqfld3zx97da2rj04k59i-gnome-tweaks-49.0 \
  /nix/store/9jb8c226qzj5jrr5b0i3xpi462kqfydj-gvfs-1.58.0 \
  /nix/store/alrhg5jzah7f8k8ab489bxgv0py9k3cv-gvfs-1.58.0-debug \
  /nix/store/1cyikmrvqlnbmq1s70m2vq41wsk432yn-gnome-gsettings-overrides \
  /nix/store/dvadrls1jc2b0flwr16nkl7f6jz24j5c-gnome-shell-extension-EasyScreenCast-1.12.0 \
  /nix/store/3w3h7fmg83r114gadbwk7dykgw08y45k-gnome-shell-extension-gsconnect-71 \
  /nix/store/sm7vrxf0m6qhwlfkrhfp8n86zks5qa1a-gnome-shell-extension-gsconnect-71-installedTests \
  /nix/store/nf9lcaprym2rppzgd0kcrxkyjy56d6kb-greed-4.3 \
  /nix/store/jm2gajs6njsfhfddi1fp4ywg4z4v63nc-grilo-plugins-0.3.18 \
  /nix/store/zvzbnxdqcgjgj3abc80bjv1lypz5k7kp-grml-zsh-config-0.19.25 \
  /nix/store/ddwgv046cslxb6qnxlv7j2m0r6nkl4gr-gvfs-1.58.0 \
  /nix/store/sj6k2vvka80kzg74czrynzbk6sfzj5n2-gvfs-1.58.0-debug \
  /nix/store/ijkf1xscv8p38qwn6k9zqvb9dn7h7q9i-hardinfo2-2.2.13 \
  /nix/store/mly0m2ha102vc2rgjilmbvla81swn3zw-cli-nix-0.2.0.2 \
  /nix/store/fam718gdg9bl56q28fxnzas0081izv9w-cli-nix-0.2.0.2-doc \
  /nix/store/m4rmryciczh8ns2wpvyrdd5h9ik361h0-nix-thunk-0.7.2.2 \
  /nix/store/ibm59p4611ylr2k9mbmyag5maxmbvwnj-nix-thunk-0.7.2.2-doc \
  /nix/store/kd04dyxkfjhnj1wfbsxj4h3smb7fprk3-nvfetcher-0.7.0.0 \
  /nix/store/wz4s6569icb3l0jik55hcwn2zw2y43wp-nvfetcher-0.7.0.0-doc \
  /nix/store/svzvhbzcyxcb58s3lzbd81xpxfqybqdf-update-nix-fetchgit-0.2.11 \
  /nix/store/rp36kvrcy18dz243lm8w11l6hqkjd3p8-update-nix-fetchgit-0.2.11-doc \
  /nix/store/cimv4753kykiw8acv5iwq1yx9hz4bcjw-hfinger-0.2.2 \
  /nix/store/9llx1h5j74hw43qjkjifr1hiz93h3wgh-hfinger-0.2.2-dist \
  /nix/store/8lp7i72il9f24r4m1yqpnj6bz75aky1m-hyprpanel-0-unstable-2025-11-07 \
  /nix/store/6d05ic5a076lcn3pr704j8b3a9kj4lgc-jtdx-unstable-2022-03-01 \
  /nix/store/49v796fdm6vbm4qjvd4534ryg7lf27jq-kcl-0.11.4 \
  /nix/store/lmacmpbcq61cyywm6pwg7478hp630i01-keepassxc-2.7.10 \
  /nix/store/pcz6qyy9l6v6bwg492snmpabcd59j3kr-krunvm-0.2.4 \
  /nix/store/bj2ispc1n1bxd2rrbd0bh6v50czz10nn-libblockdev-3.4.0 \
  /nix/store/amn0w3b4pq438dginviz10yzgh9j9yrb-libblockdev-3.4.0-dev \
  /nix/store/4swxpiz6kjlk89iw04mry7aqr4s5cpsv-libblockdev-3.4.0-devdoc \
  /nix/store/8i6bwj2g5wss8vs667wjr4x6wf6jhrnm-libblockdev-3.4.0-python \
  /nix/store/gm9a9q0g2na7qs6kknnx7b5afmpl1j0h-libmsgraph-0.3.3 \
  /nix/store/2xbjxhcagfk68pnhhwiqmqwgxcbyaic0-libmsgraph-0.3.3-dev \
  /nix/store/f7cq94imbvpdaws47yw6n7pj3fszmfqk-libmsgraph-0.3.3-devdoc \
  /nix/store/sss3q8hh413ln588lprvp3n753mid8g8-libndctl-83 \
  /nix/store/9mv0jhz27hbr810hwxf4pnnvjff4dvcr-libndctl-83-dev \
  /nix/store/xd0p6hxx9hbxjq6vvqhpbfipn6jj922q-libndctl-83-man \
  /nix/store/4gy42a1nd30w7m4j87gmw7073d2hry1l-libretro-easyrpg-0.8.1.1 \
  /nix/store/cfwpd36bsn9a60qf7ny28ascni813qal-listenbrainz-mpd-2.3.9 \
  /nix/store/h7naqf2f6spzszsfs6xd6k4lzwdg19ha-nix-update-1.13.1 \
  /nix/store/plqmfpaz1vwb65siqrmqnzx0hmf3bzc9-nix-update-1.13.1-dist \
  /nix/store/wr73kzqv71fsbycraja8vm6lkrv47gdd-localtunnel-2.0.2 \
  /nix/store/iwk90h06aqpqsq6h5rqd6jk5idb6fcm0-lomiri-music-app-3.3.0 \
  /nix/store/s1pji0kqyn1iaqw0327r81zx0zqhmdxk-mediascanner2-0.118 \
  /nix/store/y8sjzihkm9x91rfhdvqah5clf53fv34w-mediascanner2-0.118-dev \
  /nix/store/sil7hvv92mxdrkhcz1m3yxbp2yicfp3w-lon-0.8.0 \
  /nix/store/passrp4cdf5zmy5ysxz67m6l3cfncgma-luarocks-packages-updater-0.0.1 \
  /nix/store/12pj7brfxmhf501rf6zg64pfrxrnhgx6-luarocks-packages-updater-0.0.1-dist \
  /nix/store/1dmap56ziji4malyw8ffvcq7w502p5vj-marble-shell-theme-48.3.2 \
  /nix/store/h1s8cvb8l608llzxkdn7q1wjx9pqc735-mate-control-center-1.28.1 \
  /nix/store/4d9vcr0lswzw22lgw063p9x3m7f11kjw-mate-panel-with-applets-1.28.7 \
  /nix/store/blrpf89lrbfifax95bmgraf4l1g31d6j-mate-panel-with-applets-1.28.7-man \
  /nix/store/85brg13c6nnzxcj05h2ghlpxdqgvi8l2-mate-settings-daemon-wrapped-1.28.0 \
  /nix/store/32lp7dma59bvbmyspa0ydrm1pz7sy10k-mate-settings-daemon-wrapped-1.28.0-man \
  /nix/store/lld61ggmanc0wkisqm6apfiwwbaym81y-mate-utils-1.28.0 \
  /nix/store/if3rv1qh1v2jz9f15sql38zhmh8cazrk-mate-utils-1.28.0-man \
  /nix/store/nvxvnmw8vzszq2qg4js3djsskh0a34ji-matrix-gtk-theme-0-unstable-2025-10-15 \
  /nix/store/477fzfprdwc5q1z26093d17rsai4wdid-mdcat-2.7.1 \
  /nix/store/immqpmvw9xr5gi307fidzycwp0qqj6d5-mdwatch-0.1.15 \
  /nix/store/kii2056c6rr8wm6wdlxr4zxfrxjpd7xc-mediawriter-5.2.9 \
  /nix/store/yj1fp95jhg5ivm5qi20bfanmmhjh4fa9-meshlab-2025.07 \
  /nix/store/rzq8j9r8v90fdxrv3ndrqvhqfrkmiadc-mojave-gtk-theme-2024-11-15 \
  /nix/store/azfrcmjr26x3v39y4d4sc82sfk7jxfc4-nemo-6.4.5 \
  /nix/store/8gw3dak1r1099g3afw5xcfn7lik6nl5b-nemo-fileroller-6.4.0 \
  /nix/store/hdklqnsj9l7g3q2c593bssdsia7d8via-nemo-preview-6.4.0 \
  /nix/store/ix30g474sg9j96n2k85ldm90ck7c6wr8-nemo-python-6.4.0 \
  /nix/store/k1imrqdy34wrw2y5g8ygrl0swikld8n9-nemo-seahorse-6.4.0 \
  /nix/store/1s0y2qcy7kg39wzrr0vqzridanlvy0rh-nemo-with-extensions-6.4.5 \
  /nix/store/a2g6xbyvzg91q3yqfprs768hw3238d0q-nemo-6.4.5-dev \
  /nix/store/bx99l7z5qd68xn8l46vza4warmf9lr6z-nemo-6.4.5-man \
  /nix/store/zh324kdvzi5c1xrhphkkjbjgv0wj5iv2-newsboat-2.41 \
  /nix/store/ljzvjs0hfqbq0im0sgc2ysh4vkqcjpy1-nim_lk-20250309 \
  /nix/store/qx0cc04h1w133kvzjcxczlrs1jqcfn3q-nix-prefetch-git \
  /nix/store/v6gdv3sprp9bgxns2x6sqb5g7zwrhsip-nix-prefetch-scripts \
  /nix/store/rv827zbz98c08z4my2sr71dh9ya3qdcn-nix-update-1.13.1 \
  /nix/store/dy0w15d314l1piw1g246yw7jzvaqhnk1-nix-update-source-0.7.0 \
  /nix/store/8crra64al119fjimmi67mlpf9z6ns669-nix-update-source-0.7.0-dist \
  /nix/store/kcmba00nb3c6n7ri9rdpx25008d5wnb2-nix-update-1.13.1-dist \
  /nix/store/ll0dz18mdaar7v78029qwp4sc2z31ygj-npins-0.3.1 \
  /nix/store/dmayd5lxaz8rp43fi5x79qrdvngh8n6a-ns-usbloader-7.2 \
  /nix/store/h3g4qd4zam9yfi6i4mpa1illz48vifr6-nvfetcher-0.7.0.0 \
  /nix/store/p683wz1cfaci7c94msrjghkzh8cycr3b-ocf-resource-agents \
  /nix/store/ayh9myvsbf956zry7a6g4py1c5ifr14y-ollama-0.12.11 \
  /nix/store/byxg04z7cs1d8laqkw66c0v29fc5ywki-open-adventure-1.20 \
  /nix/store/li0y87cz1krkz4jk0wyd6qfr2wrnz956-openwebrx-1.2.2 \
  /nix/store/acgys5kp1z16424xpqysd3hfn0anfqgc-openwebrx-1.2.2-dist \
  /nix/store/p3irwpms17mpc13qxpfc3f16q1kyscrp-ostinato-1.3.0 \
  /nix/store/wwza9lsivp6glza0a5751hwqzxfnzc7g-outline-1.1.0 \
  /nix/store/mzrg16wayzhhyjlwncay1nrjwgp1mjjf-pacemaker-3.0.1 \
  /nix/store/d1dk3g93ns7x61zjidqipi9pwzwc4j01-elementary-calendar-8.0.1 \
  /nix/store/9j964szgzwhff6r5x64z34pr22k8nmaf-elementary-greeter-8.1.0 \
  /nix/store/za9ylm886hpnqq75fdq13p86k413dmqh-elementary-mail-8.0.1 \
  /nix/store/vxhwk28i9rivjrrmdp9dk6a4a5f74xik-elementary-monitor-8.0.0 \
  /nix/store/0pknr40vwkrbacwcr9md4awzxv31fix4-elementary-session-settings-8.1.0 \
  /nix/store/al1ilws84f4xr16si92z19nxm0lwgr52-elementary-tasks-6.3.3 \
  /nix/store/c6l3wjfr4ipx9zd20x2la075p5gzpng7-switchboard-plug-about-8.2.2 \
  /nix/store/mx0b72dhldiqs4mwdxqyyscryzngjsiz-switchboard-plug-onlineaccounts-8.0.2 \
  /nix/store/x8cxwhaiqfhcps6ckk339q7zd862b8dv-switchboard-with-plugs-8.0.3 \
  /nix/store/pva297zv1qjzskfayz25c6pwhhxplwsd-wingpanel-applications-menu-8.0.1 \
  /nix/store/1bgg6igb6l8680ivgyxrlx8q0y1wmskx-wingpanel-indicator-datetime-2.4.2 \
  /nix/store/mmnwl6lmg9lk9svjzff510s1zjwl0flm-wingpanel-with-indicators-8.0.3 \
  /nix/store/s5y8xbksmg30y58w6413crs4h9l8l8wr-phosh-0.50.0 \
  /nix/store/p3wvx6za5idbywx5y91srim5mrmmrfn0-phosh-mobile-settings-0.50.0 \
  /nix/store/zkq9yadf0mzcrrxfj4flj6261s0vw2n2-picom-12.5 \
  /nix/store/rw33p9v54c73jxb9740ypr8ik26d5ylc-picom-pijulius-8.2-unstable-2025-11-01 \
  /nix/store/6qf3hx0rpw70c1jr186gw149h88xswhr-pistol-0.5.3 \
  /nix/store/gr0n9lc2b2grxsq54z6rx9h29a4yg0sv-planify-4.16.0 \
  /nix/store/27mzk1vpsfdjgjdql8xqjgy8gd80zc85-prefetch-yarn-deps \
  /nix/store/2cr1ms0k1m2ipgv1cb66zfa5yqly2yjm-prowlarr-2.1.5.5216 \
  /nix/store/n4hpz7sfxmfyk6pqynkhcy6wgqb91b74-python3.12-dissect-cobaltstrike-1.2.1 \
  /nix/store/q4y6arbwnzarwickrqf6r8ml7pcgvaxb-python3.12-dissect-cobaltstrike-1.2.1-dist \
  /nix/store/gjbnrg0sh39zh1d9yamnwhdxpskq3qhy-python3.12-manuf-1.1.5 \
  /nix/store/kglclih5lfmdb9594ammm5ali4a3h8dy-python3.12-manuf-1.1.5-dist \
  /nix/store/ybs70r4vcbgr0n75sfm2pxb9d70y3563-pymeshlab-2025.7 \
  /nix/store/gp8czcjmvdbf1v7x3rfadq7rqr46bmd9-python3.12-pyshark-0.6 \
  /nix/store/6q4difhlcgi463y2sb6p92c86z0i4pg3-python3.12-pyshark-0.6-dist \
  /nix/store/mfgf4hpg9nw7559z9wmi5xiac555nb8b-python3.13-dissect-cobaltstrike-1.2.1 \
  /nix/store/15x0db7lsz5izyrggircnxbzrq48mvky-python3.13-dissect-cobaltstrike-1.2.1-dist \
  /nix/store/bpc78170q1mx3j5ar984kjma0z3x8w43-python3.13-manuf-1.1.5 \
  /nix/store/ry0h7dkhpbkkyblcschq6lkh4is5sbrh-python3.13-manuf-1.1.5-dist \
  /nix/store/gcqvs0jq4k8slja6w4v3ngghkxyi5jbs-python3.13-nixpkgs-updaters-library-3.0.0 \
  /nix/store/zp31ms43a97x05n0xqfpvh6zsbs95zyh-python3.13-nixpkgs-updaters-library-3.0.0-dist \
  /nix/store/ccn5gf8jj1wf98i3av9bw5z5dg2al87m-python3.13-pyshark-0.6 \
  /nix/store/izzsg5phzn6q21443yhd7hdra3f5jis5-python3.13-pyshark-0.6-dist \
  /nix/store/93y50fqh5b8kp3g9nbv9nhdv75g3n5kk-qrtool-0.13.1 \
  /nix/store/z3z0ivccv3a2hia30bvrfb1mwyvifbkq-radarr-6.0.4.10291 \
  /nix/store/d6150nqdpxpxifrzyqzqrrzyiq88ryvh-radicle-ci-broker-0.22.0 \
  /nix/store/rihg5dc88q14v8b7rwxyg5phx5viqvrm-radicle-desktop-0.8.0 \
  /nix/store/5va4ji159fr3k3jl4jkmvwrpfdnxl0kk-radicle-httpd-0.20.0 \
  /nix/store/rddf3d5l0526fhy51y28wf5dnkgy7jsy-radicle-job-0.4.0 \
  /nix/store/pn2kmvi59ab6qfxqgzxjlk69qphzqzpi-radicle-native-ci-0.11.1 \
  /nix/store/jqsz1l0akrsx1m205qg0744pc8z26yjm-radicle-node-1.5.0 \
  /nix/store/153wixzamjb4swsms8206ms6ygbagqra-radicle-tui-0.6.0 \
  /nix/store/a4fs1dxi3lk4ll5bl70k9549sifw8jga-rapid-photo-downloader-0.9.36 \
  /nix/store/n696xamvvkq6jncn15lab69zfzwrazg5-rapid-photo-downloader-0.9.36-dist \
  /nix/store/3cfbsavpj9ak02m9mxgdynlp5i68r8wi-rapidraw-1.4.5 \
  /nix/store/apddkrbh4vqb0hav3ahib8kr6vviv86p-repgrep-0.16.1 \
  /nix/store/ss8lmg4cvciy67d7d0gs8z4azr4bqw0b-reposurgeon-4.26 \
  /nix/store/znb22fiasrgrv4lmzci2n38glyjnkb6q-retroarch-with-cores-1.21.0 \
  /nix/store/dxlrpkqb3a0kgq01as78gjfki8fqvx8j-retroarch-with-cores-1.21.0 \
  /nix/store/2fnvgwnlyp75whlnbichbl3k7045rls6-rink-0.8.0 \
  /nix/store/3wpgba7ampykfdyr0qny7yx0jw7zlc30-rnp-0.18.0 \
  /nix/store/jk5lbwnww4fpmpzhsgg343dq33ylwdhv-rnp-0.18.0-dev \
  /nix/store/4ny3cajns6ldpfrdmghawqsnk4lmxgx5-rnp-0.18.0-lib \
  /nix/store/brcys8kyfd2b53174jabzp43zhgaxfl4-sng-1.1.1 \
  /nix/store/0s7bpc8ifc14j0l9z43ymlv8rrdpi15x-sng-1.1.1-man \
  /nix/store/0ixbvv8s6q95jp8qadiz3lx15ryf6acm-sonarr-4.0.16.2944 \
  /nix/store/ffqaabrkh6w72iibmdvbwxrpx892w1hn-spacefm-1.0.6 \
  /nix/store/i91dv36abh13i2lxqswzcdhq9iic83w2-src-1.41 \
  /nix/store/q0q4l9b7d9qrgrv4dmspzgn18jmpyxbk-styx-0.7.5 \
  /nix/store/q6mkih2sagy6z783c3c54l0bmfp9qzf0-styx-0.7.5-lib \
  /nix/store/qq4wvzlri5sclrgfh2skjjdddwxaqx88-styx-0.7.5-themes \
  /nix/store/j0kc3cyizrckih3p0f7wpki7l0l58zal-sus-compiler-0.3.0-unstable-2025-08-28 \
  /nix/store/750aygbcwky36ffxjjvg7nvc31v4cmx0-SwayNotificationCenter-0.12.3 \
  /nix/store/hkpakfyg2wgsrpfqzyzzn48rza4rpnkh-swaysettings-0.5.0 \
  /nix/store/dnjgm4yxg44k1db387sf1f0gli71w4h9-tapview-1.15 \
  /nix/store/a6b2362dpdscj6p2xc7gbdkclydx7zas-termshark-2.4.0 \
  /nix/store/dz7y1l4a2i0pa3fwijakg4nkrhyra16s-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/vbp50z3h6668wmzzcfgfibbwpaswlk36-equal-contents-builddotnetmodule-produces-the-same-output-when-called-with-attrs-or-a-recursive-function \
  /nix/store/b09623h4ybqp5y6dc5dvm7yd6jk66dky-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/m6i6k9wwz3vsbzg5r19gxsdhbnld9fcd-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/g90rz0k5f92pkhvavlnvxvjnb53ncmgx-equal-contents-builddotnetmodule-sets-assemblycopyrightattribute-with-structured-attributes \
  /nix/store/pqgss6dqy2xc7yh9kmj29ywl70dvqs6m-equal-contents-builddotnetmodule-sets-fallback-dotnet_root-in-wrapper \
  /nix/store/i8x76q5vi09s0afbv3k6p1v9592c7alb-equal-contents-builddotnetmodule-uses-dotnet_root-from-dotnet-in-path-in-wrapper \
  /nix/store/3zlbns09b3jpbivcbfcl0mnim34hn7hd-equal-contents-builddotnetmodule-uses-dotnet_root-from-environment-in-wrapper \
  /nix/store/12pym11i79v25ll2b5aix9d4ms5h6f8f-cached-prefetch-avoids-fetch \
  /nix/store/xyaqd25cmi7q3n5hpwrgiq287zm05i79-nix-prefetch-git-no-add-path-salted-xsbrb3p4br99 \
  /nix/store/cb1v0s1jys8y0f9x6cp231gf1xcz5vqp-equal-contents-replacevars-succeeds \
  /nix/store/b1yka6m7khql8kkwbdy6q3jf2d5y37yx-equal-contents-replacevars-succeeds \
  /nix/store/1k8j7y61nqg2ad7dj5xyail0g7n8bfav-equal-contents-replacevars-succeeds \
  /nix/store/982cpav1fbybqf2x7z8brmj4i3m2rh5m-equal-contents-replacevars-succeeds \
  /nix/store/hp5c0v4afwqar14m4cabj9p5i21pl7yj-equal-contents-substitute-single-arg \
  /nix/store/vk7s59ncmsj0l5jv9877q2wl7ld7y0wl-equal-contents-substitute-single-replace \
  /nix/store/cdy3a7a00an766mji0mzdirddnjx4x9h-equal-contents-substitute-string \
  /nix/store/zl0kaw8p1gmprmkmj1sx9imwfpfrilp4-equal-contents-substitute-var \
  /nix/store/c7c2lmpza07q9915fi6l6gf8ij1wfdaa-equal-contents-substitutions-spaces \
  /nix/store/1vmvqj9inpf8dmpxk2bx5rx0nmd6i60y-equal-contents-empty-file-and-directory-are-not-recognized-as-equal \
  /nix/store/k0g30hxi2gbz3lq4bllc4m8nibhlpb9a-equal-contents-the-same-directory-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/8cbfmipxll7b1ckirzi893y9lb4bh151-equal-contents-the-same-executable-file-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/c78f022w3hyiyz7c3fr6h0fjg1dxrli0-testEqualContents-fileDiff \
  /nix/store/5fh065n050a78xn6lxmq99xgpzq8lgcr-fileMissing-failure-and-log-check \
  /nix/store/scy1nr0l1d33jhfn41vbpq63ni4bwrr8-equal-contents-non-existent-paths-are-not-recognized-as-equal \
  /nix/store/7graawy8qlxkb545vv5zr1y6c5i1yv32-equal-contents-different-file-mode-bits-are-not-recognized-as-equal \
  /nix/store/mpxy6qxjmj5lsmndsa0f9sjnmcikhgm8-equal-contents-different-file-mode-bits-are-not-recognized-as-equal-in-directory \
  /nix/store/hz1rn3c4zl2898nbfp6y7wdfb6qrpdgi-equal-contents-symlinkjoin \
  /nix/store/xj7apa4a6is4zkis8c9yzf4vmr0qxi04-equal-contents-symlinkjoin-strip-paths \
  /nix/store/i2amz409snrakija9rdp5svlp1cx992z-equal-contents-symlinkjoin-strip-paths-skip-missing \
  /nix/store/dwln3i598fqbbfqqyxzvdr87bm122pa1-equal-contents-symlinkjoin-strip-paths-skip-not-directories \
  /nix/store/b5d6bknbd5mr39q4vck6sx1bvd2a1v8s-equal-contents-data.json-matches \
  /nix/store/hphblwmxm7sfkcy5w5p08gqrzbw8wn4x-equal-contents-data.toml-matches \
  /nix/store/p6hbczrwwlazb1pry6v02sx1d2w4x9md-equal-contents-data.yaml-matches \
  /nix/store/b62ahybp2xi06fzxrh1f37d2q4d0sml4-themechanger-0.12.1 \
  /nix/store/njc6933b3b0dr649swhsx7farzdsi0in-timewarrior-1.9.1 \
  /nix/store/ac12skw04adr7rry4vkljh6zm356nbb1-tlsrpt-reporter-0.5.0 \
  /nix/store/garbf94acqpvlfay0p9rl78cgsnkircs-tlsrpt-reporter-0.5.0-dist \
  /nix/store/js0yvnxnwj0nr61dx42pr1zz9gd0sy3g-tlsrpt-reporter-0.5.0-man \
  /nix/store/mh151dbg8xldhlnpipcahqpv76j1majv-tokyonight-gtk-theme-0-unstable-2025-10-23 \
  /nix/store/37afi8jvpbmzlppmkj782rnw8pzp42sx-totem-43.2 \
  /nix/store/2hs8hb9f73cq2ckilnq01sa7a5gv39d2-wireshark-cli-4.6.0 \
  /nix/store/hlsbv0bwl5fvl808hrhdx3597izh90k5-wireshark-cli-4.6.0-dev \
  /nix/store/38rnc65cjsfw81f4pva28zgkvhj9nmjw-tuned-2.26.0 \
  /nix/store/ch258dqbf2f2ragqnjjmi0wp5axjnk41-tuned-2.26.0-doc \
  /nix/store/xal5xszp7azp7v02ycnsb20mrjl9javh-tuned-2.26.0-man \
  /nix/store/r7y4hdj6w2w6h2k53fhvws1wj0b08nyj-typescript-language-server-5.1.3 \
  /nix/store/xf9hjny0cbknvf22dq36v7iygacay0ig-udiskie-2.5.8 \
  /nix/store/hg6np8s5vaiwr1nsx0c3l5ryqg9rmxlb-udiskie-2.5.8-dist \
  /nix/store/v7qjrvcmgpc24wj1fz7a7s6sxf611dj1-udisks-2.10.2 \
  /nix/store/gf9y3y7rccgmh20ijdgkf0f8bv8svcm8-udisks-2.10.2-dev \
  /nix/store/nckjksqzisaqyq9x54smhf5n84fghn4q-udisks-2.10.2-devdoc \
  /nix/store/f3rcgkdc2gfh5zgic1jx8y9ry8midk20-udisks-2.10.2-man \
  /nix/store/awjrwd87yz058vg3v7s39qjy9m3sws2l-update-nix-fetchgit-0.2.11 \
  /nix/store/krpqq2902szhspq4yv3ki8d5z8nvp3sk-update-python-libraries \
  /nix/store/4shkrmwd8m2wq2f537rs2hdkvkrbqjpw-usermount-0.1 \
  /nix/store/bapnpjpcfc2fqwmb0hcfbp37a9z018fg-valent-1.0.0.alpha.49 \
  /nix/store/i08qbr7d3fa4l5him8yys1dbpv9dd2nl-nexus-2025.05 \
  /nix/store/va3c47hz7084xdvpqh9safgfjwkkfqrj-nexus-2025.05-bin \
  /nix/store/gikpac669dkkyaszqvnn2rc7xdqhwi1c-vifm-full-0.14.3 \
  /nix/store/hd1gr32lb2ryhhi62ipmrd8qf9d650xb-vim-plugins-updater-0.1 \
  /nix/store/1wdvqr1qq95shb9k9mmwcx8kp1455afb-vimix-gtk-themes-2025-06-20 \
  /nix/store/s3ksadmbwbvvpx42jbzpwf9q8wcalp68-vscode-extension-asciidoctor-asciidoctor-vscode-3.4.2 \
  /nix/store/da8zqj2h9pmrblml5ckykq62nx5vfhzr-warzone2100-4.6.1 \
  /nix/store/a1135hrkm32yhd7s3zk4h2fyiyczqgl4-webcat-0.2.0 \
  /nix/store/am4318rjl2hjbawsxl44mb10pf1lbiyz-weechat-bin-env-4.7.1 \
  /nix/store/bw8ln0jmx51dykcjxa9rlm3d7xkf8l8w-weechat-4.7.1 \
  /nix/store/0lbcqihvzmrkki8032xgv7r0zx109yys-weechat-4.7.1-guile \
  /nix/store/2bvad1l4rbp2xdkr09am91zaa0rcrwiy-weechat-4.7.1-lua \
  /nix/store/na3rv1wvn31i4faza24k0m4082r3pq81-weechat-4.7.1-man \
  /nix/store/lkzjwkpn767a5szwk5sbnn5w3h07981a-weechat-4.7.1-perl \
  /nix/store/h08mp17s5lpfqj276d18kj0gv9fmb8kr-weechat-4.7.1-php \
  /nix/store/b7zjm1mpghwvriay4dsihb9l0j0r13jm-weechat-4.7.1-python \
  /nix/store/bkv66mpk90cvs1v0lnl4r609crrcj47d-weechat-4.7.1-ruby \
  /nix/store/40v3jlm3was6v9h6d749yn116c1m9is4-weechat-4.7.1-tcl \
  /nix/store/dzfmb8i11pcg6ml4y85dnpcjf1cyqvjq-wifite2-2.7.0 \
  /nix/store/nsk0gfbkrnncmdp8xykmkrszc2bkkgal-wifite2-2.7.0-dist \
  /nix/store/9rpg47i4y94f96il57agfcb50y60rfbb-wireshark-qt-4.6.0 \
  /nix/store/31lfgbl420cvxwhl8w29014cnh6j5ijk-wireshark-qt-4.6.0-dev \
  /nix/store/d3l5sr55y70rspxp7nc7l0bp1jisl3f9-wsjtx-2.7.0 \
  /nix/store/py885b87xcwywz4qnrja4mpvqif2hrx6-wsjtz-2.7.0-rc7-1.48 \
  /nix/store/7ghwfmrvnsvp8mn3q8zfkg4kyg8yd1a1-xosd-xft-1.1.0 \
  /nix/store/ky65pdbjzv2cak4dygvrzv19f6f5vxmm-yadm-3.5.0 \
  /nix/store/54gqgkwzkx4mwl4s183almvcsy8frsmq-yarn2nix-1.0.0 \
  /nix/store/glmp920hxnbv204divjq9nfx5z5awymk-yosys-bluespec-2021.09.08 \
  /nix/store/d7g83nrd1hf9k3la9n4vv59fjjy6mzf5-zzz-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463914-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rk29xp3zhgfysbk4953jwnhlaj50bqb9-ascii-3.30 \
  /nix/store/rd3z0zd28cx1m7ni3xf98dzjjnwaxqqw-asciidoctor-2.0.26 \
  /nix/store/rmdfmjff0gqv9y7s91b155x9v1yn8jnn-ccache-4.12.1 \
  /nix/store/256dqd9psyg1wjihjv7jh9smjkn44wic-ccache-4.12.1-man \
  /nix/store/8nsbfy57sc27yryjjsgqhzd70s4yndnk-ccache-links-wrapper-4.12.1 \
  /nix/store/i8m7qm26zcs9wdr3zqqgbx5r61lx6sff-compactor-1.2.3 \
  /nix/store/h50a6vil66zs2yyapw2wn1mahyjd9liv-esh-0.1.1 \
  /nix/store/v5fcdkvfs785pzvf4kdv97llffjy6fwg-fvwm3-1.1.0 \
  /nix/store/2nwirfiy2kzr9gr21p02qj3zn3yllc3w-greed-4.3 \
  /nix/store/f4d4pb7b1yqp68qfi4vpc63m3mfcvjdk-grml-zsh-config-0.19.25
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463914-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vg2j5js9syzxwnsmrlpbvjwqvhb5idvr-ascii-3.30 \
  /nix/store/s2pxc5hgmanxafdjlrmi8b7jvz51jjwm-asciidoctor-2.0.26 \
  /nix/store/4fxqknnx4r9v6vspl070p2ffz41vcdjq-ccache-4.12.1 \
  /nix/store/ak2pchzbpks6pkqgz2ydz553h2jf06w2-ccache-4.12.1-man \
  /nix/store/n7h0fwvds9zq6a2c9q6knsywa3xg1hwn-ccache-links-wrapper-4.12.1 \
  /nix/store/vsvaw8gn5snh38ighgfp650wricfan64-compactor-1.2.3 \
  /nix/store/v0z68klxn2m2b33b0zaj1canpkcq27kd-esh-0.1.1 \
  /nix/store/h5sv5nbl0hvnym9j2dsnm9vqdiaws2m6-fvwm3-1.1.0 \
  /nix/store/hx62mnhhhgyllggkvv659raw31bqslkd-git-lfs-3.7.1 \
  /nix/store/0141yfa10kj3qhm0fc3j15ll9knpv281-github-backup-0.51.3 \
  /nix/store/s4vmbnn150bx3sf4nnj6ll1iwiwwmdkq-github-backup-0.51.3-dist \
  /nix/store/4x3d74wzds0bzkz6vk14sm7z9gbjvllf-greed-4.3 \
  /nix/store/3r9rq2zsbbx6sc4h73x1i14jjnbb7ssv-grml-zsh-config-0.19.25 \
  /nix/store/kpx65l4hwmg1y2ar7wwmdpa0mkgl5w4x-open-adventure-1.20 \
  /nix/store/44pk23srvga4masjc5pi1cr2wmj27z3y-pistol-0.5.3 \
  /nix/store/5xpm7ma56rw9xbq5vvpfazlky34fgjfx-reposurgeon-4.26
```
---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests
- pulsar

  :x: 6 packages failed to build:

- calls
- calls.devdoc
- emiluaPlugins.tdlib
- makehuman
- multipass
- vclab-nexus

  :white_check_mark: 447 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- appvm
- ascii
- asciidoctor
- astal.mpris
- awesome
- awesome.doc
- ayatana-indicator-datetime
- blivet-gui
- blivet-gui.dist
- bluespec
- bluespec.doc
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_17.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_17.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- btrbk
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- bundix
- cabal2nix
- cantata
- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
- cheese
- cheese.devdoc
- cheese.man
- chirpstack-concentratord
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- collectd
- compactor
- corto
- crate2nix
- crush
- crystal2nix
- darkradiant
- dbmonster
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- doas-sudo-shim
- docker-machine-kvm2
- drbd
- dub-to-nix
- easyrpg-player
- emilua (emiluaPlugins.emilua)
- emiluaPlugins.beast
- emiluaPlugins.bech32
- emiluaPlugins.botan
- emiluaPlugins.qt5
- emiluaPlugins.qt6
- emiluaPlugins.secp256k1
- emiluaPlugins.this-thread
- endeavour
- enlightenment.enlightenment
- envision
- eos-installer
- esh
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- exaile
- fdroidserver
- fdroidserver.dist
- folks
- folks.dev
- folks.devdoc
- fvwm3
- galaxis
- galaxis.man
- gcalcli
- gcalcli.dist
- geary
- git-lfs
- git-unroll
- gitg
- github-backup
- github-backup.dist
- gnome-applets
- gnome-boxes
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- greed
- grilo-plugins
- grml-zsh-config
- gvfs
- gvfs.debug
- hardinfo2
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hfinger
- hfinger.dist
- hyprpanel
- jtdx
- kcl
- keepassxc
- krunvm
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- librenms
- libretro.easyrpg
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- listenbrainz-mpd
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_93.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- localtunnel
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-utils
- mate.mate-utils.man
- matrix-gtk-theme
- mdcat
- mdwatch
- mediawriter
- meshlab
- mgmt
- minikube
- mlv-app
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- newsboat
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- ns-usbloader
- nvfetcher
- ocamlPackages.ocaml_libvirt
- ocf-resource-agents
- ollama-vulkan
- open-adventure
- openwebrx
- openwebrx.dist
- ostinato
- outline
- pacemaker
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perlPackages.SysVirt (perl540Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl540Packages.SysVirt.devdoc)
- phosh
- phosh-mobile-settings
- picom
- picom-pijulius
- pistol
- planify
- plasticity
- podman-bootc
- prefetch-yarn-deps
- prometheus-libvirt-exporter
- prowlarr
- python312Packages.blivet
- python312Packages.blivet.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.manuf
- python312Packages.manuf.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python312Packages.xen
- python312Packages.xen.boot
- python312Packages.xen.dev
- python312Packages.xen.doc
- python312Packages.xen.man
- python313Packages.blivet
- python313Packages.blivet.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.manuf
- python313Packages.manuf.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qrtool
- radarr
- radicle-ci-broker
- radicle-desktop
- radicle-httpd
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-tui
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- repgrep
- reposurgeon
- retroarch-free
- retroarch-full
- rink
- rnp
- rnp.dev
- rnp.lib
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_3_5.ruby-libvirt
- sng
- sng.man
- snphost
- sonarr
- spaceFM
- src
- styx
- styx.lib
- styx.themes
- sus-compiler
- swaynotificationcenter
- swaysettings
- tapview
- termshark
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- themechanger
- timewarrior
- tlsrpt-reporter
- tlsrpt-reporter.dist
- tlsrpt-reporter.man
- tokyonight-gtk-theme
- totem
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- tuned
- tuned.doc
- tuned.man
- typescript-language-server
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- update-nix-fetchgit
- update-python-libraries
- usbimager
- usermount
- vagrant
- valent
- vclab-nexus.bin
- vifm-full
- vimPluginsUpdater
- vimix-gtk-themes
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- vscode-extensions.asciidoctor.asciidoctor-vscode
- warzone2100
- webcat
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.php
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
- wsjtx
- wsjtz
- xen-guest-agent
- xosd-xft
- yadm
- yarn2nix
- yosys-bluespec
- zzz

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/media
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target tests/emergency-call-types
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/util
[473/483] Linking target tests/services/calls-dbus-server
[474/483] Linking target tests/plugins
[475/483] Linking target tests/manager
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/dbus
[478/483] Linking target tests/settings
[479/483] Linking target tests/ringer
[480/483] Linking target doc/libcalls-doc.so
[481/483] Linking target tests/contacts
[482/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[483/483] Linking target tests/application
buildPhase completed in 3 minutes 16 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

emiluaPlugins.tdlib
<pre>unpacking source archive /nix/store/cl4bx0yw8im36r7zy52qjbd8v1s9bdci-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/share/doc/emilua-tdlib -DCMAKE_INSTALL_INFODIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4/lib -DCMAKE_STRIP=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/1n5gn88lh86rfk87mfzj6l96g5ddp83j-emilua-tdlib-1.0.4
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence &#x27;\D&#x27;
  value, type_ = &quot;%USERPROFILE%\Documents&quot;, winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File &quot;/build/makehuman-final/makehuman/./compile_targets.py&quot;, line 74, in &lt;module&gt;
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/build/makehuman-final/makehuman/makehuman.py&quot;, line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File &quot;/build/makehuman-final/makehuman/makehuman.py&quot;, line 404, in _packStringDict
    text = np.fromstring(text, dtype=&#x27;S1&#x27;)
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests
- pulsar

  :x: 6 packages failed to build:

- calls
- calls.devdoc
- emiluaPlugins.tdlib
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- makehuman

  :white_check_mark: 375 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- ascii
- asciidoctor
- astal.mpris
- awesome
- awesome.doc
- ayatana-indicator-datetime
- bluespec
- bluespec.doc
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_17.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_17.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- btrbk
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- bundix
- cabal2nix
- cantata
- ccache
- ccache.man
- ccacheStdenv
- ccacheWrapper
- cheese
- cheese.devdoc
- cheese.man
- chirpstack-concentratord
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- compactor
- corto
- crate2nix
- crush
- crystal2nix
- darkradiant
- dbmonster
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- doas-sudo-shim
- drbd
- dub-to-nix
- easyrpg-player
- emilua (emiluaPlugins.emilua)
- emiluaPlugins.beast
- emiluaPlugins.bech32
- emiluaPlugins.botan
- emiluaPlugins.qt5
- emiluaPlugins.qt6
- emiluaPlugins.secp256k1
- emiluaPlugins.this-thread
- endeavour
- enlightenment.enlightenment
- envision
- eos-installer
- esh
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- exaile
- folks
- folks.dev
- folks.devdoc
- fvwm3
- galaxis
- galaxis.man
- gcalcli
- gcalcli.dist
- geary
- git-lfs
- git-unroll
- gitg
- github-backup
- github-backup.dist
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- greed
- grilo-plugins
- grml-zsh-config
- gvfs
- gvfs.debug
- hardinfo2
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hfinger
- hfinger.dist
- hyprpanel
- jtdx
- kcl
- keepassxc
- krunvm
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- libretro.easyrpg
- listenbrainz-mpd
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_93.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- localtunnel
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-utils
- mate.mate-utils.man
- matrix-gtk-theme
- mdcat
- mdwatch
- mediawriter
- meshlab
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- newsboat
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- ns-usbloader
- nvfetcher
- ocf-resource-agents
- ollama-vulkan
- open-adventure
- openwebrx
- openwebrx.dist
- ostinato
- outline
- pacemaker
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- picom
- picom-pijulius
- pistol
- planify
- prefetch-yarn-deps
- prowlarr
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.manuf
- python312Packages.manuf.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.manuf
- python313Packages.manuf.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- qrtool
- radarr
- radicle-ci-broker
- radicle-desktop
- radicle-httpd
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-tui
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- repgrep
- reposurgeon
- retroarch-free
- retroarch-full
- rink
- rnp
- rnp.dev
- rnp.lib
- sng
- sng.man
- sonarr
- spaceFM
- src
- styx
- styx.lib
- styx.themes
- sus-compiler
- swaynotificationcenter
- swaysettings
- tapview
- termshark
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- themechanger
- timewarrior
- tlsrpt-reporter
- tlsrpt-reporter.dist
- tlsrpt-reporter.man
- tokyonight-gtk-theme
- totem
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- tuned
- tuned.doc
- tuned.man
- typescript-language-server
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- update-nix-fetchgit
- update-python-libraries
- usermount
- valent
- vclab-nexus
- vclab-nexus.bin
- vifm-full
- vimPluginsUpdater
- vimix-gtk-themes
- vscode-extensions.asciidoctor.asciidoctor-vscode
- warzone2100
- webcat
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.php
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
- wsjtx
- wsjtz
- xosd-xft
- yadm
- yarn2nix
- yosys-bluespec
- zzz

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target tests/emergency-call-types
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/util
[473/483] Linking target tests/services/calls-dbus-server
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/settings
[478/483] Linking target tests/dbus
[479/483] Linking target tests/ringer
[480/483] Linking target tests/contacts
[481/483] Linking target doc/libcalls-doc.so
[482/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[483/483] Linking target tests/application
buildPhase completed in 2 minutes 58 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

emiluaPlugins.tdlib
<pre>unpacking source archive /nix/store/cl4bx0yw8im36r7zy52qjbd8v1s9bdci-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/share/doc/emilua-tdlib -DCMAKE_INSTALL_INFODIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4/lib -DCMAKE_STRIP=/nix/store/hwbs2xmw7jpmcdxs3kjcla0iprv28bj9-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hwbs2xmw7jpmcdxs3kjcla0iprv28bj9-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hwbs2xmw7jpmcdxs3kjcla0iprv28bj9-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/lw2r5gndc9lrr74d6kb6babgrgzwnqq2-emilua-tdlib-1.0.4
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence &#x27;\D&#x27;
  value, type_ = &quot;%USERPROFILE%\Documents&quot;, winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File &quot;/build/makehuman-final/makehuman/./compile_targets.py&quot;, line 74, in &lt;module&gt;
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/build/makehuman-final/makehuman/makehuman.py&quot;, line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File &quot;/build/makehuman-final/makehuman/makehuman.py&quot;, line 404, in _packStringDict
    text = np.fromstring(text, dtype=&#x27;S1&#x27;)
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 157 packages failed to build:

- bluespec
- bluespec.doc
- bundix
- cabal2nix
- ccacheStdenv
- corto
- crate2nix
- crush
- crystal2nix
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dub-to-nix
- easyrpg-player
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hfinger
- hfinger.dist
- jtdx
- kcl
- keepassxc
- listenbrainz-mpd
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_93.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- makehuman
- mdcat
- mdwatch
- meshlab
- newsboat
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- open-adventure
- pistol
- prefetch-yarn-deps
- prowlarr
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- qrtool
- radarr
- radicle-ci-broker
- radicle-httpd
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-tui
- repgrep
- reposurgeon
- rink
- rnp
- rnp.dev
- rnp.lib
- sng
- sng.man
- sonarr
- src
- styx
- styx.lib
- styx.themes
- sus-compiler
- tapview
- termshark
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- timewarrior
- tlsrpt-reporter
- tlsrpt-reporter.dist
- tlsrpt-reporter.man
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- vscode-extensions.asciidoctor.asciidoctor-vscode
- webcat
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
- yadm
- yarn2nix
- yosys-bluespec

  :white_check_mark: 10 packages built:

- ascii
- asciidoctor
- ccache
- ccache.man
- ccacheWrapper
- compactor
- esh
- fvwm3
- greed
- grml-zsh-config

---

Error logs: `x86_64-darwin`

easyrpg-player
<pre>[ 74%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/translation.cpp.o
[ 75%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/utils.cpp.o
[ 75%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/version.cpp.o
[ 75%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/weather.cpp.o
[ 76%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_about.cpp.o
[ 76%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_actorinfo.cpp.o
[ 76%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_actorsp.cpp.o
[ 78%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_actorstatus.cpp.o
[ 78%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_actortarget.cpp.o
[ 79%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_base.cpp.o
[ 79%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_battlemessage.cpp.o
[ 79%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_battlestatus.cpp.o
[ 80%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_command.cpp.o
[ 80%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_command_horizontal.cpp.o
[ 81%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window.cpp.o
[ 81%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_equip.cpp.o
[ 81%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_equipitem.cpp.o
[ 82%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_equipstatus.cpp.o
[ 82%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_face.cpp.o
[ 82%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_gamelist.cpp.o</pre>

git-lfs
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/28bb1dkbcsm1p20l551h4f544mdb7n23-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 154 packages failed to build:

- bluespec
- bluespec.doc
- bundix
- cabal2nix
- ccacheStdenv
- corto
- crate2nix
- crush
- crystal2nix
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dub-to-nix
- easyrpg-player
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hfinger
- hfinger.dist
- jtdx
- kcl
- keepassxc
- listenbrainz-mpd
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_93.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- localtunnel
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- makehuman
- mdcat
- mdwatch
- meshlab
- newsboat
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- prowlarr
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- qrtool
- radarr
- radicle-ci-broker
- radicle-httpd
- radicle-job
- radicle-native-ci
- radicle-node
- radicle-tui
- repgrep
- rink
- rnp
- rnp.dev
- rnp.lib
- sng
- sng.man
- sonarr
- src
- styx
- styx.lib
- styx.themes
- sus-compiler
- tapview
- termshark
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.prefetch-git-no-add-path
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- timewarrior
- tlsrpt-reporter
- tlsrpt-reporter.dist
- tlsrpt-reporter.man
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vclab-nexus
- vclab-nexus.bin
- vimPluginsUpdater
- vscode-extensions.asciidoctor.asciidoctor-vscode
- webcat
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
- yadm
- yarn2nix
- yosys-bluespec

  :white_check_mark: 16 packages built:

- ascii
- asciidoctor
- ccache
- ccache.man
- ccacheWrapper
- compactor
- esh
- fvwm3
- git-lfs
- github-backup
- github-backup.dist
- greed
- grml-zsh-config
- open-adventure
- pistol
- reposurgeon

---

Error logs: `aarch64-darwin`

bluespec
<pre>rm -f libmain.a
ar qcs libmain.a Globals.o
make[4]: Leaving directory &#x27;/nix/build/nix-6931-3530344813/source/src/vendor/stp/src/main&#x27;
mkdir -p lib
rm -f lib/libstp.dylib
clang++ -O3 -DNDEBUG -fomit-frame-pointer -fPIC  -D __STDC_LIMIT_MACROS -D __STDC_FORMAT_MACROS -dynamiclib  -Wl,-install_name,libstp.dylib -o lib/libstp.dylib c_interface/c_interface.o extlib-constbv/libconstantbv.a extlib-abc/libabc.a to-sat/libtosat.a STPManager/libstpmgr.a simplifier/libsimplifier.a absrefine_counterexample/libabstractionrefinement.a AST/libast.a printer/libprinter.a sat/libminisat.a cpp_interface/libcppinterface.a parser/libparser.a main/libmain.a
mkdir -p ../lib
mkdir -p ../include
cp -Rf lib/libstp.dylib ../lib
cp -Rf c_interface/*.h ../include
mv ../include/c_interface.h ../include/stp_c_interface.h
make[3]: Leaving directory &#x27;/nix/build/nix-6931-3530344813/source/src/vendor/stp/src&#x27;
ln -fsn HaskellIfc include_hs
install -m 755 -d /nix/build/nix-6931-3530344813/source/inst/lib/SAT
install -m 644 lib/libstp.dylib /nix/build/nix-6931-3530344813/source/inst/lib/SAT
make[2]: Leaving directory &#x27;/nix/build/nix-6931-3530344813/source/src/vendor/stp&#x27;
make  -C vendor/yices PREFIX=/nix/build/nix-6931-3530344813/source/inst  install
make[2]: Entering directory &#x27;/nix/build/nix-6931-3530344813/source/src/vendor/yices&#x27;
make -C v2.6 install
make[3]: Entering directory &#x27;/nix/build/nix-6931-3530344813/source/src/vendor/yices/v2.6&#x27;</pre>

easyrpg-player
<pre>[ 84%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_help.cpp.o
[ 85%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_import_progress.cpp.o
[ 85%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_input_settings.cpp.o
[ 85%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_item.cpp.o
[ 86%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_interpreter.cpp.o
[ 86%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_keyboard.cpp.o
[ 87%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_menustatus.cpp.o
[ 87%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_message.cpp.o
[ 87%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_name.cpp.o
[ 89%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_numberinput.cpp.o
[ 89%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_paramstatus.cpp.o
[ 90%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_savefile.cpp.o
[ 90%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_selectable.cpp.o
[ 90%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_settings.cpp.o
[ 91%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_shopbuy.cpp.o
[ 91%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_shop.cpp.o
[ 91%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_shopnumber.cpp.o
[ 92%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_shopparty.cpp.o
[ 92%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_shopsell.cpp.o
[ 93%] Building CXX object CMakeFiles/EasyRPG_Player.dir/src/window_shopstatus.cpp.o</pre>
