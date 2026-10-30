From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numad: 0.5-unstable-2023-09-06 -> 0.5-unstable-2025-11-04
Date: Fri, 30 Oct 2026 20:21:10 +0000
Message-ID: <460109.c6532678387@nixpkgs.nixlore.dev>
In-Reply-To: <460109@nixpkgs.nixlore.dev>
References: <460109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460109#issuecomment-6532678387
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 460109 --eval local`
Commit: [`e5d60eb5e317f2d1a358456f775fc0260980b30a`](https://github.com/NixOS/nixpkgs/commit/e5d60eb5e317f2d1a358456f775fc0260980b30a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5d60eb5e317f2d1a358456f775fc0260980b30a..pull/460109/head))
Merge: [`835ea803e43da5890c9a0d6ca15271e7a38429b0`](https://github.com/NixOS/nixpkgs/commit/835ea803e43da5890c9a0d6ca15271e7a38429b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41118295945/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3aqdh7bwdmivzi7a9ffszavmsk01rijz-python3.13-libvirt-python-12.8.0 \
  /nix/store/6f0fvjqk940ig7h2mlvgmspvdpcf2a41-libvirt-12.8.0 \
  /nix/store/lv73camdh7wh60c90xdnyv2q7bl39mzl-libvirt-glib-5.0.0-dev \
  /nix/store/0ar9xfj9629rl3a7p3mwi1l394ng6mxw-minikube-1.38.1 \
  /nix/store/z9bgsvmcpj2jfrx5sayqv9g61lwli4ap-mgmt-1.1.0 \
  /nix/store/93j1vgvy8hpjxs46gjgz6vqg2gsaf81r-libvirt-dbus-1.4.1 \
  /nix/store/hznf7w30j9ays5xx7sdwn6c0kbrrz16i-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/zg6f06s1k3775xgmzi92ss5zz72mad9g-ocaml-libvirt-0.6.1.5 \
  /nix/store/mc3bjzj4r0zn829973fjxdkcw6pqap9c-libvmi-0.14.0-unstable-2026-01-04-lib \
  /nix/store/zl7q6qzpw4xlrds4njkk23kmcr1raahb-python3.14-libvirt-python-12.8.0 \
  /nix/store/iwl41dil82knys6pwachfcgx5gyksxdg-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/9aiqiy7a96546xwsrq34cbc5sycxh0lx-appvm-0.6 \
  /nix/store/5w4jl28jz46wmmg9wm4f2g47g66wvg90-librenms-26.9.1.1 \
  /nix/store/9rdh8v2m6jkr0dma06c9s4qx8n8jiw0z-virtnbdbackup-2.53-dist \
  /nix/store/w0yfajlq05dqhww9rsizxnf5yiga8kf2-libvmi-0.14.0-unstable-2026-01-04-dev \
  /nix/store/5861zma0ardn87hr0f58p1s5v8fr9zj3-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/988bli065mnfx5p4bp5zhc0axz4f7xmf-collectd-5.12.0 \
  /nix/store/8l5d945zm268gib0wzvla5zd95hncvj7-libvirt-glib-5.0.0 \
  /nix/store/jcnmwnmym4py8sx6yxrqvaw6wn6b5sga-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/ags1yi0yc6q2q07xhl778nbkflr51bs8-field-monitor-51.0 \
  /nix/store/jdypya4hfiy44zw7bfhv1yykxwcm3k6n-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/530h8ry0axghfcdsf2x8j5ccw8cgfv5p-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/sg49nrmfnbwq8kfkyk2n72wdgrjczrys-virt-top-1.1.2 \
  /nix/store/gdqwjlvwasw2xldh2j67dlxxd3cm83h6-libvirt-glib-5.0.0-devdoc \
  /nix/store/q5wszm3dzrdwi71vfp6pc5vda2xnwiqg-libvmi-0.14.0-unstable-2026-01-04 \
  /nix/store/zqqw3vqmsqmq6i61712l0c4k9645qhka-podman-bootc-0.1.2 \
  /nix/store/cgy1h0f9jzpdqnsc5f30bm3jw7sdih8z-virt-manager-5.1.0 \
  /nix/store/5f88g2mq8mprh1an9vbsc8507nd9547z-gnome-boxes-50.0 \
  /nix/store/xjdpisfy2j3bhlg5l8l9kppcj1n7f64w-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/ig5ggqpdchz7gmb22ljj69szlv39bydl-virt-viewer-11.0 \
  /nix/store/1w3x2pksqisf4vrp07v5k799lac57pxl-virtnbdbackup-2.53 \
  /nix/store/44zrl0nkcl0pbflvpmnlw3byr4wqbmwk-libvirt-dbus-1.4.1-man \
  /nix/store/j9vrp14b7qdr6w5x5bg6y4fys1m6zgwh-numad-0.5-unstable-2025-11-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/150xcsg1j0bx7b70pj1w8zfm8nc24csp-ocaml-libvirt-0.6.1.5 \
  /nix/store/cnh0xssyn9d0b3a82scml6d5zr94mmax-libvirt-dbus-1.4.1-man \
  /nix/store/7h22s6jnz3c4rq4irpvpbik88k3czcxj-libvirt-12.8.0 \
  /nix/store/v010qkd2382a5y05s7p9lbfjcg6ibsa7-python3.13-libvirt-python-12.8.0 \
  /nix/store/q1mvm0bhpqxyxh9fipi2q70x4dwnk10w-virt-manager-5.1.0 \
  /nix/store/hb0q8vilhllgy4pmd4vg1j9zpazzvpii-ruby3.4-ruby-libvirt-0.8.4 \
  /nix/store/rnc1lvpsqg3xvlck0gqbfmxxbq3qmxh1-python3.14-libvirt-python-12.8.0 \
  /nix/store/rnbjy3xrydb511y6jb7nf9kk0swg3yaa-podman-bootc-0.1.2 \
  /nix/store/1hpl3aaaf7z8m051v1ivdpwdv48f14pw-prometheus-libvirt-exporter-2.3.3 \
  /nix/store/w86br8r50hhg2mjv42v18qdlzqk7pl19-mgmt-1.1.0 \
  /nix/store/6mmcdi7zvdxd5rrj6p6imcjq9wsaqb2q-numad-0.5-unstable-2025-11-04 \
  /nix/store/7hchzz5vnzhnn52f1q49sndian5a9zmm-field-monitor-51.0 \
  /nix/store/k3q91zrmsz2nk0pwfkcfbwklip2gxg4f-librenms-26.9.1.1 \
  /nix/store/y5j7cn82sl2760cy3hp8mxmxbnaq5vlq-collectd-5.12.0 \
  /nix/store/xikxv6qzapc1qhygz0g3y71964w9symz-virt-viewer-11.0 \
  /nix/store/0rykw64zcjpvqhy36lnfh9zjkyrdvlwi-appvm-0.6 \
  /nix/store/vwsd1gin8y818lqddnd3n5hzgf0ihrx6-libvirt-dbus-1.4.1 \
  /nix/store/sapmfnvyyxnsg3h23gn10328kl28069v-gnome-boxes-50.0 \
  /nix/store/cw25jxgsl0az39q5zhw62vdb7hpn7v5g-minikube-1.38.1 \
  /nix/store/kzl6by0vhvd204vh0zn220g427cfs0fl-perl5.42.3-Sys-Virt-12.7.0-devdoc \
  /nix/store/mqvrjq7pwi0jqpa0bqi9p48kwwjbb4g3-libvirt-glib-5.0.0-devdoc \
  /nix/store/cn648aq0nh34xs87il4d1hmjl6xksv4a-python3.13-libvirt-python-12.8.0-dist \
  /nix/store/b5dgzd8sfhwhpfbq8zybbk4jpc39fiwn-virtnbdbackup-2.53-dist \
  /nix/store/194vjxy215x1xrj96si0shcng7rx0x31-ruby4.0-ruby-libvirt-0.8.4 \
  /nix/store/1x6wjvvbk6f2c57q1yyprad76mppwz0r-python3.14-libvirt-python-12.8.0-dist \
  /nix/store/gi4hvqhpmq2zrg139ay7a585wj2jfi1l-perl5.42.3-Sys-Virt-12.7.0 \
  /nix/store/szc1wbd7hm36mzp5xz3ddcpik20vgbq4-libvirt-glib-5.0.0-dev \
  /nix/store/85vr2hxqa0m4srxpy00nb91a5my6xwbb-virt-top-1.1.2 \
  /nix/store/zvzpmds3yar594n60yannlzg2llbsayj-libvirt-glib-5.0.0 \
  /nix/store/vzrwy7z3406pdb4fnq70416108ry8k7i-virtnbdbackup-2.53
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
- vagrant
- virt-v2v
- diffoscope

  :white_check_mark: 24 packages built:

- collectd
- appvm
- field-monitor
- gnome-boxes
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- numad
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt-python
- python314Packages.libvirt-python
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- librenms
- virt-manager
- rubyPackages_4_0.ruby-libvirt
- virt-viewer
- virt-top
- virtnbdbackup

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- haskellPackages.batchd-libvirt
- haskellPackages.libvirt-hs
- htcondor
- libguestfs
- python313Packages.guestfs
- python314Packages.guestfs
- vagrant
- diffoscope

  :white_check_mark: 23 packages built:

- appvm
- collectd
- field-monitor
- gnome-boxes
- libvirt
- libvirt-dbus
- libvirt-glib
- mgmt
- minikube
- numad
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- librenms
- python314Packages.libvirt-python
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- python313Packages.libvirt-python
- rubyPackages_4_0.ruby-libvirt
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
