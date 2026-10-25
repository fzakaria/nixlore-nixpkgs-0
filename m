From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacemaker: 3.0.1 -> 3.0.3
Date: Sun, 25 Oct 2026 05:55:05 +0000
Message-ID: <529695.c6394129193@nixpkgs.nixlore.dev>
In-Reply-To: <529695@nixpkgs.nixlore.dev>
References: <529695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529695#issuecomment-6394129193
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 529695`
Commit: [`9b0df2ff107befcf7dcdb3703b5398ed7a827aa2`](https://github.com/NixOS/nixpkgs/commit/9b0df2ff107befcf7dcdb3703b5398ed7a827aa2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b0df2ff107befcf7dcdb3703b5398ed7a827aa2..pull/529695/head))
Merge: [`188db753f3ec403e7a3f967c340856f5ee918f24`](https://github.com/NixOS/nixpkgs/commit/188db753f3ec403e7a3f967c340856f5ee918f24)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40162592223/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bp2z3yny8zz6md51w88hdnmyzzwhjdgh-mgmt-1.1.0 \
  /nix/store/bjhvixgy1vqlpnipcj9yjnavn5f6h880-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/nipxqffbpz3qrwjnq56cqxjjyis5s0ja-python3.13-libvirt-python-12.8.0 \
  /nix/store/j9w66qda23f1r5cbxhi1p35pvqljdcjr-diffoscope-334-dist \
  /nix/store/g200v6xjwqd65wz6j39jqbpi98gbnbi9-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/iczgrmhxi5lfn67362d2pw9d22md5mik-kraft-0.12.16 \
  /nix/store/vqz8p5k3whl0ichjwycknbnwg31d6q4v-diffoscope-334 \
  /nix/store/fiq05f575rrkm4j8c4yga64hvk9zddc9-xen-4.22.0-boot \
  /nix/store/ji1y5kz3jjgq7zvbqsmjy5dmckbyycm8-libvirt-glib-5.0.0-devdoc \
  /nix/store/c49vlxd2p29db45qragc6n8yq1v5d549-xen-4.22.0-ocaml \
  /nix/store/h5k4q2111pgn9igi8kdjn61gl1hnbca6-diffoscope-334-man \
  /nix/store/93g9d19f2bmy6dqpwdzj5apcc6lsgd50-minikube-1.38.1 \
  /nix/store/yx20f43gx33hn3irw9c9m4mpv4y76pyb-xen-4.22.0-doc \
  /nix/store/f4hlgbbv7sqyvfv7lf7w0p83bgylhfxj-libvirt-glib-5.0.0 \
  /nix/store/6cpdmqywjz38yzyldjx5dbm1090pjxdz-libguestfs-1.56.2-guestfsd \
  /nix/store/yqz0b4knavpcry7as9q3zad1pfsv52wr-xen-4.22.0-man \
  /nix/store/35p92m3nh1f2a53a2vgq91h5sj61rnhz-vagrant-2.4.9 \
  /nix/store/pia11k1gb0g7qbxb0wc2w02gp1rp72qp-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/4bjhvzknmpxd1kf0bn7ygp50irbgfyqc-xen-4.22.0-man \
  /nix/store/vmfgki5w6ywv4kj7zrlcfbs5rh0lsl3x-collectd-5.12.0 \
  /nix/store/r91rcjx7qgn35xssm1lqkzni4ra5si0w-qemu-xen-11.1.2 \
  /nix/store/ap3knchipsx75q81a7ssah33yxffpq68-field-monitor-51.0 \
  /nix/store/52jsr72ai24kq016qkgglq04q5d4v9kz-libvmi-0.14.0-unstable-2026-01-04-lib \
  /nix/store/mx3jx25xs8il2bi002v24kjl1f243n1f-libvirt-dbus-1.4.1 \
  /nix/store/6xi0frqfwswb8fkfd3xbfhfdvkgjnwg3-ocaml-libvirt-0.6.1.5 \
  /nix/store/01xcsivxdspnkl3hk6d263dxqv0lfsva-gnome-boxes-50.0 \
  /nix/store/md0z4wpsyifwgl801wmcd9a0q0vi1gwx-xen-4.22.0 \
  /nix/store/da5inb0vms2sq5ig0ywgywdgqn4sjcya-qemu-xen-11.1.2-doc \
  /nix/store/0mrd417s34nidczp1pi8kc5wvmwkh6gn-pacemaker-3.0.3-man \
  /nix/store/425wzlsxy8r0bhhbz9v7i5w65nkpz4nr-fdroidserver-2.4.5-unstable-2026-06-11 \
  /nix/store/0r5587hnfs2a81s5pqm16gnvp6ipxr4w-libguestfs-1.56.2 \
  /nix/store/z5cpmxlirg0fyc89bflnjv6rd52f8lnx-virtnbdbackup-2.53-dist \
  /nix/store/6q3p18vjqkfkyigjc7m1aqcy061p0wla-appvm-0.6 \
  /nix/store/njvvl0hyz1p7nbhkm39n7hmh7h7i71sf-drbd-9.34.0 \
  /nix/store/ixckja4s5hzf0ybmdks9rpslc8a2ha9k-libvirt-12.8.0 \
  /nix/store/vgzglyav68ymav3n3bkgzqhxc2xhz6al-libvirt-glib-5.0.0-dev \
  /nix/store/wll34aahv8id1dglmapxzjwjq0rhvjjh-xen-4.22.0-boot \
  /nix/store/lpg0rpfs77x453p6vzg4nf9drj6amz7d-libguestfs-1.56.2-guestfsd \
  /nix/store/jms9wz72p5fs7hjn46yik5nnmpijli2z-qemu-xen-11.1.2-ga \
  /nix/store/fwfb3ypxvbv90x1q52ah52qskkq9mm7i-librenms-26.9.1.1 \
  /nix/store/dlal6qs6zziv1yy8620aghy1znrjycay-xen-guest-agent-0.4.0-unstable-2024-05-31 \
  /nix/store/88hcv896bv4mpp2h57y849ch8qljj9bh-libvmi-0.14.0-unstable-2026-01-04-dev \
  /nix/store/8swp4krsd6acx8zg200fsdrnvqq6pvp5-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/kk6mjqdmi2x4dmjy5n7vq4rlggihy78d-xen-4.22.0-doc \
  /nix/store/hadishj1c1rw3kyayj5kqz48vi9dyky2-xen-4.22.0 \
  /nix/store/x17j6kqsi07afr0y7vsr349n0s5rlmkv-xen-4.22.0-ocaml \
  /nix/store/fvzag7kmcpaqp2vnsyy9fa8222gvif29-python3.14-libvirt-python-12.8.0 \
  /nix/store/yqgd3kjizx6a0z6gscfjz7n00nswill1-libvirt-dbus-1.4.1-man \
  /nix/store/7mdhm2vvv1n1i5w357cwhncadcyksy5n-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/8r8hj489f40vvz58km12icw89ykzn390-virtnbdbackup-2.53 \
  /nix/store/cviky6460i35a7vc59g1mfya1ipy6y5h-virt-v2v-2.8.1 \
  /nix/store/6h2g0bnqbl7m96rzz1i2fha5g8r2xcvp-pacemaker-3.0.3 \
  /nix/store/c44qfzfb00rgmjhgxf7ycb2z4r80bhk2-ocf-resource-agents \
  /nix/store/59grn2lq2cm0qs0nmisdvl0dcwczc75n-qemu-xen-11.1.2-debug \
  /nix/store/w9lqaqz0m7rp1ggf3wxkimlw1ly295l2-xen-4.22.0-dev \
  /nix/store/i8fav3wh090xwsvim08jnv6frgjm21af-xen-4.22.0-dev \
  /nix/store/nlvl3wm2rjajb806mjl5mc57l026nfkz-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/q5mwjxnbh4jdmmryh668hyng1crn3zya-fdroidserver-2.4.5-unstable-2026-06-11-dist \
  /nix/store/pn085nkxmjrn2zk2n69nic3hrqlqs82b-libguestfs-1.56.2 \
  /nix/store/z9mkc0fipcwkrgm5s83a4svp4yani26m-virt-top-1.1.2 \
  /nix/store/i04aqk188kxj2az3xh2fsp172c4pcvmc-libvmi-0.14.0-unstable-2026-01-04 \
  /nix/store/bpylgkaj16hc2cl8h8dl6as4d6cb3c78-podman-bootc-0.1.2 \
  /nix/store/dgim9y4ajj3z6amq6dpih8am411agnal-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/9xmg6jng38yyk0sfjnq6frbrgg6nyj7r-virt-manager-5.1.0 \
  /nix/store/3hpcl5m3l480g1srdi7gly9lj8iyk8hy-virt-viewer-11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f8j4jnp2ch1zq5xihx7s6ywlyz14bpx5-pacemaker-3.0.3-man \
  /nix/store/mihziznvcabdgc1cspg782wzgjy8ysdi-pacemaker-3.0.3 \
  /nix/store/d8ccjsqrvfphqc68lhr59b57954dgw0a-drbd-9.34.0 \
  /nix/store/vs1wxh8n4fz79bfpr9a2qa9znqrwh8pb-ocf-resource-agents
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- rubyPackages_3_3.ruby-libvirt

  :white_check_mark: 37 packages built:

- appvm
- drbd
- collectd
- fdroidserver
- field-monitor
- kraft
- gnome-boxes
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- ocf-resource-agents
- pacemaker
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- librenms
- virt-manager
- virt-top
- vagrant
- virt-viewer
- virtnbdbackup
- xen-guest-agent
- virt-v2v
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ocf-resource-agents
- drbd
- pacemaker
