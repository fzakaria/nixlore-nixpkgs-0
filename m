From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lazr-uri: 1.0.8 -> 4.0.0
Date: Fri, 23 Oct 2026 13:21:27 +0000
Message-ID: <550040.c6365866931@nixpkgs.nixlore.dev>
In-Reply-To: <550040@nixpkgs.nixlore.dev>
References: <550040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550040#issuecomment-6365866931
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550040`
Commit: [`db6235f68527e1ce0c2855ee5bf735d5e15bca26`](https://github.com/NixOS/nixpkgs/commit/db6235f68527e1ce0c2855ee5bf735d5e15bca26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db6235f68527e1ce0c2855ee5bf735d5e15bca26..pull/550040/head))
Merge: [`1ee237a7a21967b2e2d2c5da4753dc3e4efc4517`](https://github.com/NixOS/nixpkgs/commit/1ee237a7a21967b2e2d2c5da4753dc3e4efc4517)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39956977811/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mn4yln5yqpnrrifkld31fszn2f96ka0i-python3.13-check-manifest-0.51-dist \
  /nix/store/x3wa8b0s843xmcxzgrsdp9fcbp2pajch-nix-prefetch-bzr-26.11 \
  /nix/store/cbsqcfnjmqfyfb7q9b836cfy1q4spcnn-python3.13-lazr-restfulclient-0.14.6 \
  /nix/store/nargwq14apisfcnlw1m6x85sli2xqxnj-flatpak-builder-1.4.10-doc \
  /nix/store/bhxlpwn7kswk9jh5lfiiy7nn7ss2xpzl-python3.13-check-manifest-0.51 \
  /nix/store/yj7h8s6j4c2mwic7lcq0r0av4fnv36i0-flatpak-builder-1.4.10-man \
  /nix/store/gz6034924zmss5va69hb66600dcdnyjk-vcs2l-1.1.7 \
  /nix/store/kybvdvm5c1gg3ii29f8ncr1zi7ybajhs-hydra-0-unstable-2026-10-08 \
  /nix/store/0sm2w1sgk8ylbqi1j82rmk49fihacb7q-luarocks-packages-updater-0.0.1-dist \
  /nix/store/hqz8hqb1czaz8kw3v35zql7gaqyjnp91-python3.14-lazr-uri-4.0.0-dist \
  /nix/store/cbj1kkda3y0z0inq6fc3mq68fajm6cfl-flatpak-builder-1.4.10-installedTests \
  /nix/store/xyzpmkq9mbqr91k42w15sqpw5mg71pf3-python3.13-launchpadlib-2.1.0-dist \
  /nix/store/z1wnlprhdg0c7w039casf3i4a46ggki8-python3.13-breezy-3.3.21 \
  /nix/store/82ljbwzpj8a8v69zdq7js0afvclz257h-python3.14-wadllib-2.1.0 \
  /nix/store/9swi8c7nvaw2z3d63xrghm81658nx5pg-python3.14-launchpadlib-2.1.0-dist \
  /nix/store/8c59xdbqlj8kkbl0ixl3svnxmanlxxsq-python3.14-launchpadlib-2.1.0 \
  /nix/store/jlh86v4xkcf3dmxvsl0lyw0dqn429s6z-python3.13-lazr-uri-4.0.0-dist \
  /nix/store/zrwwmf2k7ris8f1mn68r4qpskcc961m8-python3.14-lazr-restfulclient-0.14.6-dist \
  /nix/store/d1skqgaavbmlnafg3xjg6winylxfb0md-hydra-0-unstable-2026-10-08-doc \
  /nix/store/w3472j8v6v2qn1vqp2chrpcl3n5l87g5-python3.13-breezy-3.3.21-dist \
  /nix/store/vxmb8sxii31vycyvlg01zqgmz1vc6v4m-python3.14-check-manifest-0.51-dist \
  /nix/store/n106qhl37p0dw4112bly3yy41x4yh6s3-python3.14-breezy-3.3.21 \
  /nix/store/0zdhi1pxz7yvrg0p4k36r89ycwv67fri-nix-prefetch-scripts \
  /nix/store/9866k8b24ly0fb8anhyj9alsjfgr76z8-python3.14-wadllib-2.1.0-dist \
  /nix/store/9ivwz8djfvygi34cn1aibdpxl1irz8bh-python3.13-wadllib-2.1.0-dist \
  /nix/store/g79nyiyqm1v7d1br3m2877finza539p4-luarocks-packages-updater-0.0.1 \
  /nix/store/hjjgq9rn3i0q208nk20inykzlfnm6scs-python3.14-breezy-3.3.21 \
  /nix/store/xsmzs91hz81zfryygd1i7kbbv40spxmy-python3.14-lazr-uri-4.0.0 \
  /nix/store/i99qcrnq919wy7v921xa1xilna2anfab-python3.13-wadllib-2.1.0 \
  /nix/store/dnwpa04jj9ncqd5npk0x4pzfj2rm3d5a-devpi-client-7.2.1 \
  /nix/store/9zz25f5jm30s8b6aip74rr4dhp74zs69-python3.13-lazr-restfulclient-0.14.6-dist \
  /nix/store/rjrd0mp3p9lq4wchpv2znq4852m7vvic-python3.13-lazr-uri-4.0.0 \
  /nix/store/8nd2x18bywfvfrq5d81bpbizj1r1xnkc-devpi-client-7.2.1-dist \
  /nix/store/pi0s89b387xf0bcs6vm20ycg42a5b5ab-silver-platter-0.8.4 \
  /nix/store/ac6bqsv26xkls9fh516kcg7f0jfplhc2-nix-update-source-0.7.0 \
  /nix/store/1m12019xamv72wp5vnid3agydy5472xv-cabal2nix-2.21.3 \
  /nix/store/axcnzfq3b92acbskxsfcflnh5fclhz03-vcs2l-1.1.7-dist \
  /nix/store/44gi0rsi3fscnvyfl0dgzn1c6j49jiy4-flatpak-builder-1.4.10 \
  /nix/store/a6mfgc35wcmj87pkasjvkxr3m7niflax-nix-update-source-0.7.0-dist \
  /nix/store/yihks8f7ryv5agq0ilwfcnlng2zrz5qz-python3.14-breezy-3.3.21-dist \
  /nix/store/6gqqabb6s00xa5fajlbzi6lgf5sg66gw-python3.13-launchpadlib-2.1.0 \
  /nix/store/y458bv40h0czabz1c3vdkjms88j9v8rz-python3.14-check-manifest-0.51 \
  /nix/store/rq6r15g5zbjysi9klppb1bs5fwr5braj-python3.14-lazr-restfulclient-0.14.6 \
  /nix/store/kri5463mhkjvfk8iz74hgjw0c13102j5-python3.14-breezy-3.3.21-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0s3ifpn618gs6n7i3ascskj8fnxqc6yp-python3.13-breezy-3.3.21-dist \
  /nix/store/52k31b3az8ghgrsmg1mz6nhwyfgdq943-luarocks-packages-updater-0.0.1 \
  /nix/store/3fr02k37srp5l1dmkbnysrj7n981byja-python3.13-breezy-3.3.21 \
  /nix/store/rsw6jbncaawf3nq8cghk1sp12p8vm06y-flatpak-builder-1.4.10-man \
  /nix/store/78spmg8ficnhnzg0543dc6p38shmk06s-python3.13-check-manifest-0.51-dist \
  /nix/store/0afjxhkf4wa97jbkj9752hh5g9p514w7-vcs2l-1.1.7 \
  /nix/store/i1q0yz96dv1sm0w73nrqby3ksnwsxkm8-nix-update-source-0.7.0-dist \
  /nix/store/yjdlsa3sa0zm6zwyrm66xprbj0fpmi6i-flatpak-builder-1.4.10 \
  /nix/store/iqfqnf5cf0fg59kysldcq0z8mvb1l8nk-python3.13-lazr-restfulclient-0.14.6 \
  /nix/store/lrlwn11rsv2c5pxix18n7pg7y8h1i33d-python3.13-lazr-uri-4.0.0-dist \
  /nix/store/7knycvskf1hy6rvkhflqlk3cxp80ncp4-flatpak-builder-1.4.10-doc \
  /nix/store/6l5bas60x4srw2569zwg2x5cyqsq4qd2-python3.14-breezy-3.3.21-dist \
  /nix/store/rzwmy1brdm6jmnhq8llx4kkzmqy9khnq-vcs2l-1.1.7-dist \
  /nix/store/fxs12vfg8xn4ayy9f5ymfijqa0kfwzj0-devpi-client-7.2.1 \
  /nix/store/3fihd3alcq07bz1b2rg4ahhq7fw41yq6-nix-prefetch-bzr-26.11 \
  /nix/store/xszv3j9d090n2fjzrpbagl7nfj4b74fa-python3.14-launchpadlib-2.1.0-dist \
  /nix/store/72d8cbiqkm3y7jyzm78a96z0iri6pz10-python3.14-wadllib-2.1.0-dist \
  /nix/store/9zav8ijrhmwxksvz107sp99gdyvlvpia-nix-prefetch-scripts \
  /nix/store/ysh4z4d6g6q8vndic8lc3i6n4d7jjgbm-python3.14-lazr-uri-4.0.0-dist \
  /nix/store/4fy3a2g9f8ib1hqafrlvca5c43960gw1-hydra-0-unstable-2026-10-08-doc \
  /nix/store/5qn4ddca1y3f88qa7s0x8zl6wnm23vkc-python3.13-wadllib-2.1.0-dist \
  /nix/store/whm1x6jhqnifzhrfwkqb65sb2va3wi2n-python3.14-wadllib-2.1.0 \
  /nix/store/bpzfi9frfbl82zs2ihpypn2bki7qk7hm-python3.14-check-manifest-0.51 \
  /nix/store/qscx7q1spxs1khhvxan4ak9106ayj8vh-python3.14-lazr-restfulclient-0.14.6-dist \
  /nix/store/9bm5h87xqn53mjii0r5jmwlxk2cbpcld-nix-update-source-0.7.0 \
  /nix/store/vw3bs9dr4jhj8jy2bwjijg21rvj6dwzi-python3.14-breezy-3.3.21 \
  /nix/store/w9gmm0ba7zz2dgyil7lkj28rmfq74iyz-luarocks-packages-updater-0.0.1-dist \
  /nix/store/5zlb70ic43zf314y8y0agbfy5rxcb2dz-python3.13-launchpadlib-2.1.0-dist \
  /nix/store/nnm5p05z8wl5dfrgmlybm4n63dv0cll2-python3.13-launchpadlib-2.1.0 \
  /nix/store/29ah2av4h5pqcsn4ijbr1nhp615j67yy-devpi-client-7.2.1-dist \
  /nix/store/azj34qh155hhinylf8lz10wa8akl9n61-flatpak-builder-1.4.10-installedTests \
  /nix/store/q74dapycqrn3ffdn8vn7lmj4dx297bv1-python3.14-lazr-uri-4.0.0 \
  /nix/store/7185capkggi65d28pirgyiwhc30xngk5-python3.14-breezy-3.3.21-dist \
  /nix/store/4jngm3pnn5k1r65i0s3ll2y0q81npixh-python3.14-lazr-restfulclient-0.14.6 \
  /nix/store/9332zr8qh4iqpmsaslz9hcn3sl2g31ck-cabal2nix-2.21.3 \
  /nix/store/nzdl3fjmr6cqhxv1n54m2ii15aiszc0s-python3.13-lazr-restfulclient-0.14.6-dist \
  /nix/store/49pbcry00swwqslaz5m92ls4l43n6jkq-hydra-0-unstable-2026-10-08 \
  /nix/store/lywzk0gwsxjk7l2dz8c3jh9bcyda7q4f-python3.13-check-manifest-0.51 \
  /nix/store/99mp8f1j6dx7s4wcvfc6fwprx3y0xq3w-python3.14-launchpadlib-2.1.0 \
  /nix/store/65jx9sbhd6cspqkjq9plzhcx881a1arb-python3.14-breezy-3.3.21 \
  /nix/store/92h6h3b4bgg5rvqlgdrbz30234d8mv4y-python3.14-check-manifest-0.51-dist \
  /nix/store/9izjrm65z8h4pvqrsh872jn84iaq2v96-python3.13-wadllib-2.1.0 \
  /nix/store/y0pwpm5hi2py35i8h8189mcsw3d2pvm6-silver-platter-0.8.4 \
  /nix/store/lgj1wkkprbsvv5474kjcrz391j1ikarn-python3.13-lazr-uri-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/73c4i1w4ap5hpn08zhw8k5am3zy9vdhr-python3.13-check-manifest-0.51-dist \
  /nix/store/nypnbi11szwc7crlx4brhrwsa2sf7n9g-python3.14-breezy-3.3.21 \
  /nix/store/46ilirik8gb86459m42165aw3ipmygn3-python3.14-breezy-3.3.21-dist \
  /nix/store/af1rgrl5mcnp6w3cqpcff8kp1jfghz49-python3.13-breezy-3.3.21-dist \
  /nix/store/r6yvrm2bak9sdym7f1gcci4d3w85k67v-python3.13-launchpadlib-2.1.0 \
  /nix/store/ya5z26kxv22p8dr0693jk0yaqpjpxxi0-python3.14-wadllib-2.1.0-dist \
  /nix/store/r545xgdb8p3rznpr159zdd4mpd5kbqkg-python3.13-lazr-restfulclient-0.14.6-dist \
  /nix/store/ivj5rxz61r0xxlv9vkzwqy2inndnvq2r-python3.13-lazr-uri-4.0.0 \
  /nix/store/z1sr0asins394yr3kda6x40fqm08b990-python3.14-lazr-uri-4.0.0-dist \
  /nix/store/xgl3np2wa8cqfxh30ibvrsv5hpzfb1yc-python3.13-lazr-uri-4.0.0-dist \
  /nix/store/xvpwf2p4fyskc1920dz12rkfa02czj20-python3.14-breezy-3.3.21 \
  /nix/store/pjj0vq758mrmrx8qh48yggl9gsrzmmsw-python3.14-breezy-3.3.21-dist \
  /nix/store/cdfwk3d20jh5nhh7dyq4ymng8l1b286h-python3.13-breezy-3.3.21 \
  /nix/store/xn2kwpwabfwq8x7jqvr680k3xi2xipac-devpi-client-7.2.1 \
  /nix/store/a7pdp13kn54iz4vbbqdsas9r039dyzi0-vcs2l-1.1.7 \
  /nix/store/67rq3kd5fkg31wb73yx40jhjygf7ja4q-vcs2l-1.1.7-dist \
  /nix/store/0apsz2kyw2vqqdwvf7xq8blslkcpyard-python3.14-lazr-restfulclient-0.14.6-dist \
  /nix/store/fcj8dmk3r7y71sb0cr3ahhxwgq82r9qg-luarocks-packages-updater-0.0.1-dist \
  /nix/store/6n6jf11ldwqg0gbf3f63bjy9y1k8bhbp-python3.14-wadllib-2.1.0 \
  /nix/store/5a8g8qxzly3g61khb95fbiq1gn475hmv-python3.14-check-manifest-0.51 \
  /nix/store/yp0gykan5h8a9sycpc751ynzhcm5610f-luarocks-packages-updater-0.0.1 \
  /nix/store/i400mnkxzd1vdlz0yigqbl894yjj1g2p-python3.13-check-manifest-0.51 \
  /nix/store/w3xirjh97rm69qwj2z6362385n2c59rs-nix-prefetch-scripts \
  /nix/store/x6m93v7zj9lb7vk9k20hkva3gx2x33gr-nix-update-source-0.7.0-dist \
  /nix/store/c164cdr1pk1mpdvvbhcga7a0asp63v4a-nix-prefetch-bzr-26.11 \
  /nix/store/g2kmj9q1l441k43yf2cw055cwqqh20hz-python3.14-check-manifest-0.51-dist \
  /nix/store/rq17zvz58zcgjdch1gm05z01g3kx9niw-devpi-client-7.2.1-dist \
  /nix/store/95rxghn8sj9rmg9drwjv6c26f73nbick-python3.13-launchpadlib-2.1.0-dist \
  /nix/store/ll4dkphdas2b73jnbz0nlpamdxvq1i4w-python3.13-wadllib-2.1.0 \
  /nix/store/ilnzhk1rs842hax49fbi5m164lv6pj4n-python3.14-launchpadlib-2.1.0-dist \
  /nix/store/kwsfzmzw2gbsy30mpjc1b9gkqxwlnk1v-python3.13-lazr-restfulclient-0.14.6 \
  /nix/store/halpv5613534824v6jlz6587w7gqbrjm-nix-update-source-0.7.0 \
  /nix/store/4bvg7jbxjaqns3q1p7j9vkgyi0xvpz89-python3.13-wadllib-2.1.0-dist \
  /nix/store/5aq0y8b1cga6fmrycfw06kllc5fi7rrs-python3.14-launchpadlib-2.1.0 \
  /nix/store/mx798rgyzk7cbh7f8kw76226xlf61h38-python3.14-lazr-restfulclient-0.14.6 \
  /nix/store/3c2frap8m6r4ap0kvjbd69bmxn3szcv1-python3.14-lazr-uri-4.0.0 \
  /nix/store/ysa4vkm8qz2kmwzica2sxb5myaycls8m-cabal2nix-2.21.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.silver-platter
- python313Packages.silver-platter

  :white_check_mark: 23 packages built:

- devpi-client
- breezy
- cabal2nix
- flatpak-builder
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- luarocks-packages-updater
- hydra
- python313Packages.launchpadlib
- python313Packages.lazr-restfulclient
- python313Packages.lazr-uri
- python313Packages.breezy
- python313Packages.wadllib
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.launchpadlib
- python314Packages.lazr-restfulclient
- python314Packages.lazr-uri
- python313Packages.check-manifest
- python314Packages.wadllib
- vcs2l
- silver-platter

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 23 packages built:

- breezy
- devpi-client
- cabal2nix
- flatpak-builder
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- luarocks-packages-updater
- hydra
- python313Packages.launchpadlib
- python313Packages.lazr-restfulclient
- python313Packages.lazr-uri
- python313Packages.breezy
- python313Packages.wadllib
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.launchpadlib
- python314Packages.lazr-restfulclient
- python314Packages.lazr-uri
- python314Packages.wadllib
- silver-platter
- vcs2l
- python313Packages.check-manifest

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter
- silver-platter

  :white_check_mark: 20 packages built:

- breezy
- cabal2nix
- devpi-client
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.launchpadlib
- python313Packages.lazr-restfulclient
- python313Packages.lazr-uri
- python313Packages.wadllib
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.launchpadlib
- python314Packages.lazr-restfulclient
- python314Packages.lazr-uri
- python314Packages.wadllib
- vcs2l
