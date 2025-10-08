From: "AhuracMusic" <AhuracMusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zynaddsubfx
Date: Wed, 08 Oct 2025 07:49:40 +0000
Message-ID: <449806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449806
X-GitHub-Login: AhuracMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Package `zynaddsubfx` is included in my NixOS config via Home Manager this way :
```nix
{ pkgs, ... }: {
  home.packages = [ pkgs.zynaddsubfx ];
}
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building the system configuration...
these 264 derivations will be built:
  /nix/store/090z2czd4qi3vq22c594jr6kc6klbpzb-fish-4.1.1-fish-completions.drv
  /nix/store/ww4q5z9qnsjkly9ky32mph2pg8zvxzfz-fish_patched-completion-generator.drv
  /nix/store/09c1jndywm2vsld77v97w6bs6cm1102d-kimageformats-6.18.0_fish-completions.drv
  /nix/store/1a3agzi18k3bfr4x48gb6vz9jy3gq87x-jq-1.8.1-fish-completions.drv
  /nix/store/1q37k7xl6armb7az1hbn2dmbxzpfsig8-man-db-2.13.1-fish-completions.drv
  /nix/store/1xdjfahfxmin0clrbd650qsd071j1sjx-qpwgraph-0.9.6-fish-completions.drv
  /nix/store/22z07wl1wdqag7im1jy59g2ilfww474k-vital-1.5.5-fish-completions.drv
  /nix/store/4ns4js42jqjp9gsdpxnhx3wnrg6w6cmc-librewolf-143.0.3-1-fish-completions.drv
  /nix/store/6pf695ybgfa1jwh8lqq4ij18bh1vidpp-mosh-1.4.0-fish-completions.drv
  /nix/store/6wsmyfbvk928vvcf873yarllsdcb8m02-noto-fonts-color-emoji-2.051-fish-completions.drv
  /nix/store/82s5z3swgccrmkmrdp0jizjq09z8hr5i-rbw-1.14.1-fish-completions.drv
  /nix/store/83dfb5vrgf5bimvz26lw8dibfx1svlbh-mpv-with-scripts-0.40.0-fish-completions.drv
  /nix/store/85lhq1cz5dw5rcsvs0lqbd3kiw25ygm3-wl-clipboard-2.2.1-fish-completions.drv
  /nix/store/8iyzzsxlhfvdqdl28cf1m1nfa1s5qknw-kdeconnect-kde-25.08.1-fish-completions.drv
  /nix/store/8w8hwnjj201b9jhvy158g9i35qk1ysx5-sfizz-1.2.3-fish-completions.drv
  /nix/store/9glf6qx2sz3adp9app9fqgmsxhjc8k6y-plasma-integration-6.4.5-fish-completions.drv
  /nix/store/a2qhr1fxwcfy4wxaz78bj0phn3hw56vs-python3.13-deemix-3.6.6-fish-completions.drv
  /nix/store/b37cp0l7g63q88r16c533zmbaaipf6ga-ffmpeg-7.1.1-fish-completions.drv
  /nix/store/z944l2s14dig6fmwhxlf12605kmfhw94-heroic-2.18.1-bwrap.drv
  /nix/store/330dk2k65ahwsz1dfs6hwc1r4kqzjjp7-heroic-2.18.1.drv
  /nix/store/bx9qm8khaghsq0xj1hf7xnpmllhri55g-heroic-2.18.1-fish-completions.drv
  /nix/store/c184zhplpbwafqrsdsmqsp7ni18hhbhc-lsp-plugins-1.2.23-fish-completions.drv
  /nix/store/cb8yags25zwafin329xlvw5sk8snz61v-noto-fonts-2025.10.01-fish-completions.drv
  /nix/store/dis2k1x2x8gznd40flslz3iz72r48j19-unzip-6.0-fish-completions.drv
  /nix/store/dwfrm8l1ci9n42fdzidzbmd6ahkhns28-breeze-6.4.5-fish-completions.drv
  /nix/store/f2nap3wyfskcz88hjqcbwyvl6mg45pvq-breeze-6.4.5-fish-completions.drv
  /nix/store/wazkpkj0ikvjmywhikw9w9lb0cp0yd7j-prismlauncher-9.4.drv
  /nix/store/gns87zzcdam62j9z4drmg2pq1kczp5cq-prismlauncher-9.4-fish-completions.drv
  /nix/store/h3zyq1a0nc7pkw1qz6zbkj3a1993620j-ryubing-1.3.2-fish-completions.drv
  /nix/store/icynkwgnvyl50wa0yj7q0q5zjgg4ggkx-yabridge-5.1.1-fish-completions.drv
  /nix/store/n7jwgf50zjix1qbdkrjd515vd41nmrgb-zathura-with-plugins-0.5.12.drv
  /nix/store/iigilayri121y79ixkzhdm8hhll7m7m6-zathura-with-plugins-0.5.12-fish-completions.drv
  /nix/store/ik9b8n9daxizyk44y2li3dy7ynqc0zga-home-configuration-reference-manpage-fish-completions.drv
  /nix/store/hn5axfnkiw1774fngpq4ikz2x77hz8s9-zynaddsubfx-3.0.6.drv
  /nix/store/j8vsl01f54agxr9yx747ls6djw6qiin3-zynaddsubfx-3.0.6-fish-completions.drv
  /nix/store/jbcilkyq43r7fp835brfc0467xwkmg62-waypipe-0.10.4-fish-completions.drv
  /nix/store/jbvajndkidqq991iqn4hja7z4ky1g3hz-python3.13-deluge-gtk-2.2.0-fish-completions.drv
  /nix/store/kl6nbg8sg7g80z1cvcpw60508yh19hw7-kio-6.18.0-fish-completions.drv
  /nix/store/kxib3xlgdg230g25r9vms3hhqyalv2s7-sops-3.11.0-fish-completions.drv
  /nix/store/nbnwzrd17ss6nqf3lvgpfx4j78b16vqh-hm-session-vars.sh-fish-completions.drv
  /nix/store/ndg98qnv5r5qx6jx8l646kkymln0xbrd-godot-4.5-stable-fish-completions.drv
  /nix/store/nfw2rfqh6pjvypa3rrgy6fra7y22b58f-thunderbird-143.0.1-fish-completions.drv
  /nix/store/xh4dmjcs70hffxif6nxf55vh9r20xwiw-reaper-7.47.drv
  /nix/store/nwhwi9q6qvy9bmb0dw4m39c99d7hhx25-reaper-7.47-fish-completions.drv
  /nix/store/p530j7f6kpxyivd5w458aivhsw0sy9p8-vncserv-fish-completions.drv
  /nix/store/p6wllw78fy2vxgzl0axkgc006s7kf97i-zip-3.0-fish-completions.drv
  /nix/store/qgcycxw0zrqz5930flq5j991s28qwal6-yabridgectl-5.1.1-fish-completions.drv
  /nix/store/jydqj2y4d58glvqcd8q415pg8vv8rwhq-gtksourceview-4.8.4.drv
  /nix/store/wnqrgbxx7jgawgmql7gnbqp1kni24hn0-virt-manager-5.1.0.drv
  /nix/store/qxc6dyrv0qq3bx28rxgpgxh58cqbqjk3-virt-manager-5.1.0-fish-completions.drv
  /nix/store/qxqjmbg26z2r4hjfbj6nz9xz3vhz4z48-stylix-kde-theme-fish-completions.drv
  /nix/store/szwiqdgylkqz118bzfb3gvvz9xidr73q-moonlight-qt-6.1.0-fish-completions.drv
  /nix/store/rimngq8y98bjb4d5wg4l01vvvdn56qbk-libreoffice-24.8.7.2.drv
  /nix/store/npv8lqqns2iygnp5jxnzsrc2iqp1xghv-libreoffice-24.8.7.2-wrapped.drv
  /nix/store/xbxw0njdcy8zc60gxqbv3xn3xga36hgb-libreoffice-24.8.7.2-wrapped-fish-completions.drv
  /nix/store/xv3b60v27a25fjw869igm6ciwcvx689a-nerd-fonts-sauce-code-pro-3.4.0+2.042-fish-completions.drv
  /nix/store/z3gsk3jsqhw2k9jwrk57fz0gx7lkrhlz-systemsettings-6.4.5-fish-completions.drv
  /nix/store/z440lz589r2rzhbs6in4cn2lr43a1fsh-shared-mime-info-2.4-fish-completions.drv
  /nix/store/0bxp15mfwgs737fh6fskf4vbqri6bp8b-ahurac-fish-completions.drv
  /nix/store/57g4mdvdqrbljm4sq9aci371q3qhbnyi-security-wrapper-utempter-x86_64-unknown-linux-musl.drv
  /nix/store/djfk1yr3rfdslqfm8xdf74ma7p2hw0sn-security-wrapper-sunshine-x86_64-unknown-linux-musl.drv
  /nix/store/2ckz0g2kyxppjm8r6j9ra3lf9x6kyp1a-unit-script-suid-sgid-wrappers-start.drv
  /nix/store/0qdz89ffkxssr8xj9hdpgn6j94a80dlf-unit-suid-sgid-wrappers.service.drv
  /nix/store/10lk667xnznv7mw488ghxfcaqn5viq6r-plasma-integration-6.4.5_fish-completions.drv
  /nix/store/136v5p8s5d9b3rxiri3az2a7aixvxffx-kwin-x11-6.4.5_fish-completions.drv
  /nix/store/1q12lyry9n1229cdm237k6sxqlsrimbi-steam-run-fhsenv-rootfs.drv
  /nix/store/183j558llklcrw0hjs189mka5sw43kp8-steam-run-bwrap.drv
  /nix/store/249b8ynynwy72gh8a74hhqm96hmbnxsl-kwallet-pam-6.4.5_fish-completions.drv
  /nix/store/fa705dcjq7aqjfld9ca479gcg07j9nm8-graphics-drivers-32bit.drv
  /nix/store/kc4lk6d70ipx4djl5vaj47lgk3m7jxdc-graphics-driver.conf.drv
  /nix/store/s7p2idbhxqgljcsh18ql1gxl3q42qjpx-tmpfiles.d.drv
  /nix/store/25fwz96gzd0yci2gn4q3lnir9xrbcc0z-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/267cnw5k8aa0bk5n5dd83h9cqijkl4dd-krdp-6.4.5_fish-completions.drv
  /nix/store/28d3513f2v0shzjs9mlkh50h59d25gyy-libvirt-11.7.0_fish-completions.drv
  /nix/store/yyfbwhs2capxd4709ra6ypavp0lwy48g-steam-run.drv
  /nix/store/2d2022a7lyw7df371n7jly4x87kvjvjj-steam-run_fish-completions.drv
  /nix/store/2js7wsn2malppskg955l3ydkp0drrqw9-kio-fuse-5.1.0_fish-completions.drv
  /nix/store/2ng4wkq7b4zqaplvmii42dgmcjilz56i-kwrited-6.4.5_fish-completions.drv
  /nix/store/2vq5shn77x46gqyjbphmh7mf2fmvihz4-mosh-1.4.0_fish-completions.drv
  /nix/store/2ylf4mjf47rlh42x58n2lxki5wg1m4nl-kguiaddons-6.18.0_fish-completions.drv
  /nix/store/krzzbf0n8hgm6xzah43iarj5cpibnxav-home-manager-path.drv
  /nix/store/324mcgra76g9ry1y94q1f7s2bm6lvrif-user-environment.drv
  /nix/store/3gk3bhx2dp50gwsndzik5dsbma5kfiql-xwayland-24.1.8.drv
  /nix/store/3gvfj5kfwp3fydiy43nmwkfagcc92gzj-ananicy-cpp-1.1.1_fish-completions.drv
  /nix/store/3imgqfshh8b00sfp4yg8xv0h4kv7p00d-aurorae-6.4.5_fish-completions.drv
  /nix/store/3yfwr3zrza7xag2l3679s03hm4rkrb5w-kde.pam.drv
  /nix/store/41h4x4fcj7yrardss7q2yb2rasj4nlfg-solid-6.18.0_fish-completions.drv
  /nix/store/4c2fwc821dkri069mdw11fv8rgn6ndac-okular-25.08.1_fish-completions.drv
  /nix/store/4j38cg42hs6jbbq6kszhv6qfh8lgz0c8-pipewire-1.4.8_fish-completions.drv
  /nix/store/50q5rkg25z9lapy1qkg9qckvaxdmsjb1-git-2.51.0_fish-completions.drv
  /nix/store/56y25ak3g28nqjd1ixafz936njyw2xva-man-paths.drv
  /nix/store/5bznxp3b2a2zj7sl5j79v42svrw1pnda-breeze-6.4.5_fish-completions.drv
  /nix/store/5hi0l50c0z5zzig09yzkxsrhryk4zw67-breeze-6.4.5_fish-completions.drv
  /nix/store/rflm20s86vqfrk9jjjr0g56sfdzr60qi-man-cache.drv
  /nix/store/640h0whpnnwcdfkfrwhp7z18g22yj9cd-hm_.manpath.drv
  /nix/store/vfs1hwwnng8l0x6cjshhj1m1byc9j117-nixos-help.drv
  /nix/store/c7dwyh2vqfp3zmm8bl84inkcqliybrp1-nixos-help.drv
  /nix/store/clgds56c3kl4fd3wjpc502b958bbdddj-steam-1.0.0.84-fhsenv-rootfs.drv
  /nix/store/9v8i88mscmkjprfgbijqfzjshpmrrcmg-steam-1.0.0.84-bwrap.drv
  /nix/store/drcsa5zqj12ybs1kh19iarirlq3cswyr-steam-1.0.0.84.drv
  /nix/store/x20i70kdivrzfxbn6wg8knw52i5bqyb8-nixos-icons-0-unstable-2024-04-10.drv
  /nix/store/q8dj12bb6fm1vyhz8pp7sz7sshm4vfqn-system-path.drv
  /nix/store/jfbs8c9vdhnmfx210vfc92k6sd1b941d-dbus-1.drv
  /nix/store/67ymp2q9g72qlrv4sn96kzpxr9b8w4jh-X-Restart-Triggers-dbus.drv
  /nix/store/6p76ahim2xxlclp5scw8myfm3d53gnbc-rtkit-0.13_fish-completions.drv
  /nix/store/6rkzcy47ja6hkxiy21naqkv7gyhni13p-nixos-help_fish-completions.drv
  /nix/store/77s4z7mn231y5spfhfj1705gdpjvqlbv-plasma-desktop-6.4.5_fish-completions.drv
  /nix/store/7afyv90sf1dxv0mivd1ji9fy5r8wx8wg-desktops.drv
  /nix/store/7bmms7zfxqmmbx34lnxbla5n8c1qfcrn-baloo-6.18.0_fish-completions.drv
  /nix/store/7cm36wmb6210ln5x055b4zqq4hzl6r7q-unit-accounts-daemon.service.drv
  /nix/store/7zc07g5rl2rgs2g1i8ccdwpncxa5p2gh-plasma-systemmonitor-6.4.5_fish-completions.drv
  /nix/store/8784l0gm8asiwvfbixnyrd9zm7k6d120-file-5.45_fish-completions.drv
  /nix/store/8d4b7wi6n3fwqwzrw2xl65lglvxggw7h-baloo-widgets-25.08.1_fish-completions.drv
  /nix/store/8qkwbbrb4b9x4r06yjv07fbfks6qvkfy-kauth-6.18.0_fish-completions.drv
  /nix/store/8wxb5adzvmgs9c3d8j36sbyywgb1aym7-kdeconnect.service.drv
  /nix/store/93y9zjqvbl0q0zgip72f5n2kw7wcs9fs-plasma-nm-6.4.5_fish-completions.drv
  /nix/store/94szis3ikil93cchfc4jlzq4znfpvcv4-akonadi-25.08.1_fish-completions.drv
  /nix/store/9gli6idixid18avx9p3dni1zzhzidyhb-kscreen-6.4.5_fish-completions.drv
  /nix/store/9k26gh4lic06jfq9n8x8alcrq0yynskc-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/9ndnmsljy4s84qpq2z2vrmxn8smj4drw-plasma-pa-6.4.5_fish-completions.drv
  /nix/store/a3g9m7gjnxxbn6v2zw8sm6pmmslgrjz5-libkscreen-6.4.5_fish-completions.drv
  /nix/store/ab889nabrpayj9cx8dhlhl0xqf139rg8-unit-dbus.service.drv
  /nix/store/afhv0cvrkhris3njdcph48hc3gvnad1r-kpackage-6.18.0_fish-completions.drv
  /nix/store/afpnaqhplgljxklsxddq9x1zmfc30rgx-qemu-10.1.0_fish-completions.drv
  /nix/store/ah3f9am2xczn7mv0lgx7qqmf2wkzvxyb-xdg-desktop-portal-1.20.3_fish-completions.drv
  /nix/store/akl7vh5vjk7p2qc2w7b9x34x7hyib3z0-kwalletmanager-25.08.1_fish-completions.drv
  /nix/store/b1a3y57baz431fs2zra6mgyqzmj8ak4z-kservice-6.18.0_fish-completions.drv
  /nix/store/b24svg6cmv1lsan0jaa94vpfqxh4h9gp-cpupower-6.17_fish-completions.drv
  /nix/store/b3hhzsjwipp2liqp51vr66nvjv0zpgr3-modemmanager-1.24.0_fish-completions.drv
  /nix/store/b3q3863krvgj21qcy2a1dnpdqg8zrmzf-kde-cli-tools-6.4.5_fish-completions.drv
  /nix/store/b3xbip7v212jgyrmvl489yawr516nqm3-ffmpegthumbs-25.08.1_fish-completions.drv
  /nix/store/b44pzi154sm53k6jikdx9lchvphw2n27-nixos-version_fish-completions.drv
  /nix/store/bhqnihy4bb7n0x6x4b922l8qsjzcbwzn-xf86-input-libinput-1.5.0_fish-completions.drv
  /nix/store/bk2i55nsf7s726q62cl2zhmnc8xy966j-kdegraphics-thumbnailers-25.08.1_fish-completions.drv
  /nix/store/bvyvk6k9n2k52xky0yn6l2mgb7gl66xs-polkit-126_fish-completions.drv
  /nix/store/bw03gnwm3nh9c137q9y7pj0mvkz4ndcw-kdeplasma-addons-6.4.5_fish-completions.drv
  /nix/store/bwjs7gz4xvr2mdxf22k2gxlf48skdd5s-pv-1.9.34_fish-completions.drv
  /nix/store/c2dgpwhld5y6qxi9ykimbmx70k2kfrs8-steam-1.0.0.84_fish-completions.drv
  /nix/store/c7p1p66phx055xfphphp86dv2ppfrbby-nixos-icons-0-unstable-2024-04-10_fish-completions.drv
  /nix/store/c8wc6fc9z8l133fgbjhcgjm10y5aigjg-qtimageformats-6.9.2_fish-completions.drv
  /nix/store/dbxjxyhi85q10xyw0m85mny3hqg3iavj-reaper-sws-extension-2.14.0.3.drv
  /nix/store/g77n7qhdq9353gbl1cnzkhiwrbfs76p9-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/kc2wv4qhvampknk4d5q0lsz8yn5jms71-home-manager-files.drv
  /nix/store/c97w8hxzyp8554xzl4na9h8cp8rggqzm-home-manager-generation.drv
  /nix/store/cc3imhlmp97b799rzwyclslm2kygazzg-ensure-all-wrappers-paths-exist.drv
  /nix/store/l0485swarc56zbrxmdwvj1bfh8npqd6s-man-paths.drv
  /nix/store/ccjhlzxsqnhqry4x7zmkrrq9xlbln98f-man-cache.drv
  /nix/store/cdxcazyakicv6d5q373zvm88qgv5r1pa-libksysguard-6.4.5_fish-completions.drv
  /nix/store/ck8z094msj9sy4ish8ijjnjqg7awm9g0-qtwayland-6.9.2_fish-completions.drv
  /nix/store/crf5sca3x6579zvbyqk645fff8jy1v8a-plasma-activities-6.4.5_fish-completions.drv
  /nix/store/cs46wmib3rbivvnd5gmz2w93166pavcq-unit-home-manager-ahurac.service.drv
  /nix/store/d08f90s7k4hmd15lradr90dih88vfb7c-discover-6.4.5_fish-completions.drv
  /nix/store/d0d2b9b8cj6wbv1wa955hrn9vvild6p9-avahi-0.8_fish-completions.drv
  /nix/store/d4l2rkv3k6icx6qjxf5zfsx1yyxrhzjw-kde-gtk-config-6.4.5_fish-completions.drv
  /nix/store/dfl1v5ljnhzds5d14ps6d2dcb5jkbnpb-kded-6.18.0_fish-completions.drv
  /nix/store/djvcjdjy9fjzn83pfxi2j3xy836vzrab-qtsvg-6.9.2_fish-completions.drv
  /nix/store/dypc8kk5rc26rgm85y6zvzp675sx18hr-breeze-icons-6.18.0_fish-completions.drv
  /nix/store/f79pjn0xmjnlspnvan6n1h4dk982d6ca-kcmutils-6.18.0_fish-completions.drv
  /nix/store/fdy55iax7668mzkabqn3vn5ff7rkiycm-X11-fonts_fish-completions.drv
  /nix/store/fwaa9qydincavzzjw8lplrrp4nqdqlzx-xdg-utils-1.2.1_fish-completions.drv
  /nix/store/fyh9fchz8b3fifg8yhqyxlpma37whnrk-cryptsetup-2.8.1_fish-completions.drv
  /nix/store/g5h5himiyc5csxy848cjj3g7h6lsx43a-orca-48.6_fish-completions.drv
  /nix/store/gjkz0aq6anc09yn9vppq2ik0wv2z2g6w-polkit-126_fish-completions.drv
  /nix/store/gkwrp82qcpbj7s7izmmy01bi0dicaiyd-ark-25.08.1_fish-completions.drv
  /nix/store/gsphq0hjkqmblw0m05glpx1prhwbq09w-drkonqi-6.4.5_fish-completions.drv
  /nix/store/gvxlz0n8ssfda7wzfcy05aklw99jd23l-konsole-25.08.1_fish-completions.drv
  /nix/store/gxk8m22ny9ia0v5caxhkgq1djfclndgv-kdepim-runtime-25.08.1_fish-completions.drv
  /nix/store/h4vimaix8iyj4634n33ymsl7y69x31d1-plasma-integration-6.4.5_fish-completions.drv
  /nix/store/h9fsrslwgsjplqidh6wwkzj54i3l23cs-kwayland-integration-6.4.5_fish-completions.drv
  /nix/store/ha0aisj7c663y0wgy76d2kzydnw5aysd-plasma-browser-integration-6.4.5_fish-completions.drv
  /nix/store/hbwysck9ncj5jb6nvx8n8d34273z7f69-tree-2.2.1_fish-completions.drv
  /nix/store/hzc8mzkf29hgk1qwb1nx47xx72k0a9sl-ocean-sound-theme-6.4.5_fish-completions.drv
  /nix/store/i00fsfcv4j8pafg6gnna8r3wdnfxmcyp-ncdu-2.9.1_fish-completions.drv
  /nix/store/i2g9xi2rlvdib2dimdallx7fnpxddhid-plasma-workspace-wallpapers-6.4.5_fish-completions.drv
  /nix/store/i5gk2grdv912zzv0mmapywjl60742pmb-kate-25.08.1_fish-completions.drv
  /nix/store/icz84javx91zmhivmj01i3mq9dqz8a63-powerdevil-6.4.5_fish-completions.drv
  /nix/store/id75hakmzppmji1a285vsgp434n7ch8l-gwenview-25.08.1_fish-completions.drv
  /nix/store/isc9pj9asfagngxgncp282rmsdn8vg2y-power-profiles-daemon-0.30_fish-completions.drv
  /nix/store/iw7y4z9r28k0vdv1443kca6n25ia9il0-dolphin-plugins-25.08.1_fish-completions.drv
  /nix/store/jaxhaszs91f5aw8hfif6cvjy5bd9fwdv-kio-admin-25.08.1_fish-completions.drv
  /nix/store/jgagawvh4vvv82cqf18c6g44rn7z4cjc-man-pages-posix-2017a_fish-completions.drv
  /nix/store/jxlbksbss2wf8cf83gqfmmysz4fw6ss6-khelpcenter-25.08.1_fish-completions.drv
  /nix/store/jyzrx1cwk0dmwvmaja9qx7k3kpl8l18y-mtools-4.0.49_fish-completions.drv
  /nix/store/k891ar0ggw62gy6x5lyv0580lc4s0ws6-spectacle-6.4.5_fish-completions.drv
  /nix/store/kyv76cax1ngsl6npz082pwrwn9prhrwl-kio5-plugins-only_fish-completions.drv
  /nix/store/l382sn20dnd8vhi2s37a2yx3ckkwixny-polkit-kde-agent-1-6.4.5_fish-completions.drv
  /nix/store/l6rz9d0z3ic6spdc0nh4s1fb9am11wfp-frameworkintegration-6.18.0_fish-completions.drv
  /nix/store/ljsnfsipvj87fqqf6vznzhlwjmh6xrfm-plasma-workspace-6.4.5_fish-completions.drv
  /nix/store/lqf0ciisq8fv2h50fvkry757rqpxbxcl-accountsservice-23.13.9_fish-completions.drv
  /nix/store/lykaym1pc46vsri69ar3qls1zadj07ri-udisks-2.10.2_fish-completions.drv
  /nix/store/m0wq0x43cvkjp1wdb75z5vml1rbx057g-sunshine-2025.628.4510_fish-completions.drv
  /nix/store/m0zibi3j7df4bqyvag0qxkqz9sdfls3s-kde-inotify-survey-25.08.1_fish-completions.drv
  /nix/store/m1q8c740aqdzl8g2lmaki8vlc836k918-wpa_supplicant-2.11_fish-completions.drv
  /nix/store/m1qh60d98xp9nmlnrgd4bpbcjqr6mmaz-kmenuedit-6.4.5_fish-completions.drv
  /nix/store/mj7zsxflmbbc5fp0c64p5f54ly2f9yl2-kactivitymanagerd-6.4.5_fish-completions.drv
  /nix/store/n28njphp1s36b1ivlnyhdmxkyyzlnsgd-nmap-7.98_fish-completions.drv
  /nix/store/n4v3xpxz0h5zvy6n8gvzl5fkxbn0rzjy-android-tools-35.0.2_fish-completions.drv
  /nix/store/n54kxihbpms226zic33k8vphjydcr4h3-kwallet-6.18.0_fish-completions.drv
  /nix/store/nfhrhgqy6cx3p6pwfp69czj16pbm76l6-man-pages-6.15_fish-completions.drv
  /nix/store/nnlhhqjsv511rqcam465w3w2jbwpfwm1-upower-1.90.6_fish-completions.drv
  /nix/store/nsdpq5aqcbvwbsw9qg8ipvcjlspfxznh-flatpak-1.16.1_fish-completions.drv
  /nix/store/nvg36xqaa69waqwpj2g72r0j5akrg0ka-kio-6.18.0_fish-completions.drv
  /nix/store/p89m3ccplypg8rbdd3j1yyrqrq9ml4xh-kinfocenter-6.4.5_fish-completions.drv
  /nix/store/p90m36azz72zmnax0dp466pp7xky50c8-qttools-6.9.2_fish-completions.drv
  /nix/store/pac00gbam1zp2f7pha2inwgs02chlq6c-milou-6.4.5_fish-completions.drv
  /nix/store/pmpg9kcnzamlchlp37fxa60jssmsn80b-dolphin-25.08.1_fish-completions.drv
  /nix/store/pqzxyv1i2hmirw0w5b2js06jk8m9ih89-kcoreaddons-6.18.0_fish-completions.drv
  /nix/store/psq0gc1q6xc5ykd5w0bw811x73qaqjzs-ldns-1.8.4_fish-completions.drv
  /nix/store/pv84gn02mv8m30akybkl1941df03xdd2-wireplumber-0.5.11_fish-completions.drv
  /nix/store/q04nbpqnsr92hc2vj222b9qjdwhaxi5z-kscreenlocker-6.4.5_fish-completions.drv
  /nix/store/q09k54m08kbb738fs4ywdg66vy0fdays-breeze-gtk-6.4.5_fish-completions.drv
  /nix/store/qjx80j5236f2c8hxhf1ih547nqhirx1z-phonon-vlc-0.12.0_fish-completions.drv
  /nix/store/qp1wgayp37npc6c0mgrwyhqzgk6xkhjw-btrfs-progs-6.16_fish-completions.drv
  /nix/store/qpapajjvcn6gq0v6fyhq61al4my0z4zw-xdg-desktop-portal-gtk-1.15.3_fish-completions.drv
  /nix/store/qzas6xm3wzna9awj8frmh5nj8hy1xiys-rtcqs-0.6.2_fish-completions.drv
  /nix/store/qzh8w0fppfhbpxrwfi795nswggp4pnvq-flatpak-kcm-6.4.5_fish-completions.drv
  /nix/store/rkaxdsld4hdgmc1cp6f4n56s16ml5a60-ktexteditor-6.18.0_fish-completions.drv
  /nix/store/rsnw0n7hhllxbcj164q3zbq1y5pvlyfg-kwin-6.4.5_fish-completions.drv
  /nix/store/rwqmg9b6kkbya6qq29g4fmkcggklgks6-sddm-wrapped_fish-completions.drv
  /nix/store/s7njrs4vd8qyinfncgn1ynziznc2gr9f-nixos-manual-html_fish-completions.drv
  /nix/store/sf4kl8yjzic63ifk5wrggcj1z3l4i8v7-fallback-cursor-theme_fish-completions.drv
  /nix/store/sjsm1vqhnb3nk8h1wmmaim9y85fwgzii-nixos-configuration-reference-manpage_fish-completions.drv
  /nix/store/sm414973ahykg1yiadjgyhf8g0w73bnm-xdg-desktop-portal-kde-6.4.5_fish-completions.drv
  /nix/store/smkqnmg535jd523x6qbc3cbazm62p01v-qqc2-desktop-style-6.18.0_fish-completions.drv
  /nix/store/swmczgykn4179bnnj8j9sqy536nzinqg-libressl-4.1.0_fish-completions.drv
  /nix/store/swn26yqzkd67jzslm20qv4d297pz914c-qqc2-breeze-style-6.4.5_fish-completions.drv
  /nix/store/swva2cvi9qscjczp2x0qjn6490g65gqp-systemsettings-6.4.5_fish-completions.drv
  /nix/store/v9pdr00mvdk8kld3bl4rsg2fhs7lx4kg-elisa-25.08.1_fish-completions.drv
  /nix/store/vmrdc8amd5jwl0vi2nyyvn7d4kyk96gr-kiconthemes-6.18.0_fish-completions.drv
  /nix/store/vni0wrqv69hz15w1kwaf8f91gjvrq28j-networkmanager-1.52.1_fish-completions.drv
  /nix/store/w8fapp0rmlqcdr9awamj0dhd11qmcr0i-speech-dispatcher-0.12.1_fish-completions.drv
  /nix/store/wd25y3s7fisz0p61szvjqmc8a487nzk6-kunifiedpush-25.08.1_fish-completions.drv
  /nix/store/wj4gp0vdd48ggfrfs59hdqndmdw70hf9-kglobalacceld-6.4.5_fish-completions.drv
  /nix/store/x147xjv2z362qrs7599h7x5w0s76fhdr-xdg-user-dirs-0.18_fish-completions.drv
  /nix/store/x1i13p6rdw6q3hxl3qqap5qf40p9qs05-kfilemetadata-6.18.0_fish-completions.drv
  /nix/store/x97gpfk5ca2d5hza1l3shhd3issgsi61-waypipe-0.10.4_fish-completions.drv
  /nix/store/xn16hribjw4sgcdar7h115slxpvkj1jq-vim-9.1.1765_fish-completions.drv
  /nix/store/xz1jckc228x07szxz7mm72pkwddpg3ax-kio-extras-25.08.1_fish-completions.drv
  /nix/store/ydv65m6z5hxnasv40dwar9rf7wkdck84-ksystemstats-6.4.5_fish-completions.drv
  /nix/store/yhm6cams4ax3hr982fi9q2mrd4w44gb9-kio-extras-kf5-24.02.2_fish-completions.drv
  /nix/store/z3086kl3k918n9f35rjqb30b9cm64f7q-xwayland-24.1.8_fish-completions.drv
  /nix/store/z5fd6pp8gdxj4z04vkr3wcpj0jlipxhz-xwaylandvideobridge-0.4.0_fish-completions.drv
  /nix/store/z5lkbhf1xra6kmx9ni1kf5wv410acrra-dconf-0.40.0_fish-completions.drv
  /nix/store/zsj8wgks0zqvn3k09brx4m2d0l4vms28-libplasma-6.4.5_fish-completions.drv
  /nix/store/zvlf8ln1d3q2csz0wr2w4s74p6xylxx9-tmux-3.5a_fish-completions.drv
  /nix/store/dsb340zr9x3wxh8pjp5bj42pwcwr4icy-system_fish-completions.drv
  /nix/store/kbdv1fjf100pcgd49yz82dvmnqwgrb0d-set-environment.drv
  /nix/store/fixmc5jxnvxa0j76f285rr07sgdnd622-etc-profile.drv
  /nix/store/g1cf44hygbjnimbrn8vgka03sj44z9ks-etc-fish-nixos-env-preinit.fish.drv
  /nix/store/iycqblmascbaxw4ydwqs917ccwh8ynii-system-generators.drv
  /nix/store/xrnc86547brd9niqrd280vhxswlg9jk8-X-Restart-Triggers-polkit.drv
  /nix/store/xyakh7yz7h6fhvn51j4xkqdggmsxalsc-unit-polkit.service.drv
  /nix/store/kbadmw27lv9k1j30r7s9pcvpzpvcvp7w-system-units.drv
  /nix/store/m6cvpvmpli89qrrg0wy8gx0hp6bswnqn-unit-dbus.service.drv
  /nix/store/pjjgppx4i9rv4670m41w5f41gssnhivj-etc-pam-environment.drv
  /nix/store/ppqlmmn5jy6wbbwv9y59rvmqqiz9sb4p-user-units.drv
  /nix/store/qflb8f4r859rs73grj440c9llx9h8dvi-login.pam.drv
  /nix/store/s7rg5fkba7kgih7fb23vv99cxwg0ayzn-sddm.conf.drv
  /nix/store/v5wh24schx1zx2mzm9q9iz6fv8nd2ajy-etc-man_db.conf.drv
  /nix/store/wb0v1ngk9grk19fdiadl0nnxjpafp47b-user-generators.drv
  /nix/store/y17awhrzmyw68v7gaar4hfdks96kn6k7-system-shutdown.drv
  /nix/store/yikg0da75h2wahg2ry2qnyi9ypmacngz-etc-alsa-conf.d-49-pipewire-modules.conf.drv
  /nix/store/vldss5yxj74nl1wf36p4ysn5zr25jfc2-etc.drv
  /nix/store/x6xbqllqmh3g7p5sdg5n4wkgbn47wkcs-nixos-system-ahrc-pc-25.11.20251007.c9b6fb7.drv
these 248 paths will be fetched (600.67 MiB download, 2781.59 MiB unpacked):
  /nix/store/r5wwr7iasz19gwwjqkwlpdjnl4p8ysps-accounts-qt-1.17
  /nix/store/myxcaa19sw77fvs9qlnh9kwixv9kslya-akonadi-25.08.1
  /nix/store/3cay5vcvgrlh7h0q557pvf3i2ga57l3x-akonadi-calendar-25.08.1
  /nix/store/cxi6wya3l1jlrmqczfi176826vmrxpww-akonadi-contacts-25.08.1
  /nix/store/mp1n2qpxl3ynxxgz7p89pa82mvfa0562-akonadi-mime-25.08.1
  /nix/store/z94b69ps9nsaghldhlq4rsn63fmzf69h-akonadi-search-25.08.1
  /nix/store/ahk8m69zlqnha2k49rdywfgzcablrik1-appstream-1.0.4
  /nix/store/6yp5r28qvqfvnz27siysd2bxsy3gdygr-ark-25.08.1
  /nix/store/86izvbvyd9kqpv3wrr9s3wn5bmy565di-at-spi2-core-2.56.2
  /nix/store/fjxslxf60in38gwszsppn0iysk0hrfhm-aurorae-6.4.5
  /nix/store/0w4k9afnzj47c2rc37kjzdw73vp574nc-autoconf-2.72
  /nix/store/mjfg1qk0cwvxk2vbhs48sjbra810cpgc-avahi-0.8
  /nix/store/q31rwxq31qix2cnr7aff0ha2j66pwnpx-baloo-6.18.0
  /nix/store/lf71wr6rw0r5ib5dm77c7hwgd8fl0hli-baloo-widgets-25.08.1
  /nix/store/jpw7xjiipfiwgrqszr1hhpcs0vs1xd63-bluez-5.83
  /nix/store/2972cqy3ksppvfn76b69whh01k7hnf5j-breeze-6.4.5
  /nix/store/xhrh3i9k32m0mk9phgxvlxa0nrji130h-chromaprint-1.6.0
  /nix/store/ajknndhn8bwzpnc3q22441bam3ky2g71-cups-2.4.14-lib
  /nix/store/360cnyb9arqcww2jzb7axkinwfxak6si-curl-8.16.0-dev
  /nix/store/iqqlri8nldskifbp0pnnqyy8hcw15h5i-dbus-1.14.10-lib
  /nix/store/bw4j2ds7zna2n83cpndxwpxncn7d4gxm-discover-6.4.5
  /nix/store/r09742wzxjzlnhjpsllwkw5pmlib4p6c-dnsmasq-2.91
  /nix/store/51nckx73yjn75ppdiwbx221dn19g2cwd-dolphin-25.08.1
  /nix/store/xykx02nfaw82xcfrz7if6rsd33ayzci2-dolphin-plugins-25.08.1
  /nix/store/zm6wzq63xn07lxrmvhid3vv31v0vyjil-drkonqi-6.4.5
  /nix/store/86iwvrnrfs0xsygk79rd8jpwl18l4vqj-elisa-25.08.1
  /nix/store/lycwiijql9lf3xar56qfplhwnyk588v8-ffmpeg-headless-7.1.1-lib
  /nix/store/x2andmjfj3ddqmafbv5fvzdawn84lzl4-ffmpegthumbs-25.08.1
  /nix/store/6icrj3h577v6d8g16481s71xiz1y1kfk-flatpak-kcm-6.4.5
  /nix/store/apa8caqignkpqi0s0cnhsh7dl4cln75i-flite-2.2-lib
  /nix/store/v8ijz1li2y960q3p9xpkihnbqfahxjpf-fluidsynth-2.4.8
  /nix/store/w3297ll7azbd3gji71brka0lq1nvnrh1-frameworkintegration-6.18.0
  /nix/store/j9898mdc7l3r9c9bffbifsqzc2y8ilpl-gd-2.3.3
  /nix/store/95vnff97q1g6lpqxmfajqyf5smvq0b6z-grantleetheme-25.08.1
  /nix/store/mp0pcjawvhwysk44bwbwj23kr3bkf7zf-gssdp-1.6.4
  /nix/store/yfs5jb32s5sdc0vp0mq8n6k3p0wqwzf8-gst-plugins-bad-1.26.5
  /nix/store/pd1ljzg32sm2nxw6jl3450rgq4zik1s0-gst-plugins-base-1.26.5
  /nix/store/kwvwvdpblcr0d75i67g8c09rw6xzxq3c-gstreamer-1.26.5
  /nix/store/9n3i7dnvmfg7nk0yk8c18snyis065b6r-gtk+3-3.24.49
  /nix/store/bfb31zp9f1137w017ayxjbjk7mnlcrr4-gtk4-4.18.6
  /nix/store/f75cj23rads2qy82nmbfga3c387khcv2-gupnp-1.6.9
  /nix/store/bbpi1yrsb945ql7xiib0syxm0kad51qs-gupnp-igd-1.6.0
  /nix/store/c6llizi0k1hm8vvm7l7kaaji051z266p-gwenview-25.08.1
  /nix/store/5bhri41w8gi0vxjks062wrq0hxy9wccf-heroic-2.18.1-fhsenv-rootfs
  /nix/store/l14hlmxsz7l0bgspbqynw680m6rvvyhi-heroic-unwrapped-2.18.1
  /nix/store/z6yw2f0xayzycv670vbcw9xdmm39wy8i-imagemagick-7.1.2-5-dev
  /nix/store/fs4gl17izszc5q5k66b6yzqb5xrs4c9c-kaccounts-integration-25.08.1
  /nix/store/z3csdcfahyk95zviq8rb73087k34yqz3-kactivitymanagerd-6.4.5
  /nix/store/bswzw64mjqk1nk7f66f971bys8al8gzi-kate-25.08.1
  /nix/store/airwcnlfx17hk5ni1lvwicfriq6iw6gp-kauth-6.18.0
  /nix/store/j1br8y2mnk30189wy8lvy2vslswlqs6y-kbookmarks-6.18.0
  /nix/store/bryh61flkw7cpln289dyp19wiipj4xxi-kcalendarcore-6.18.0
  /nix/store/i278jyhydh9w89xr4p904dxzdx6zavb3-kcalutils-25.08.1
  /nix/store/3z1wzm030v1kcfm36mx3jd2n0izz24bq-kcmutils-6.18.0
  /nix/store/nld542r559shgwg2dkwysyjq4zf9llwi-kcolorscheme-6.18.0
  /nix/store/ij8j99v0xy7izyg6843ii7h4hz4b5mzr-kcompletion-6.18.0
  /nix/store/yjcp6ark1b9nw026c2v1289ivgkzm7vc-kconfig-6.18.0
  /nix/store/hkvbiz5b7bhl4m8mbdil1532dknrd6hy-kconfigwidgets-6.18.0
  /nix/store/n4ahr5hgy4bg58g3w1ma5cinzxwlhki8-kcontacts-6.18.0
  /nix/store/iraz4k66i76sbak264f26d59apf1c6c7-kcoreaddons-6.18.0
  /nix/store/nwx0r97byr6zybkiyw43q1abmfpfjl5r-kcrash-6.18.0
  /nix/store/r6i88dcr7xnl43b3d6r65790zz0jdimf-kdav-6.18.0
  /nix/store/jj4w8aj0akz95dgdazzg1k2dnadjhia6-kdbusaddons-6.18.0
  /nix/store/yjnczkr3lp1nd42frdjqdkgax0js3nn5-kde-cli-tools-6.4.5
  /nix/store/pmi0fznrvjxdc70wr869qwx737kwj3q8-kde-gtk-config-6.4.5
  /nix/store/9gi1a7fxsrm0dv2yp3hiraqkv0kn47xs-kde-inotify-survey-25.08.1
  /nix/store/d99lr42494wn9057yp5flzp71f5sn634-kdeclarative-6.18.0
  /nix/store/8l5k596ay6magmzgfw3gaj8af65i6s30-kdeconnect-kde-25.08.1
  /nix/store/fbb7qj2i5a3qaagssfdz454l4ri6czhl-kdecoration-6.4.5
  /nix/store/jyaj2g86a8k3127hfl42vrd023gpl4rr-kded-6.18.0
  /nix/store/6nmr7ls49xn95mxy0klpsz3z2wmrrj4g-kdegraphics-thumbnailers-25.08.1
  /nix/store/a2y5qf16ypdwbzldsrhwj79bh38xwiz2-kdepim-runtime-25.08.1
  /nix/store/093zzssn1aqfnk3mbm8zfv8w7582j13v-kdeplasma-addons-6.4.5
  /nix/store/hxxbwz65mzl699pzhbaksdyvrlzlsc7q-kdesu-6.18.0
  /nix/store/6mswpbk3d54b0nk4wh6s8pvmwswm78br-kdoctools-6.18.0
  /nix/store/hpa18l1c14db5mxy7y6xl4kg8d3nxx85-kfilemetadata-6.18.0
  /nix/store/rmdbggbsmm4jd92rkbgfpsqf1pz8pk5b-kglobalacceld-6.4.5
  /nix/store/i6hsaml54fn3z6zq1khj9psrgcj7zgif-kguiaddons-6.18.0
  /nix/store/9ax5j18d9f5cmhaiqs7lnwvh9i1xiq13-khelpcenter-25.08.1
  /nix/store/1gc2l0k6v0bxkwmi2wchrzyjcm32wpdj-kholidays-6.18.0
  /nix/store/iyi26wf8pzld2v9rkqarqwlii1csdn47-ki18n-6.18.0
  /nix/store/rp0fpasln9kbl9s7abyr9v585pmaq58k-kiconthemes-6.18.0
  /nix/store/pbl6hfbbfhdib6dc8rzik97jzr0lw378-kidentitymanagement-25.08.1
  /nix/store/y8i7x34yvk009h9dhgmbms47mnjv15j8-kidletime-6.18.0
  /nix/store/lxpy3nydssnwaq73b4grz6glv1pqwafm-kimap-25.08.1
  /nix/store/ihdhrm65ybn4qgfmb7pyw3f0fhjv0czl-kinfocenter-6.4.5
  /nix/store/izpb6i0fj0zzfy4axpsa95winagrm7zg-kio-6.18.0
  /nix/store/kbigyirjxlql2swyprxr3i06rz0b9rjc-kio-admin-25.08.1
  /nix/store/3xaqb0afzhcvkygjd7qcxx307m15xacq-kio-extras-25.08.1
  /nix/store/88azym26l7mzp18xvgwp1cc98ycrv5hj-kio-fuse-5.1.0
  /nix/store/25sqnahrj8y8rh8dbi1pwrmbqxpl3z4z-kirigami-6.18.0
  /nix/store/ls4y26sfcwa9n59jvkwxk4ik49wip483-kirigami-addons-1.9.0
  /nix/store/i8i0n1x10j3iw5g016lwvl1kif9h81if-kitemmodels-6.18.0
  /nix/store/sgblrq20qnz9dqw30k4iljlkilbl91nf-kjobwidgets-6.18.0
  /nix/store/63c5zcws5rjz8zjvf3qhj6168cqr9kav-kldap-25.08.1
  /nix/store/iyzss5kmk5r66wyr6dw1pl96qsghb93h-kmailtransport-25.08.1
  /nix/store/a3fdlp3lg0wr09x6brn9bnlz4w2l50vl-kmenuedit-6.4.5
  /nix/store/b24nlx17x3amy2b2q9z8qnxarbpsvj06-knewstuff-6.18.0
  /nix/store/l77ciq88y3cgzbw59i4jxw4q33lnr78h-knotifications-6.18.0
  /nix/store/7db2npi21d5wq1whmqzd5n1192772r9i-knotifyconfig-6.18.0
  /nix/store/nk62ry7kc0aphbn65lk6b4fk6wcl3fmj-konsole-25.08.1
  /nix/store/5vwdk2c0461m5q3i8x98ksmyv8sgjw1c-kpackage-6.18.0
  /nix/store/ja6qxcd7csz530vnawkng8qh6kpwsvms-kparts-6.18.0
  /nix/store/cbf598wxcpwiiz1xlkxlh85kijwjg73i-kpeople-6.18.0
  /nix/store/3d71g2h9n5vdz8d33j7k8zjs10swp2qy-kpimtextedit-25.08.1
  /nix/store/a34w8j6bw5cah6dwbyx3rj9762qky8my-kpipewire-6.4.5
  /nix/store/zn56jy80yfk9v69a9rsiwc76w4zww4nw-kpty-6.18.0
  /nix/store/c1mqwzca3xqbjbj1dg9a8j3vw2qjk3jm-kquickcharts-6.18.0
  /nix/store/8paa6qsi8r0w3wjq7s6n67192yza9x3a-krdp-6.4.5
  /nix/store/28g2s07gns8h1aw80ph8qfh3zi30n071-krunner-6.18.0
  /nix/store/2whv6sx6055zchfpq2k5101wwx2knbbz-kscreen-6.4.5
  /nix/store/2960j7qm8sbp45w19yk60fpq2zgha2sn-kscreenlocker-6.4.5
  /nix/store/2dkb1h3hlmyg4dsvaxbxi1i8v4ibmx6r-kservice-6.18.0
  /nix/store/99b8s83r1cxbrp94bagbhqpcxnzsza5y-ksmtp-25.08.1
  /nix/store/jip7z4cq9s4vmbd91qxa2ai0z9s12k8n-kstatusnotifieritem-6.18.0
  /nix/store/mvrjrl0xzca8fma8q4xkxpp9909y7kbn-ksvg-6.18.0
  /nix/store/nidb6vb9rwldfqixki10sqh9wzm2siq8-ksystemstats-6.4.5
  /nix/store/nb7apmrdzsnhk2f1hdqd88riibmy0ik5-ktextaddons-1.7.1
  /nix/store/7y608rfhdiacq6giwh1k98f4skwid2av-ktexteditor-6.18.0
  /nix/store/qd2vyjh5rncw2s9arlvagf70ijlk2q1j-ktexttemplate-6.18.0
  /nix/store/p0fx80yjyw4kj336xqssfr1cyi2329jd-ktextwidgets-6.18.0
  /nix/store/prfnn37i89a77dwz5js4rnkgn96cnrng-kunifiedpush-25.08.1
  /nix/store/8n2fdn0jnh5hwj5j64kjkvh6qp0ymig4-kunitconversion-6.18.0
  /nix/store/q5cy79zf0x0azp81697pyk3ky1r18lgd-kuserfeedback-6.18.0
  /nix/store/2lwghs6ib3gl3ms6r2dar7maybcb77y2-kwallet-6.18.0
  /nix/store/h3rrbg01m59521mmn0fk0vzxkxb8pv3h-kwallet-pam-6.4.5
  /nix/store/f6z4gy99d1lg5n8xrvj94s59yvg98770-kwalletmanager-25.08.1
  /nix/store/p1cxq6lllbql46hk3s7m7a6zhaxvggmc-kwayland-6.4.5
  /nix/store/lyxnqgkxa55s2yv75821j2h8cc0cpcyp-kwin-6.4.5
  /nix/store/n6y3gh3mhyjkgjdvdkrcd08612b6i92m-kwin-x11-6.4.5
  /nix/store/jzg62dgzk2cfg592fwjfdi3az4rll4kj-kwindowsystem-6.18.0
  /nix/store/jb4l7qjpl97n0jg0frb6d5wba3dr9yxy-kwrited-6.4.5
  /nix/store/1y840gx8m9gk10k7cs1vjrbs5wdyfj00-kxmlgui-6.18.0
  /nix/store/igdv48mfs3pf5lahqj4ssy5shcmpc4aj-layer-shell-qt-6.4.5
  /nix/store/sqzas0khhbqxmqh2w0glpjwzc3yr5i26-libadwaita-1.7.6
  /nix/store/ql21vb9fnb2ah3myic49c4rjpvj6lv5h-libao-1.2.2
  /nix/store/7p9kmwarwqjfns994lvh77nafz8b24xg-libavif-1.3.0
  /nix/store/pqkdpj9fd6ccish9ygvf4spkx55mhww9-libcamera-0.5.2
  /nix/store/cjvcrrblvhlrgqizgmq69lckl680i1jz-libcanberra-0.30
  /nix/store/l3jnfmd38d3rkfiafkwgc854ina10yfp-libdecor-0.2.3
  /nix/store/xvf13ddrrn4nqcza33dir72yjsak0ddm-libgphoto2-2.5.32
  /nix/store/q5a3agrlgr0gxigikl874l2v9yg83kha-libgravatar-25.08.1
  /nix/store/qxy6rj3v20xg80d1wjqvdrlnx0h9vxy7-libjack2-1.9.22
  /nix/store/7n883f123malsc0d3x5p6ajpqhfgdysc-libkdepim-25.08.1
  /nix/store/0ynbh4pqvrfwvw74d52xqca2i48cxbsl-libkgapi-25.08.1
  /nix/store/gisklhgiqc2nbdzzfirhkv4sshx65pm5-libkleo-25.08.1
  /nix/store/1mh8w54m18jxqyhhgz8yil78v1nrxhww-libkscreen-6.4.5
  /nix/store/94fgzq44nfnq3mp41n0y98v1spcakycb-libksysguard-6.4.5
  /nix/store/armn7qc32vjvzpars01xjg9m8haw39ph-libnice-0.1.22
  /nix/store/i7cr07b39pn2al6nl2wxmgzjinh3d032-libopenmpt-0.8.3
  /nix/store/bcz1qxakxhbcpyx7sfdk6dzkzcpw8c1b-libplasma-6.4.5
  /nix/store/hx6kwxl8fqh0ibhmcm005503wxs62p4x-libpulseaudio-17.0
  /nix/store/0dhr6f14r2g1pif01j972zpy2nkh9gl5-librsvg-2.61.1
  /nix/store/k8zyxg3w67j9ccmz3pzbzg1lbd6jxhcm-lilv-0.24.26
  /nix/store/hi5hqgvyy7k16cyj0pa5xqfvqp6gqx7a-lrdf-0.6.1
  /nix/store/xppyl3pbx2k7mdpa4y1x0y6i92lk3y2d-mariadb-connector-c-3.3.5-dev
  /nix/store/g0579w022c6prdpnkyg56wjh1ixwi2f4-mesa-25.2.4
  /nix/store/hq5lqwnjlw5f1d8861c9rc6xpkjwcn0v-messagelib-25.08.1
  /nix/store/sfah7xpzbkkb57gqfg77dkjcp1cdjv84-milou-6.4.5
  /nix/store/yqyhz0fx0rnnqmp102a0dx775i3a45qv-modemmanager-1.24.0
  /nix/store/3n9i43lzg3spisxvkil3sqwmbka8n9nk-moonlight-qt-6.1.0
  /nix/store/x566ym6fdmylai2nvdg1w6jic6p4s0a7-mpg123-1.33.2
  /nix/store/zxjb2qgs3irbc8w56kx5i9gic3cx6bwz-networkmanager-1.52.1
  /nix/store/h8brm2x07zkzsm9g7wys98q7cn6fs0qz-networkmanager-qt-6.18.0
  /nix/store/2n0xqih047y37jpxpzhaisgvcp63vxh4-okular-25.08.1
  /nix/store/6ba09aagw16b0in7lg744rs0yrapn2ml-openal-soft-1.24.3
  /nix/store/g04lksmn32nkr6iyhh1y08q8b5xr9jfk-phonon-4.12.0
  /nix/store/a44mjmcnn6kzichwiw6slyf6yyxr3lz0-phonon-vlc-0.12.0
  /nix/store/hqnqply0pp8mafck7z0mjyzxqqr7dcww-pimcommon-25.08.1
  /nix/store/ryhwyikfj4rvd257zrwc7hjjpm7s2pj5-pipewire-1.4.8
  /nix/store/l8jzai518hci6a28wfgizfhxkk98xggc-plasma-activities-6.4.5
  /nix/store/3lksafj19a2fgx0dcvrbyqgbgswrjwpm-plasma-activities-stats-6.4.5
  /nix/store/8y9grbdnj66gql2masb6p54523328c52-plasma-browser-integration-6.4.5
  /nix/store/9zr98fhz7npzvvw1x2csb9vxrsjplask-plasma-desktop-6.4.5
  /nix/store/a41fhrmj21ygqxdy5zcmsxkib9pbk2wa-plasma-integration-6.4.5
  /nix/store/frsrfhrybw28xr3hlkh5mpndc2k12jvp-plasma-nano-6.4.5
  /nix/store/w1skn5khxc8nxmc3y23r40nvypm0089k-plasma-nm-6.4.5
  /nix/store/ds485zqq9lp14qxpq11clbzw1laz8yks-plasma-pa-6.4.5
  /nix/store/342kkygil5ypf9naz693amww6linklzq-plasma-systemmonitor-6.4.5
  /nix/store/xsh698rv45vmf8y8mf5wl9pwx53hgkdh-plasma-workspace-6.4.5
  /nix/store/zlilldj6clxp5lf8sfbfp5l7b499xlkh-plasma5support-6.4.5
  /nix/store/ih3pfl1j3qr8v7101z2xrzq3w86gfndb-polkit-126
  /nix/store/jfir1rcj2irkyvdrdjqqsjaswaxz80fm-polkit-kde-agent-1-6.4.5
  /nix/store/iv40n11j8q0wq28aiz3f3432z773wn30-poppler-glib-25.07.0
  /nix/store/lf08311zkcps88fxk8sml6pbgf202agz-poppler-glib-25.07.0-dev
  /nix/store/c3w280qfp83kdv8hhl6v1ys142x0pixi-powerdevil-6.4.5
  /nix/store/94k23r412j8qphpyzsvl5l8yqak2pxdf-ppp-2.5.2
  /nix/store/08004k3fih9dvd270a3amn7cn9cdaha2-prismlauncher-unwrapped-9.4
  /nix/store/zgsibq9fwqr76vib11dp0x43aycynr7c-prison-6.18.0
  /nix/store/2pynbgpqrp4d51i7mxag98cilm69cdb3-purpose-6.18.0
  /nix/store/qz0ak50a2xlsjil40gxknviyayam1yb3-qca-2.3.10
  /nix/store/sl59lddgi2kq4f7ipg9sqsgfhbb9wz3h-qpwgraph-0.9.6
  /nix/store/qjjv10kw55qm0gsf1msgasx219p4144f-qqc2-breeze-style-6.4.5
  /nix/store/lbfqiwinwfb9ffcnxgphbmkbs2p8pnsh-qqc2-desktop-style-6.18.0
  /nix/store/1yfyy99qn8drih94cxpva659dcsm5rd1-qt5compat-6.9.2
  /nix/store/li1xriq6a22chmzw5g37ml3zqm908kgr-qtbase-6.9.2-dev
  /nix/store/9rjirwnzx9p6gafy8f22cmanihn3rkga-qtdeclarative-6.9.2-dev
  /nix/store/qadxcifqwimx07sfgwskbingwm8p8d1n-qtlanguageserver-6.9.2-dev
  /nix/store/nzyg7xjp6r8nxc5aw4i32n5zqy5aihcy-qtlocation-6.9.2
  /nix/store/4afix6b6w5hzszhknqb859aga224pk1g-qtmultimedia-6.9.2
  /nix/store/f6jrnw89vr92sv2sz61ldxs4fwbv04pw-qtpositioning-6.9.2
  /nix/store/v4152sm07x1sr3r20hqpcv3k3pgj8sa7-qtquick3d-6.9.2
  /nix/store/lighi7bg7zavg6x4sf6cgw84hxay9q3d-qtsensors-6.9.2
  /nix/store/bz58ya5h3sysand07kpl9kyd985473h1-qtshadertools-6.9.2-dev
  /nix/store/97h364zs3g4188dlmp13lpzm7g8ahpy0-qtspeech-6.9.2
  /nix/store/lqdd90zz7ih8d6cbgk321p1a0ymxkil7-qtsvg-6.9.2-dev
  /nix/store/1imxlklfysvnwvr7lzzscvmylfi1lxpi-qttools-6.9.2
  /nix/store/2g4020jb6k7i0zbrz940bvrhjki2b8w5-qtvirtualkeyboard-6.9.2
  /nix/store/mjbclbfwcqm06yq2461v24b1w4yzvmfy-qtwayland-6.9.2
  /nix/store/zcakajz3kgg4h7fwm0aj620z79mx3hwv-qtwayland-6.9.2-dev
  /nix/store/nq3217n5f40j8fpb8v2g0ijbczdw85q7-qtwayland-6.9.2-only-plugins-qml
  /nix/store/84r8bf884rq2n6gn72dcck93536nf3z8-qtwebchannel-6.9.2
  /nix/store/g80f4ldj6y460gd38k6crmzw51fdqvnk-qtwebengine-6.9.2
  /nix/store/j3d7xbcb1kgz2xjf4x1h4gcwl5ngz4l8-qtwebsockets-6.9.2
  /nix/store/3xcfi2bc82jpcv1ly9qxzphgp1q5szvc-qtwebview-6.9.2
  /nix/store/m02803mrfmz53qz3zqd99dd6d1fw4dxm-quazip-1.5
  /nix/store/sr8x2j23lzc8xr2g8zipgjyh2wdnh11b-roc-toolkit-0.4.0
  /nix/store/lscw7fsvqjy8xih2b0blgp6viw676r81-sane-backends-1.4.0
  /nix/store/ld8hiyd8cvd6nd20nxw6k7iwrhzyk79n-sddm-unwrapped-0.21.0
  /nix/store/3aa6sk5g0vds8xsvkp72cvg7mzqmf4mi-sddm-wrapped
  /nix/store/n3b4b4rd76gz2nl5npyghch5wb1r8dxp-sdl2-compat-2.32.56
  /nix/store/hsi90lc3wn1yw9ilgwfk8cfficks7qmv-sdl3-3.2.22-lib
  /nix/store/amfynclj1agynp7b690w5hn31sd7db9f-security-wrapper-ksgrd_network_helper-x86_64-unknown-linux-musl
  /nix/store/r64i3cv40gvrsim5nlh76akjvkf6jzas-security-wrapper-ksystemstats_intel_helper-x86_64-unknown-linux-musl
  /nix/store/q10faa0rzqsr6yz4lgz6p47qzxmnl4kr-security-wrapper-kwin_wayland-x86_64-unknown-linux-musl
  /nix/store/v4svn0wl0447z5k76r72hvgrlf9i5bm3-signond-8.61-unstable-2023-11-24
  /nix/store/6wmk9m3hhknlfhlfx14zhipc3vlg4a57-solid-6.18.0
  /nix/store/33dp40pww3dwsyrag858dh4ngrql4kbc-sonnet-6.18.0
  /nix/store/m6svflw6siczfigj0pc15m519a281xj7-sox-unstable-2021-05-09-lib
  /nix/store/270as4077wx183caz1s1hr1njimi43k5-spectacle-6.4.5
  /nix/store/ag1288fmr5b5kwdbx4151ic7cfsjnxql-syntax-highlighting-6.18.0
  /nix/store/c1xv4zy6y6q415xskxhcwkn0ldv935kr-systemd-257.9
  /nix/store/snnvc8rvzyd6cn9w1pd22xl4y23nmmnc-systemsettings-6.4.5
  /nix/store/1jfx0984b6sfvl19ddbvpgd9kklwqaaf-tinysparql-3.9.2
  /nix/store/w8srlpslb4nf5pqdicpmx8waga28k5pg-umu-launcher-1.2.9
  /nix/store/46d297jdjpafydgypc56fn2ykf8lfvm8-umu-launcher-1.2.9-bwrap
  /nix/store/kfzqy57fq0vq746lm44rgrb0nh2b6z8n-umu-launcher-1.2.9-fhsenv-rootfs
  /nix/store/hs741k0b9jfqabqqsqg312a870il5xn1-wine-wow-yabridge-9.21
  /nix/store/z08507rda3fly87d0gifcdw04zk5xmvq-wrap-qt6-apps-hook
  /nix/store/gpmx4329kzcfhhqap5bvqzxp6sqyin80-xdg-desktop-portal-kde-6.4.5
  /nix/store/z5wbawn91lc2621rlpwlrkis9xb3c0j0-xwaylandvideobridge-0.4.0
  /nix/store/zykypjsqbgz6k82xj4pa73lyilnlivqb-yabridge-5.1.1
  /nix/store/znjxzhrq6prgi7zslcymvvw7386mp7iv-yabridgectl-5.1.1
  /nix/store/13liqnycgkzp2afqca7h8zrskillsp6d-zathura-0.5.12-dev
  /nix/store/6axh0lfw1p6m42xpdn2dy8kc668c82zk-zenity-4.1.90
  /nix/store/va1710ygacplcfk947bvarhvwns9iymz-zxcvbn-c-2.5.tar.gz
  /nix/store/d5r4bpqvpjajpxcwaga2z6jv7m4lf4qy-zxing-cpp-2.2.1.tar.gz
  /nix/store/1f437zs31lby8a6jv229pc4xzkjig41v-zxing-cpp-2.3.0
copying path '/nix/store/iraz4k66i76sbak264f26d59apf1c6c7-kcoreaddons-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1imxlklfysvnwvr7lzzscvmylfi1lxpi-qttools-6.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mjbclbfwcqm06yq2461v24b1w4yzvmfy-qtwayland-6.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bryh61flkw7cpln289dyp19wiipj4xxi-kcalendarcore-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1gc2l0k6v0bxkwmi2wchrzyjcm32wpdj-kholidays-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iyi26wf8pzld2v9rkqarqwlii1csdn47-ki18n-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/25sqnahrj8y8rh8dbi1pwrmbqxpl3z4z-kirigami-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i8i0n1x10j3iw5g016lwvl1kif9h81if-kitemmodels-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c1mqwzca3xqbjbj1dg9a8j3vw2qjk3jm-kquickcharts-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qd2vyjh5rncw2s9arlvagf70ijlk2q1j-ktexttemplate-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q5cy79zf0x0azp81697pyk3ky1r18lgd-kuserfeedback-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h8brm2x07zkzsm9g7wys98q7cn6fs0qz-networkmanager-qt-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1yfyy99qn8drih94cxpva659dcsm5rd1-qt5compat-6.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/f6jrnw89vr92sv2sz61ldxs4fwbv04pw-qtpositioning-6.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/v4152sm07x1sr3r20hqpcv3k3pgj8sa7-qtquick3d-6.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lighi7bg7zavg6x4sf6cgw84hxay9q3d-qtsensors-6.9.2' from 'https://cache.nixos.org'...
building '/nix/store/vfs1hwwnng8l0x6cjshhj1m1byc9j117-nixos-help.drv'...
building '/nix/store/3gk3bhx2dp50gwsndzik5dsbma5kfiql-xwayland-24.1.8.drv'...
building '/nix/store/ww4q5z9qnsjkly9ky32mph2pg8zvxzfz-fish_patched-completion-generator.drv'...
building '/nix/store/xh4dmjcs70hffxif6nxf55vh9r20xwiw-reaper-7.47.drv'...
building '/nix/store/hn5axfnkiw1774fngpq4ikz2x77hz8s9-zynaddsubfx-3.0.6.drv'...
building '/nix/store/djfk1yr3rfdslqfm8xdf74ma7p2hw0sn-security-wrapper-sunshine-x86_64-unknown-linux-musl.drv'...
building '/nix/store/57g4mdvdqrbljm4sq9aci371q3qhbnyi-security-wrapper-utempter-x86_64-unknown-linux-musl.drv'...
building '/nix/store/b37cp0l7g63q88r16c533zmbaaipf6ga-ffmpeg-7.1.1-fish-completions.drv'...
building '/nix/store/090z2czd4qi3vq22c594jr6kc6klbpzb-fish-4.1.1-fish-completions.drv'...
building '/nix/store/ndg98qnv5r5qx6jx8l646kkymln0xbrd-godot-4.5-stable-fish-completions.drv'...
building '/nix/store/jydqj2y4d58glvqcd8q415pg8vv8rwhq-gtksourceview-4.8.4.drv'...
building '/nix/store/nbnwzrd17ss6nqf3lvgpfx4j78b16vqh-hm-session-vars.sh-fish-completions.drv'...
building '/nix/store/ik9b8n9daxizyk44y2li3dy7ynqc0zga-home-configuration-reference-manpage-fish-completions.drv'...
building '/nix/store/1a3agzi18k3bfr4x48gb6vz9jy3gq87x-jq-1.8.1-fish-completions.drv'...
building '/nix/store/4ns4js42jqjp9gsdpxnhx3wnrg6w6cmc-librewolf-143.0.3-1-fish-completions.drv'...
building '/nix/store/c184zhplpbwafqrsdsmqsp7ni18hhbhc-lsp-plugins-1.2.23-fish-completions.drv'...
copying path '/nix/store/0w4k9afnzj47c2rc37kjzdw73vp574nc-autoconf-2.72' from 'https://cache.nixos.org'...
copying path '/nix/store/iqqlri8nldskifbp0pnnqyy8hcw15h5i-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mp0pcjawvhwysk44bwbwj23kr3bkf7zf-gssdp-1.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/kwvwvdpblcr0d75i67g8c09rw6xzxq3c-gstreamer-1.26.5' from 'https://cache.nixos.org'...
copying path '/nix/store/360cnyb9arqcww2jzb7axkinwfxak6si-curl-8.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7p9kmwarwqjfns994lvh77nafz8b24xg-libavif-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0dhr6f14r2g1pif01j972zpy2nkh9gl5-librsvg-2.61.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k8zyxg3w67j9ccmz3pzbzg1lbd6jxhcm-lilv-0.24.26' from 'https://cache.nixos.org'...
copying path '/nix/store/hi5hqgvyy7k16cyj0pa5xqfvqp6gqx7a-lrdf-0.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ih3pfl1j3qr8v7101z2xrzq3w86gfndb-polkit-126' from 'https://cache.nixos.org'...
copying path '/nix/store/94k23r412j8qphpyzsvl5l8yqak2pxdf-ppp-2.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/iv40n11j8q0wq28aiz3f3432z773wn30-poppler-glib-25.07.0' from 'https://cache.nixos.org'...
copying path '/nix/store/li1xriq6a22chmzw5g37ml3zqm908kgr-qtbase-6.9.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2g4020jb6k7i0zbrz940bvrhjki2b8w5-qtvirtualkeyboard-6.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/g0579w022c6prdpnkyg56wjh1ixwi2f4-mesa-25.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/84r8bf884rq2n6gn72dcck93536nf3z8-qtwebchannel-6.9.2' from 'https://cache.nixos.org'...
building '/nix/store/1q37k7xl6armb7az1hbn2dmbxzpfsig8-man-db-2.13.1-fish-completions.drv'...
building '/nix/store/6pf695ybgfa1jwh8lqq4ij18bh1vidpp-mosh-1.4.0-fish-completions.drv'...
building '/nix/store/83dfb5vrgf5bimvz26lw8dibfx1svlbh-mpv-with-scripts-0.40.0-fish-completions.drv'...
error: builder for '/nix/store/hn5axfnkiw1774fngpq4ikz2x77hz8s9-zynaddsubfx-3.0.6.drv' failed with exit code 1;
       last 25 log lines:
       > Hunk #2 succeeded at 454 (offset -3 lines).
       > Hunk #3 succeeded at 561 (offset -3 lines).
       > patching file src/Misc/Bank.h
       > Hunk #1 succeeded at 97 (offset -1 lines).
       > patching file src/Misc/Config.cpp
       > patching file src/Misc/Util.cpp
       > patching file src/Misc/Util.h
       > patching file src/Params/PresetsStore.cpp
       > patching script interpreter paths in rtosc/test/test-port-checker.rb src/Tests/check-ports.rb
       > rtosc/test/test-port-checker.rb: interpreter directive changed from "#!/usr/bin/ruby" to "/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/bin/ruby"
       > src/Tests/check-ports.rb: interpreter directive changed from "#!/usr/bin/ruby" to "/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/bin/ruby"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mnwmnjqvfkja1hfxq6is1aq49q0266mv-zynaddsubfx-3.0.6-doc/share/doc/zynaddsubfx -DCMAKE_INSTALL_INFODIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6 -DGuiModule=zest -DZYN_DATADIR=/nix/store/ss3giqq2l0w19jsgn2lssl8c17fm34cx-zynaddsubfx-3.0.6/share/zynaddsubfx
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/hn5axfnkiw1774fngpq4ikz2x77hz8s9-zynaddsubfx-3.0.6.drv
copying path '/nix/store/nwx0r97byr6zybkiyw43q1abmfpfjl5r-kcrash-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fbb7qj2i5a3qaagssfdz454l4ri6czhl-kdecoration-6.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/y8i7x34yvk009h9dhgmbms47mnjv15j8-kidletime-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a34w8j6bw5cah6dwbyx3rj9762qky8my-kpipewire-6.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/zn56jy80yfk9v69a9rsiwc76w4zww4nw-kpty-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8n2fdn0jnh5hwj5j64kjkvh6qp0ymig4-kunitconversion-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p1cxq6lllbql46hk3s7m7a6zhaxvggmc-kwayland-6.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/jzg62dgzk2cfg592fwjfdi3az4rll4kj-kwindowsystem-6.18.0' from 'https://cache.nixos.org'...
copying path '/nix/store/igdv48mfs3pf5lahqj4ssy5shcmpc4aj-layer-shell-qt-6.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/qz0ak50a2xlsjil40gxknviyayam1yb3-qca-2.3.10' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/krzzbf0n8hgm6xzah43iarj5cpibnxav-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/56y25ak3g28nqjd1ixafz936njyw2xva-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8vsl01f54agxr9yx747ls6djw6qiin3-zynaddsubfx-3.0.6-fish-completions.drv' failed to build
copying path '/nix/store/mjfg1qk0cwvxk2vbhs48sjbra810cpgc-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/jpw7xjiipfiwgrqszr1hhpcs0vs1xd63-bluez-5.83' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/c97w8hxzyp8554xzl4na9h8cp8rggqzm-home-manager-generation.drv' failed to build
building '/nix/store/c7dwyh2vqfp3zmm8bl84inkcqliybrp1-nixos-help.drv'...
error: 1 dependencies of derivation '/nix/store/324mcgra76g9ry1y94q1f7s2bm6lvrif-user-environment.drv' failed to build
copying path '/nix/store/r09742wzxjzlnhjpsllwkw5pmlib4p6c-dnsmasq-2.91' from 'https://cache.nixos.org'...
copying path '/nix/store/z6yw2f0xayzycv670vbcw9xdmm39wy8i-imagemagick-7.1.2-5-dev' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/vldss5yxj74nl1wf36p4ysn5zr25jfc2-etc.drv' failed to build
copying path '/nix/store/qadxcifqwimx07sfgwskbingwm8p8d1n-qtlanguageserver-6.9.2-dev' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/x6xbqllqmh3g7p5sdg5n4wkgbn47wkcs-nixos-system-ahrc-pc-25.11.20251007.c9b6fb7.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."ahrc-pc".config.system.build.toplevel'' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@kira-bruneau

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449806
