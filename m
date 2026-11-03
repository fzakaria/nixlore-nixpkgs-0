From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 1.0.2 -> 1.0.3
Date: Tue, 03 Nov 2026 12:16:22 +0000
Message-ID: <581257.c6603548113@nixpkgs.nixlore.dev>
In-Reply-To: <581257@nixpkgs.nixlore.dev>
References: <581257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581257#issuecomment-6603548113
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581257`
Commit: [`bfcef820eccfe6cbdd5265021bd3a1be1d013205`](https://github.com/NixOS/nixpkgs/commit/bfcef820eccfe6cbdd5265021bd3a1be1d013205) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfcef820eccfe6cbdd5265021bd3a1be1d013205..pull/581257/head))
Merge: [`cc31edc0701fcfe2d5a946da22f7019b49ea4af0`](https://github.com/NixOS/nixpkgs/commit/cc31edc0701fcfe2d5a946da22f7019b49ea4af0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41617994084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/411mz91dsnih57wkvvnyy1jjy2f93hbz-phosh-0.54.0 \
  /nix/store/r5m9xqcc7igiw2rnj1i852ndxclwb2nl-winboat-0.9.2 \
  /nix/store/vippn1sq3x53gyxqq1092sx10xczg83w-zathura-2026.10.4-dev \
  /nix/store/2hs1c52gll1qsl5dp9yhpz8l5fdxwzl1-gtk-frdp-0-unstable-2026-07-24 \
  /nix/store/nf70cggw212abp776y685vd2xm3gbcyl-krdc-26.08.2-devtools \
  /nix/store/dxx1mn0rfjsmji31kjsw3iil673zj0r4-BoCA-1.0.7 \
  /nix/store/k2q33cb0xd6rx453qgfygis43cswyjgs-uriparser-1.0.3 \
  /nix/store/chvxpvv1qn2jwbiahai77zii9r3wn4iz-freerdp-3.32.2 \
  /nix/store/q2j2wsc8cxnksh8xmay9nbla9mm10h6c-medusa-2.3 \
  /nix/store/3gbi421qd6q8naphycv3g3hsa67cxifr-zathura-djvu-2026.07.18 \
  /nix/store/f8hvq3m5akiv1ai1jx0n4yw40rfcmmgk-freac-1.1.7 \
  /nix/store/aalp3aqd7l41n59mcn0kfw00c9frxq8r-krdp-6.8.2 \
  /nix/store/rxjrqynbjrbbjl5qjp6gkp4ikgdk79p4-monitoring-plugins-2.4.0 \
  /nix/store/7v43xylhpdl2zxry2b8wpah28najl5zi-xwayland-run-0.0.6 \
  /nix/store/9hfvcfpgryjijmhn5l9g6mansynqi9f5-manga-cli-unstable-2022-04-11 \
  /nix/store/an52ww7sl16bj9safnmzsv11mq7fbmzg-krdp-6.8.2-debug \
  /nix/store/zmscrnxhixn80llv4yjf0ap4rk72a4h2-phosh-mobile-settings-0.54.0 \
  /nix/store/4bpznkvgrbxp6bpg1m450kiwjra4yvrs-gnome-connections-50.0 \
  /nix/store/g4zr53k7i5snqzbn1vsrp115vpg65pwn-krdc-26.08.2 \
  /nix/store/vi81sc71q31bgnnnldhmf6nks9a8am1j-gnome-control-center-50.4 \
  /nix/store/6nkbqichb7s86xm445vl3qp1dicpig5d-medusa-2.3-man \
  /nix/store/jv5dj7kbzxx6gsig3403gvbjs71lz01x-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/z57rd4cgjij4wb1lxv4a01zli1qxbzq6-librenms-26.10.2 \
  /nix/store/ri2177jcf7w6yk3wing4g1wcjj73kzlk-zathura-2026.10.4-man \
  /nix/store/4jkwf438qv7i1956grsas1hjjvzrjswg-zathura-cb-2026.07.18 \
  /nix/store/n9g9049rrz48r4b2wbrr3pw5ag81pvjx-openmw-0.51.0 \
  /nix/store/h29hf5lq16fmb0wv3zz0rrfwvqbjnz2p-weston-16.0.0 \
  /nix/store/ri98vwqx5r1ip0f13zxg62nc0sdwwmlq-remmina-1.4.43 \
  /nix/store/9szz5ycfykfyn7wbmd3dp1f33agx4lf6-krdp-6.8.2-dev \
  /nix/store/y6vak15j7468im1yyzgbwla5k3jhwhic-collada-dom-2.5.5 \
  /nix/store/2lk9m21bh8387dymlld1anfagp35n1s9-krdc-26.08.2-debug \
  /nix/store/j4vixanvfgr2534h9cl43gq6na4hgzk4-zathura-ps-2026.07.18 \
  /nix/store/9vckwpwbqzajn66p5in241xfdql60sb5-crowbar-4.2-dist \
  /nix/store/jplkscjf1m6c4v9i8pddv38zcqfpmg2b-miktex-25.12 \
  /nix/store/irs3aw06skcg76gpm1cmrwimr1llrs69-gnome-control-center-50.4-debug \
  /nix/store/hn9jqwm2d1pdmwq5izgc0gaq1l9llxgb-krdc-26.08.2-dev \
  /nix/store/c6sbpxa82ygsspp3cyckn5p55mvs94x2-brutespray-2.7.2 \
  /nix/store/4fwkmh3nfragk92mcpgp4gx82sr56gw6-x11docker-7.8.0 \
  /nix/store/6as9qmiwrxp4hf47gf1c8n4m8c5lhqcc-gnome-remote-desktop-50.2 \
  /nix/store/dyc51pghl8gyymnlhpb4gqm3ij94s21x-zathura-pdf-poppler-2026.07.18 \
  /nix/store/d4byaq7hjg9d3a234pjk9hzggzhxpp77-zathura-2026.10.4-bin \
  /nix/store/j23ydhjv1fjjq03vypwzyjqnflfjp7mc-krdp-6.8.2-devtools \
  /nix/store/z4yz8n6igdmk41bzy5d6fjvbzis6kz0d-zathura-2026.10.4 \
  /nix/store/p99mna6srazi49jm13j33fl2pnfplwr8-crowbar-4.2 \
  /nix/store/v4d6i41n9cfp35idw72wrpa4lb1d08g1-zathura-with-plugins-2026.10.4 \
  /nix/store/a6rflpnvn8qwfj5ziq7qd99cvg2lrvnm-guacamole-server-1.6.0-unstable-2026-08-16 \
  /nix/store/qag5qnljj1jc0mcnydz2wpnyl9y2iy89-xwayland-run-0.0.6-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v59jk7qyvg131pdzi2h2m83ii8lzg4dd-zathura-2026.10.4-man \
  /nix/store/512399ka99xyn7fa555g7wp4gz03vrmq-krdp-6.8.2 \
  /nix/store/c55k3zx7jgwzgg5vzw0nkas11cnb9rc8-freerdp-3.32.2 \
  /nix/store/wa91sji6r1i1b63z23b967sb8z7fbmwl-krdp-6.8.2-dev \
  /nix/store/7p9ncgmq0b6f55ln1b05vr6lbyri10x2-zathura-pdf-poppler-2026.07.18 \
  /nix/store/n409q7dw635ag5xy0xwis2rnfyy778gm-gnome-control-center-50.4 \
  /nix/store/njmqapfjdnrpfs3hcz1q4qzc2gma0729-gnome-remote-desktop-50.2 \
  /nix/store/gi1ap2n2nxb59pzwkxgw588i40irh1gi-freac-1.1.7 \
  /nix/store/j84n64q5kqgw0k0rk1vl26bd413lh373-zathura-with-plugins-2026.10.4 \
  /nix/store/wcigrxhz4mg9dck6xk8vxanc8acyvqrd-uriparser-1.0.3 \
  /nix/store/czkyyq2mgrjk7c2bf0nd5063irphn3wc-phosh-0.54.0 \
  /nix/store/25r60lfwbmnymn1l63hjwgwd2yix0i6p-x11docker-7.8.0 \
  /nix/store/iihayvy7z9ryp6jkvjw04yy16msyzyrd-openmw-0.51.0 \
  /nix/store/v0cckl2s3dwfs1d831gg3adfmbkpm73h-krdc-26.08.2-debug \
  /nix/store/2fjna1ryakx74y23vcwhiffs9njvj6a1-zathura-2026.10.4-dev \
  /nix/store/vralxq3lgg11mwsa2f4lpzhrsdhmbwna-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/jbgkdariq189znglq7i5apyw8wfys7km-crowbar-4.2-dist \
  /nix/store/8ja527l1rx96m6a8i2lbcg9vxwzws503-remmina-1.4.43 \
  /nix/store/d50qb71zxfirj93wb8mh66piss0a798p-gnome-connections-50.0 \
  /nix/store/0fsd02nxs0hd4jq8d662qs29gvki66p2-krdp-6.8.2-debug \
  /nix/store/nfqgzyq4x6iqrfq5ghidjnlcmx530a5i-collada-dom-2.5.5 \
  /nix/store/mn552gci3bymcqp6w1169a25c90ax8xb-krdc-26.08.2-devtools \
  /nix/store/yy7pzijrfcphs6pbb9qpwb1rjf4hz1jg-xwayland-run-0.0.6 \
  /nix/store/wrwyji82mcq66q9d79ggjw6vijxs0j1l-zathura-2026.10.4-bin \
  /nix/store/s21l6p5pr26ad7y3m1mrmzyz1p8qbfwi-phosh-mobile-settings-0.54.0 \
  /nix/store/4fjbkjqinwvlig3dcj4lnksl9aigr8nx-BoCA-1.0.7 \
  /nix/store/z9zjdzaqv6ssd3i497xjkcliycqwy8zl-medusa-2.3 \
  /nix/store/5f2xillg7h1m7wxp80b0n75wn4636syk-medusa-2.3-man \
  /nix/store/zlra1vh5jw2h9790zgnnmpff1yz89fbc-librenms-26.10.2 \
  /nix/store/d373awdi97df36242bzw93nj768sxng5-monitoring-plugins-2.4.0 \
  /nix/store/mrqfa6zspc20bgpbmrmj1bhdflc347b0-manga-cli-unstable-2022-04-11 \
  /nix/store/ww7gz43pcra0j3gwmk7mmhpfh16gg35i-krdc-26.08.2 \
  /nix/store/w8csryv5w5ahb57g9ddbwv3jr1vfnc53-xwayland-run-0.0.6-man \
  /nix/store/0043fqcsh1ll85xdpzswd879b70gjz6q-krdp-6.8.2-devtools \
  /nix/store/k8fvg3h87zzbanfcq7cqgqbydga6vmbk-miktex-25.12 \
  /nix/store/yalc6zgvfm9jlx4x3df6apnxc9i0j6s5-zathura-djvu-2026.07.18 \
  /nix/store/flnv5whs9gapx48crj58161blf2sdvrw-zathura-2026.10.4 \
  /nix/store/879cpnvhd8shs07q7gzq0qj2ga4b9s8c-weston-16.0.0 \
  /nix/store/jqxr61sm610cfjmgm1q63dg45pd7hg5c-zathura-cb-2026.07.18 \
  /nix/store/0k4r309ik9jizxfp5sbj6hyigynl9i0z-krdc-26.08.2-dev \
  /nix/store/0jr1isbs3kc6mp1j92r4azhlrq0grfrp-gnome-control-center-50.4-debug \
  /nix/store/p37cn9s0kb6bw9hbfpsl834pz6mmgz0f-gtk-frdp-0-unstable-2026-07-24 \
  /nix/store/sq1l9b8bhwy9qdmgpd540vkpmhq3wd33-brutespray-2.7.2 \
  /nix/store/q1pl9a050lxkmnc4cf6cwcfhjzb642lz-zathura-ps-2026.07.18 \
  /nix/store/bx17k7ka8zxcgjsydjhnczsk0lkygiqk-crowbar-4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhlv2jvcnzzazxisa1rn317wnsqhhmcc-crowbar-4.2 \
  /nix/store/qkir5cw1a1sc1lwrh0qsrr7qzf819szb-remmina-1.4.43 \
  /nix/store/h6qd7mz3zsqinrzfi7bb9z4xvc6jmvxv-uriparser-1.0.3 \
  /nix/store/1qa7av91dvn5y7cqwnfryvs40x8h2wig-crowbar-4.2-dist \
  /nix/store/aqx3kph2sbmh7mzbanqi60vi6rjxklm9-medusa-2.3 \
  /nix/store/04a8jjhcjf4l91yd16n0ms2i2la3kqly-medusa-2.3-man \
  /nix/store/p47j15i4dr2l173hqr096jns03421flv-freerdp-3.32.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nagiosPlugins.check_wmi_plus
- portmod

  :white_check_mark: 34 packages built:

- collada-dom
- boca
- freac
- freerdp
- brutespray
- gnome-connections
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- crowbar
- gnome-control-center
- kdePackages.krdp
- kdePackages.krdc
- medusa
- miktex
- manga-cli
- monitoring-plugins
- openmw
- librenms
- phosh
- phosh-mobile-settings
- uriparser
- weston
- remmina
- xwayland-run
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps
- x11docker
- winboat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 32 packages built:

- collada-dom
- boca
- freac
- freerdp
- brutespray
- gnome-connections
- crowbar
- gtk-frdp
- gnome-remote-desktop
- kdePackages.krdp
- kdePackages.krdc
- librenms
- medusa
- manga-cli
- monitoring-plugins
- openmw
- gnome-control-center
- phosh-mobile-settings
- phosh
- remmina
- uriparser
- weston
- miktex
- xwayland-run
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps
- x11docker

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- brutespray

  :white_check_mark: 5 packages built:

- crowbar
- freerdp
- medusa
- remmina
- uriparser
