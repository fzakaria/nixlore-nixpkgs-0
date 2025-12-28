From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] uriparser: 0.9.9 -> 1.0.0
Date: Sun, 28 Dec 2025 02:59:13 +0000
Message-ID: <474698.c3694401394@nixpkgs.nixlore.dev>
In-Reply-To: <474698@nixpkgs.nixlore.dev>
References: <474698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474698#issuecomment-3694401394
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474698`
Commit: [`fbb10abb1958bbd2a5c0462501c7783e94e5aa24`](https://github.com/NixOS/nixpkgs/commit/fbb10abb1958bbd2a5c0462501c7783e94e5aa24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbb10abb1958bbd2a5c0462501c7783e94e5aa24..pull/474698/head))
Merge: [`8fc402251f182779d89774333ca0daf52c227b1a`](https://github.com/NixOS/nixpkgs/commit/8fc402251f182779d89774333ca0daf52c227b1a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20547292769

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474698-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bghkd0w1cdbp673959xf7yydssszpy2c-BoCA-1.0.7 \
  /nix/store/v0ngy4m8sd71jaxrjkwvxy5bz0vfrkdd-brutespray-2.4.1 \
  /nix/store/a8bnypxk6w9p2bz42hkyjayabr3vni7p-budgie-control-center-1.4.1 \
  /nix/store/kgqljcy6p1z7f290anm16ipzmj5k7f0w-budgie-control-center-1.4.1-debug \
  /nix/store/55r6dzrydp8gjfl7bvyqhmgb5rx10snx-crowbar-unstable-2020-04-23 \
  /nix/store/dsq1kq1jyrgs1ins3yzrgbpa968pvzkv-crowbar-unstable-2020-04-23-dist \
  /nix/store/iyr32b1is3cm6qspwx6s6hqk8wzcpf3b-freac-1.1.7 \
  /nix/store/mraa6rlxpx9d98lf4207xb2993l8pj8z-freerdp-3.17.2 \
  /nix/store/sxpv9gz74c7xy287w4wirhnaprx9aanp-gnome-connections-49.0 \
  /nix/store/26rvx8ps8r6jxbd2ybwav85bkbb7a62n-gnome-control-center-49.2.2 \
  /nix/store/1ax65jjxzhnpj9lmvb78aa9l1ynn7wb5-gnome-control-center-49.2.2-debug \
  /nix/store/18rmydc9iqzqjqb8q71i94nsma6ripvj-gnome-remote-desktop-49.1 \
  /nix/store/ss4is18mg52kxdrxcjdm3ls85r3m5p10-gtk-frdp-0-unstable-2025-08-15 \
  /nix/store/l0q828pkpc1kv0f23m0x7sk88a4vadqs-guacamole-server-1.6.0-unstable-2025-06-29 \
  /nix/store/pwaljpn3ywh64wp08x2h692fry9193hk-krdc-25.08.3 \
  /nix/store/4y28bi4gl3idbxi771hzvhhz1g089z70-krdc-25.08.3-debug \
  /nix/store/28nzk60znkfz5xppl52gj9kgzaaz8ky6-krdc-25.08.3-dev \
  /nix/store/794vf92iybnz81fd5hw57iq094vmv3kj-krdc-25.08.3-devtools \
  /nix/store/i172j0vksmpf4ya8mh1iifwyd2cwgpi0-krdp-6.5.4 \
  /nix/store/42li788ks31zl5z17czmqvhpln6mz49n-krdp-6.5.4-debug \
  /nix/store/1gapp5d8909ggxvb03kxhv9p00imxfzv-krdp-6.5.4-dev \
  /nix/store/1xhyqfhi1r3sf98gvdklvlz5i7d7r602-krdp-6.5.4-devtools \
  /nix/store/7lr7bl6crx8z8rv22shkk19wy1h1c6xm-librenms-25.10.0 \
  /nix/store/wfid9pnsixp92adzgfvnjy7g7xd0jcn1-medusa-2.3 \
  /nix/store/x19a66dv4pqfs76hxdiwsrph2sd1dsqi-medusa-2.3-man \
  /nix/store/w79gbybi5ckb1w84iiai9l20v4aqkrp0-miktex-25.4 \
  /nix/store/a388s4h46qj9hxq5npnafpyia2knv0jy-monitoring-plugins-2.4.0 \
  /nix/store/h89qw1qfm24qrii1spzsi4p09rxm159s-check-wmi-plus-1.65 \
  /nix/store/zcp070lw5lmwivabgc245v1s1lfhdz25-phosh-mobile-settings-0.50.0 \
  /nix/store/qzr4jz5hmbn6z87vk0vfgwa5dh7qhg7q-phosh-0.50.0 \
  /nix/store/yklv8qgbld6vk5l0nr9sng7s18xwfqhd-remmina-1.4.41 \
  /nix/store/kz8c7jrkzrq3a5q0fb1ml54npxwxi9cn-uriparser-1.0.0 \
  /nix/store/ns8yw2bzm9s2zj1g28nyzgjdn9dlrald-weston-14.0.1 \
  /nix/store/qj4v5hx09psi0020pp4ik4b69za68y53-winboat-0.9.0 \
  /nix/store/ivamvb4ga4q43qx4m60kq3ggcf2zn2g2-x11docker-7.6.0-unstable-2024-04-04 \
  /nix/store/4zr3xfq3633i2zqdg8gs8qj6w3vhd5al-xwayland-run-0.0.4 \
  /nix/store/m2g6h1x461r8aczcl0p77wz8ia8jz4vn-xwayland-run-0.0.4-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474698-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wfdwdz2x9n4xbr8n97vfbzx0c3pv9bsz-brutespray-2.4.1 \
  /nix/store/1927p220kvgp92fwmnmwb4p46kzf2dqx-budgie-control-center-1.4.1 \
  /nix/store/lj2lr2rzj8va76lhasvh2wyiz68sykfi-budgie-control-center-1.4.1-debug \
  /nix/store/rbgiyc4whp1iddmd0qak07ly5wsmhw0y-crowbar-unstable-2020-04-23 \
  /nix/store/i4ak4jnkk2f4lqmkpgfd80ija5cyf77p-crowbar-unstable-2020-04-23-dist \
  /nix/store/psjzm5wy4a5krfwhnxkjshhsk6iyi45m-freerdp-3.17.2 \
  /nix/store/4w4g15n2zg1pm5dx3mdm5x9x8l89drfg-gnome-connections-49.0 \
  /nix/store/6zvqsg775wp5vx0zq8kavk8cy4xr8s23-gnome-control-center-49.2.2 \
  /nix/store/m0k1paq8gq4s5b65ggi13z4ba2f45zg8-gnome-control-center-49.2.2-debug \
  /nix/store/mkrngkz0ifhzyj28zpr1fpv49lpcrpsm-gnome-remote-desktop-49.1 \
  /nix/store/fsap3c77q4ijd1maraycz1700ka8flxq-gtk-frdp-0-unstable-2025-08-15 \
  /nix/store/0kpxfq1zia44yalkdgialbsl4p9ynf3b-krdc-25.08.3 \
  /nix/store/5q60fs65pi97k81h228vza2kmm7pcxn4-krdc-25.08.3-debug \
  /nix/store/j7b9mv6qkkjjhvmapc8gw98xiqjbrbip-krdc-25.08.3-dev \
  /nix/store/538d8znib8d9vjzzggjhbf3z9l71nimp-krdc-25.08.3-devtools \
  /nix/store/j6zy7qwsllqlhqj79p8vigrlpp0lamzv-krdp-6.5.4 \
  /nix/store/ralpfdhn72xb8a4394lpschchbfz2rkf-krdp-6.5.4-debug \
  /nix/store/bfzdzziylsp24yhp29ldff6njjb2gpmg-krdp-6.5.4-dev \
  /nix/store/lpixr0pcygaja0rx5i4yp5yidzp71vh2-krdp-6.5.4-devtools \
  /nix/store/5iy7gdpw33j9jjv2d7x3aqzf0cfkqfqb-librenms-25.10.0 \
  /nix/store/232gaa6c9bma0ad0cdxcabj9kvrn9sap-medusa-2.3 \
  /nix/store/vm42y6gdc8jb8ng1nqgpyqx7gzndljhr-medusa-2.3-man \
  /nix/store/p7xvpgds2xip9lp4mgskgw09qallz77m-miktex-25.4 \
  /nix/store/5w7iwcynjjj5mpqiayb2mpyrimcbj8gx-monitoring-plugins-2.4.0 \
  /nix/store/7r9jw38fdk0bzs0gybr82fgknkc0lk5b-phosh-0.50.0 \
  /nix/store/y2dydqxcmm9fvpx725bsjkfk94cafnb6-phosh-mobile-settings-0.50.0 \
  /nix/store/ncrn50vzbnx6qfvykq0z81lh6v54nhdj-remmina-1.4.41 \
  /nix/store/k3rfydibqhylmrm4h2c8jd5qvz0rnppj-uriparser-1.0.0 \
  /nix/store/nkaq98hjnlwgs1rqx5377i46yp9cv2id-weston-14.0.1 \
  /nix/store/g4a3dba3dssk3w9xwpa91qjdyin3m6hl-x11docker-7.6.0-unstable-2024-04-04 \
  /nix/store/jw33rsv34ibcyvfbab2jvgznq00k4qz6-xwayland-run-0.0.4 \
  /nix/store/vsig3b5k4qb9vkyvlm1jfcsm9145p0zs-xwayland-run-0.0.4-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474698-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pm76kqi9qglvildlwxgb0bw7x7r3q6dx-brutespray-2.4.1 \
  /nix/store/0w0cgw13hgrb360vpghannqlp97kbvxg-freerdp-3.17.2 \
  /nix/store/2rj6jyp7j0vk222kb9k97xqxw3c2m6l6-medusa-2.3 \
  /nix/store/3hw566ig0v657gh4wblvkkzgicnicc37-medusa-2.3-man \
  /nix/store/0ldkfbafvhjqacjypn9jf3m8i0aqf9y8-remmina-1.4.41 \
  /nix/store/1d455vsg4gcz892l6almz5acj5fg1bq3-uriparser-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474698-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/15j9fxp2lqigl2vcn21vb43mwjanpw37-brutespray-2.4.1 \
  /nix/store/qglvnk749d7r1557k7b2paqsnwggyjvk-freerdp-3.17.2 \
  /nix/store/1bh384xk506zp6gd83674ymclfvrd17a-medusa-2.3 \
  /nix/store/dj5fb8fmr0gf51sylvkhwjfjbmqvv5cj-medusa-2.3-man \
  /nix/store/lsk4kgxk139n82jgm28xllbn1jmkly2z-remmina-1.4.41 \
  /nix/store/0lazjyznpkvikip51by9l1x6k56zyclf-uriparser-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 37 packages built:

- boca
- brutespray
- budgie-control-center
- budgie-control-center.debug
- crowbar
- crowbar.dist
- freac
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- librenms
- medusa
- medusa.man
- miktex
- monitoring-plugins
- nagiosPlugins.check_wmi_plus
- phosh
- phosh-mobile-settings
- remmina
- uriparser
- weston
- winboat
- x11docker
- xwayland-run
- xwayland-run.man

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- brutespray
- budgie-control-center
- budgie-control-center.debug
- crowbar
- crowbar.dist
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- librenms
- medusa
- medusa.man
- miktex
- monitoring-plugins
- phosh
- phosh-mobile-settings
- remmina
- uriparser
- weston
- x11docker
- xwayland-run
- xwayland-run.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- brutespray
- freerdp
- medusa
- medusa.man
- remmina
- uriparser

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- brutespray
- freerdp
- medusa
- medusa.man
- remmina
- uriparser
