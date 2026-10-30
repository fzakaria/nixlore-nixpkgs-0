From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 4.0.2 -> 4.0.4
Date: Fri, 30 Oct 2026 19:52:30 +0000
Message-ID: <467914.c6532176813@nixpkgs.nixlore.dev>
In-Reply-To: <467914@nixpkgs.nixlore.dev>
References: <467914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467914#issuecomment-6532176813
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 467914 --eval local`
Commit: [`00d74851c1c2f3f0aa64d66841f2f657f976bb2d`](https://github.com/NixOS/nixpkgs/commit/00d74851c1c2f3f0aa64d66841f2f657f976bb2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00d74851c1c2f3f0aa64d66841f2f657f976bb2d..pull/467914/head))
Merge: [`9e7e434924ba8c3ec8598505e9971ba50ea90ea9`](https://github.com/NixOS/nixpkgs/commit/9e7e434924ba8c3ec8598505e9971ba50ea90ea9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41114904561/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91wrz9hpqdi00pl9sjrln8mrcxxny1fw-fwupd-efi-1.9 \
  /nix/store/w30qbd04hjm4prb1fr3427lnw3a2kzrh-switchboard-plug-about-8.2.3 \
  /nix/store/pdhsc1df3sjg7vd7ivqwcajsdzbaqc1p-gnu-efi-4.0.4 \
  /nix/store/3s8iwibjg4g0qzvy0i67099iqgx8skf2-switchboard-plug-keyboard-8.1.1 \
  /nix/store/giiqnylkd9acw6h6wf8vrln9ya4hi8dm-discover-6.8.2-devtools \
  /nix/store/ngp3ih4c50xr7vbhkba0rncsy79vr93g-gnome-software-50.3 \
  /nix/store/2znz74rjzyi1jndgknami7gipb4ywdsb-wingpanel-quick-settings-1.4.0 \
  /nix/store/lkk0vhal18w2raa650maij0vv1cf7w9k-elementary-onboarding-8.1.0 \
  /nix/store/rklzn3zijzix2jfphz3jkdp2j69zic1s-switchboard-with-plugs-8.0.3 \
  /nix/store/3hg8kpzn9fcqi894njcw30d0s6xfmbzv-fwupd-efi-signed-1.9 \
  /nix/store/rii1mg4jpkc1zb7jd49jldryix5r8b6f-gnome-firmware-49.0 \
  /nix/store/16j6q40n9rhm1fh8hicvliha1p5rsgwl-fwupd-2.1.9-debug \
  /nix/store/frl2xfvkpf4dcam6x91j5pn6fs3cznkd-fwupd-2.1.9-installedTests \
  /nix/store/n1l4f68ygj1bxznhsi3ckg128rgkgsln-wingpanel-applications-menu-8.0.4 \
  /nix/store/mnl6ya7jzx3j2kjry8mq7fjflm8n27x9-wingpanel-indicator-power-8.0.2 \
  /nix/store/82fc4i1ivr4rkzha6n3nhcp51nyx7lnj-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/hw07bbwmbd6n9daf02sgz3lrmad2iw6n-switchboard-plug-pantheon-shell-8.3.0 \
  /nix/store/q9dkrdlbvh4pzdh9838zp72rss0ll72z-sbsigntool-0.9.5 \
  /nix/store/jn1cvgj0sf7i40f23aydc8vgpzlgwf8d-refind-0.14.2 \
  /nix/store/yvjzhqshcpbw8ii0snkl7sy9m1xmq0iv-fwupd-2.1.9 \
  /nix/store/0akzlyf8cmar00fmvg9yrvlx146j6nqk-switchboard-plug-security-privacy-8.0.2 \
  /nix/store/k14cvpjm0vbd147q176n99ljk7r6kyhd-efitools-1.9.2 \
  /nix/store/ikicjm3s74i7f9d4r34a1dgkxmflgzdb-discover-6.8.2-dev \
  /nix/store/y73agzv48hc3g22c02klw43xl4bg3y60-switchboard-plug-power-8.1.0 \
  /nix/store/qacawlwclqa2d065rka0bkf6dqwma77l-refind-0.14.2-man \
  /nix/store/ab5892zigsyd6p9fck7140k4njx8ncdf-fwupd-2.1.9-dev \
  /nix/store/5gi8j32sy8v8dbszmlbvkxxnln5jq06c-discover-6.8.2 \
  /nix/store/jf3p8izd669ksjplaybmb0a33ak53k33-fwupd-2.1.9-devdoc \
  /nix/store/7r2nbs9ygcq00i1q31d0il2iznmfxg57-fwupd-2.1.9-lib \
  /nix/store/hnajcb16y5gkqjya4859xi25j0mzljxq-fwupd-2.1.9-man \
  /nix/store/rlsmma8gq0xcvf6qg9m90s8w2igvr16d-elementary-settings-daemon-8.5.0 \
  /nix/store/q8ak7wh13h2d4s2klzccfdkcbgbsyqvb-discover-6.8.2-debug \
  /nix/store/knrfqs8swvb6562mz255h95z9bmrbax6-wingpanel-with-indicators-8.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n4b4z3adg8mr72a6sdbrfjmhzyl35vnj-switchboard-plug-keyboard-8.1.1 \
  /nix/store/l9hbav1cq44i6wfvnd6nin4bn4p31sg5-discover-6.8.2-dev \
  /nix/store/q09czhas54d6dh1vz6qyf4j0d097fdfz-sbsigntool-0.9.5 \
  /nix/store/izv3pmhc1vqrqsjlgmpsrrm6g5l6ddp8-fwupd-2.1.9-devdoc \
  /nix/store/4kmj1i139mbl6kbl29n6fzj5hdpcriw6-fwupd-2.1.9-dev \
  /nix/store/vipdc4ij7l2j3dld6g72y2x1chrih00m-elementary-settings-daemon-8.5.0 \
  /nix/store/3dqv97jdfwbnhp72lp3slmcyx13z6m0s-discover-6.8.2 \
  /nix/store/2x0xz9q2pfddj6zwcaz0jd771ycgsh35-wingpanel-quick-settings-1.4.0 \
  /nix/store/009fkp1x7i5dhz6nz9a0pcinyvy23sfs-discover-6.8.2-devtools \
  /nix/store/3iqk17314xpxqxxvqkjlsj8hxlv8lkbf-fwupd-2.1.9-installedTests \
  /nix/store/c057mpa9r3g6qgrxmml2wx4s4n1cbgda-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/nh5j2n91vm1bn5c03za09cmfcvldn935-elementary-onboarding-8.1.0 \
  /nix/store/c2n3la2amml8d10i3vm6wb7xpc9ig7r2-switchboard-with-plugs-8.0.3 \
  /nix/store/3vf8j6y33m70qp1l53fgdxxmwa90jfyw-switchboard-plug-about-8.2.3 \
  /nix/store/6jli23m4jqc9jna849vn4380yd2lsjys-fwupd-2.1.9-man \
  /nix/store/shqpbs6qi5dlalvc1jklb8yg6caynn5i-wingpanel-indicator-power-8.0.2 \
  /nix/store/dddn0n3yvj8lw3am9s1nk3fyr1ypksvp-fwupd-2.1.9-debug \
  /nix/store/80x93mndhg8c5rf2z5d5pk3sd22gs5l1-fwupd-efi-1.9 \
  /nix/store/a1km7ci66wxi0j5n06xvnr43r7qp4x33-fwupd-2.1.9-lib \
  /nix/store/is2cvqqi2abrlkds3nibxg7vj9yrc6zn-gnome-firmware-49.0 \
  /nix/store/yp510q0h6p84yzg9y3gy52ngzrkxvb10-switchboard-plug-security-privacy-8.0.2 \
  /nix/store/dv7dna37ipsacnxi68579g2ndhxrhcz4-wingpanel-applications-menu-8.0.4 \
  /nix/store/9v90hglfgg9j2rghh1fb7mbjxqy3q8j5-fwupd-2.1.9 \
  /nix/store/ypcdhzpnjvsvplbb1vkki5cjl07lpz49-efitools-1.9.2 \
  /nix/store/7rcr56sbvmi7280nfnyw5276nff0gk21-wingpanel-with-indicators-8.0.4 \
  /nix/store/d2g9flrm8bhr88m5b94gqi4gwmg7sglm-gnu-efi-4.0.4 \
  /nix/store/h8mf350pw0idvhfdp8j61agvhkxzp60i-discover-6.8.2-debug \
  /nix/store/xphzysm4f1hl3mrpk7p5azflxd1wpavy-switchboard-plug-pantheon-shell-8.3.0 \
  /nix/store/zfbgvnr44d7d9m7sy9361zahi3nzpw82-switchboard-plug-power-8.1.0 \
  /nix/store/may706k30b725k7v6xaq8v6xakz4y5p9-fwupd-efi-signed-1.9 \
  /nix/store/gbb7jajklyd0k2151d19azwvs6b0y2w6-refind-0.14.2-man \
  /nix/store/zpkxdh6mfk3a0ija5ycfbw3vpvbnnakw-refind-0.14.2
```
---
### `x86_64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- guestfs-tools
- haskellPackages.batchd-libvirt
- haskellPackages.libvirt-hs
- htcondor
- libguestfs
- libguestfs-with-appliance
- python313Packages.guestfs
- python314Packages.guestfs
- virt-v2v
- vagrant
- diffoscope

  :x: 39 packages failed to build:

- bootiso
- collectd
- distrobuilder
- appvm
- gnome-boxes
- field-monitor
- ipxe
- impression
- kraft
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml-solo5 (ocamlPackages_latest.ocaml-solo5)
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- prometheus-libvirt-exporter
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- solo5
- syslinux
- podman-bootc
- unetbootin
- virt-manager
- virt-top
- virt-viewer
- wimlib
- woeusb
- xen-guest-agent
- virtnbdbackup

  :white_check_mark: 23 packages built:

- efitools
- fwupd
- fwupd-efi
- gnome-firmware
- gnu-efi
- gnome-software
- kdePackages.discover
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- refind
- sbsigntool
- testSignedPackages.fwupd-efi-signed

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- efitools
- fwupd-efi
- gnu-efi
- fwupd
- gnome-firmware
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- kdePackages.discover
- refind
- sbsigntool
- testSignedPackages.fwupd-efi-signed
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
