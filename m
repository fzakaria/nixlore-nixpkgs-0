From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: 0.14.3 -> 0.15.1
Date: Fri, 23 Oct 2026 17:39:40 +0000
Message-ID: <546846.c6371006516@nixpkgs.nixlore.dev>
In-Reply-To: <546846@nixpkgs.nixlore.dev>
References: <546846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546846#issuecomment-6371006516
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 546846`
Commit: [`516b441dc16619c08c6291bef2cacbd7d7667064`](https://github.com/NixOS/nixpkgs/commit/516b441dc16619c08c6291bef2cacbd7d7667064) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/516b441dc16619c08c6291bef2cacbd7d7667064..pull/546846/head))
Merge: [`7828f6749ef5c472826d5572e32284e0a4489fd6`](https://github.com/NixOS/nixpkgs/commit/7828f6749ef5c472826d5572e32284e0a4489fd6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39990305114/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l96vkil7dcn03wrdm6gn8zjhxqi85sgv-mgmt-1.1.0 \
  /nix/store/xcix0vs3m42h4kqhlm48jnxkfmlxsjcd-xsos-0.7.33 \
  /nix/store/5d9h8d805vbfv4n0hfrgc1vsbb28fshh-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/rys3i1qc310r3zd69ixl55430h2vzk84-python3.13-libvirt-python-12.8.0 \
  /nix/store/ljnrrq5kfx11xasrzf0pk1pf3zaq0jgi-diffoscope-334-dist \
  /nix/store/8y8m7rmy6dgki4rkpv7y2kqqjc000jy9-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/79kfbqwwc8jn3baiq2c2b6m8xcilmgyj-kraft-0.12.16 \
  /nix/store/5zqxyhygfqgv93y9h509viqc298inxz8-diffoscope-334 \
  /nix/store/jwc2l4w5myn4girb631yxghihw96mpb4-xen-4.22.0-boot \
  /nix/store/wc9ia7h181jkab286x51cij8x10b186g-libvirt-glib-5.0.0-devdoc \
  /nix/store/gyslghs77xw48rnxff9ppz7y00a1wl3m-xen-4.22.0-ocaml \
  /nix/store/3kawz35g79fnsil63dr5dzr2kvyw3jd7-diffoscope-334-man \
  /nix/store/35qvnfalxlwi49r3jfzaxj7ia164abap-minikube-1.38.1 \
  /nix/store/9096jkkg8d3mjraab00yg2vkb5mrcwhm-xen-4.22.0-doc \
  /nix/store/phsx3bscbbx5h4xkdyx884sz6vy1xw44-python3.14-blivet-3.13.2-dist \
  /nix/store/r8ddqv7zxqa1i381gqhxncbf10rxz537-libvirt-glib-5.0.0 \
  /nix/store/995whcfkj8wz1bqdm1dr7s817wi53c6w-blivet-gui-2.6.0 \
  /nix/store/4kp41sfmmi2sn0mwmcxngx3r5gml0mb5-libguestfs-1.56.2-guestfsd \
  /nix/store/hhvlx4kqm7piz2042cfi86kx9qy3zqwq-xen-4.22.0-man \
  /nix/store/y2baqyw7cdrlfh9p8f5i44fcfsk0fnwf-vagrant-2.4.9 \
  /nix/store/niffc170p0h14vbb1sawcncixia7yrwg-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/x4pz94vp1azmys32f4afz9mg812cqrxv-xen-4.22.0-man \
  /nix/store/klx6hnk2s025s5ksr3pfnljd7h0x4ka5-collectd-5.12.0 \
  /nix/store/g3x15b5sl0pjapvjjf34f8djgx6yrd8w-python3.13-blivet-3.13.2-dist \
  /nix/store/a6rlk0hb83qn80zmlm011r1nkhscz19l-blivet-gui-2.6.0-dist \
  /nix/store/hram5izkcmzjs9vb1y18nar8ckibdpsv-qemu-xen-11.1.2 \
  /nix/store/9rwkrr0qrz5v9s14g2byncvck2pdm6bn-field-monitor-51.0 \
  /nix/store/mklpx0yai3ra5vgky869fb517khgrzzr-libvmi-0.14.0-unstable-2026-01-04-lib \
  /nix/store/llz4cj9lrmfzn8ppwn19x61s8z26q18n-libvirt-dbus-1.4.1 \
  /nix/store/p7pyzi19b4zi2px8az28bn732jm1sffk-ocaml-libvirt-0.6.1.5 \
  /nix/store/jxnz7vdbagwf74kiakl8x4rgaigvx1kl-gnome-boxes-50.0 \
  /nix/store/ifkk9v3lgh0wz2nzfaczssarxrw0z3s1-xen-4.22.0 \
  /nix/store/6s82rsvp9z91bsj63z2vnzb2jpvxppll-qemu-xen-11.1.2-doc \
  /nix/store/66ngiw9ykfakfa9kprxs0iqbzqx6z1q1-multipath-tools-0.15.1 \
  /nix/store/jgcqfpybf1rhplsdyib3m2lprd18lh7x-libguestfs-1.56.2 \
  /nix/store/42ppiglqqdg0izz9wm1i3x7xmz2d0rsm-virtnbdbackup-2.53-dist \
  /nix/store/fmyvggb14aldz0v7l1sacrn740cmlhrl-appvm-0.6 \
  /nix/store/rhbhckgq7rcisdj7xpam0papj97kj7kd-pmbootstrap-3.12.1 \
  /nix/store/8qssgbzigd7n8rmr414i7r2pp5ira6p6-libvirt-12.8.0 \
  /nix/store/i2kgrsmmj4r41xcgcg9dkm0ybpvy0bkv-ocaml5.5.1-oxenstored-25.3.0-doc \
  /nix/store/zzkiw4377x0pm28rdzwla3jzpqkfrk8b-libvirt-glib-5.0.0-dev \
  /nix/store/gl7k6dx0gcczp7yiq7bp883n0z6163mc-xen-4.22.0-boot \
  /nix/store/84azbrcrwh0prx7yf8whcb65hggq91hl-libguestfs-1.56.2-guestfsd \
  /nix/store/icg0qz1578ak0b8bh8y23qsn265vriwb-qemu-xen-11.1.2-ga \
  /nix/store/7m898rwnc1fycqhs97cvmana8ndndcj4-librenms-26.9.1.1 \
  /nix/store/vi41lnzgaq02bys9bxagb4w989m9sn2b-xen-guest-agent-0.4.0-unstable-2024-05-31 \
  /nix/store/5xzjxqj8b3lvkqjmnr2nvm1lvd04bwyg-libvmi-0.14.0-unstable-2026-01-04-dev \
  /nix/store/nxgj3g3v6sam3l8ac2qclkhhafq0v5p9-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/r6mzln01zwcr4q0pzkycf9s7a36wdqb9-xen-4.22.0-doc \
  /nix/store/rmdl6ryy1v9ligp8b2y7kc76vzxw2100-xen-4.22.0 \
  /nix/store/bkx3nnpmz050fqydpwymksx9arzxc6iw-xen-4.22.0-ocaml \
  /nix/store/rd8g6h4f25nyyvx7zv20w28yc7lh379n-python3.14-libvirt-python-12.8.0 \
  /nix/store/4h518ixsylajyvpw2qrj0dq8dr5b3ipj-libvirt-dbus-1.4.1-man \
  /nix/store/hsci3bmvhnii18sfiw1szq662n2pcgfg-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/yq5nyjag20b09cydnpp6jycg891pbvx8-virtnbdbackup-2.53 \
  /nix/store/la5ihpj5y3nki4w97iriambxa9gx8qga-virt-v2v-2.8.1 \
  /nix/store/1wp5irwm14d63shj55ydi9rkb73qj9zv-ocaml5.5.1-oxenstored-25.3.0 \
  /nix/store/awywri3az27vwz1i6jfxy7zcbn2j5njk-qemu-xen-11.1.2-debug \
  /nix/store/mcsibck2dimp9caak5b8lx03i7i148kd-python3.13-blivet-3.13.2 \
  /nix/store/3j174hjfpidiyghf6xl3lsdqhgckb3cp-xen-4.22.0-dev \
  /nix/store/vmakhl1y98fz2vwa8wwxk6a8jiiahn1j-xen-4.22.0-dev \
  /nix/store/ssdc1gyxzc5gc5c9n0fiknfvcs5rbjj6-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/1w7096vmc79wzc3iar2z11ss0k6zhi1i-pmbootstrap-3.12.1-dist \
  /nix/store/qhmdrpn312hdmxz0vbnngvq94bj6xg3w-libguestfs-1.56.2 \
  /nix/store/py9w1ghf852q61r1flqbg5191zj0pl1s-virt-top-1.1.2 \
  /nix/store/b9955g7d840vzxr4kpjp9d8zszkbimz0-libvmi-0.14.0-unstable-2026-01-04 \
  /nix/store/a6rf5y688s9wpd99ykh5wzjxs7h5f8hc-podman-bootc-0.1.2 \
  /nix/store/mifcgb5cpgzcj46i7bdq657gy14a9y4c-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/3s1jag42145qrnl8x1ga72jgb5fzhf8q-virt-manager-5.1.0 \
  /nix/store/ckrykcbsjq6say5zfsh0n7haclzprnb0-virt-viewer-11.0 \
  /nix/store/7mgn00l0zc5n8b69x1dig52w2ncvbr99-python3.14-blivet-3.13.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3bv1vwzsj4rmj1iqwlmnycsap957dlc9-pmbootstrap-3.12.1 \
  /nix/store/p4a5wxzzix65awq3nqkanimx10mbrzfi-pmbootstrap-3.12.1-dist \
  /nix/store/xyi9xn5ir4d13xlf226i3j7ccjf645f3-multipath-tools-0.15.1
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- rubyPackages_3_3.ruby-libvirt

  :white_check_mark: 40 packages built:

- blivet-gui
- appvm
- collectd
- gnome-boxes
- kraft
- field-monitor
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- multipath-tools
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- pmbootstrap
- librenms
- prometheus-libvirt-exporter
- podman-bootc
- python313Packages.guestfs
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.blivet
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- python313Packages.blivet
- vagrant
- virt-top
- virt-manager
- virt-viewer
- virt-v2v
- xen-guest-agent
- virtnbdbackup
- xsos
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- multipath-tools
- pmbootstrap

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
