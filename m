From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.23 -> 2.7.10
Date: Wed, 11 Nov 2026 12:10:35 +0000
Message-ID: <586561.c6795430768@nixpkgs.nixlore.dev>
In-Reply-To: <586561@nixpkgs.nixlore.dev>
References: <586561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586561#issuecomment-6795430768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586561`
Commit: [`99be25739ee49938ee672d82e0edb2987a5a8c9d`](https://github.com/NixOS/nixpkgs/commit/99be25739ee49938ee672d82e0edb2987a5a8c9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99be25739ee49938ee672d82e0edb2987a5a8c9d..pull/586561/head))
Merge: [`cd032173b42c359f47d4145a03253924ee24ff76`](https://github.com/NixOS/nixpkgs/commit/cd032173b42c359f47d4145a03253924ee24ff76)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43004616604/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/baj6d7krvw2a7dr28p687lyw5k200jpj-plasma-setup-6.8.3-devtools \
  /nix/store/986qisjn45hiyngsf9gdivjxpazgaw9j-plasma-mobile-6.8.3-devtools \
  /nix/store/cgl21mr8dwv372mpdas8xaid7xf6jkic-plasma-setup-6.8.3-debug \
  /nix/store/sx1pk0bbgrrshmmajl5z2xj33bgwdbn9-plasma-nm-6.8.3-devtools \
  /nix/store/0jws4baak5135vzqrfxhnvxcq9a6gxwf-ivpn-ui-3.16.1 \
  /nix/store/wfy1fzncq1qj34yy21kiy4hwbhslh4rv-plasma-nm-6.8.3 \
  /nix/store/ccwcyifvk5dxx3d9n7qpf9y9ir6fskgh-plasma-mobile-6.8.3 \
  /nix/store/vapbdv8jlv5j7mwpgnybm7igx463lxii-nordvpn-6.0.2 \
  /nix/store/qzq2z4ivvdk23x6ajjl3a88lz3b6l76b-eddie-2.26.2 \
  /nix/store/wpvzr75b8cbfrnjz692jwfd7i2j1hgv8-openvpn-auth-ldap-2.0.4 \
  /nix/store/d7bvasq6y66ll3mz9xmb92k2lrshdkr1-plasma-setup-6.8.3-dev \
  /nix/store/w49clsiz4lz6bnyzil1zmdpsk8l25mc8-plasma-nm-6.8.3-debug \
  /nix/store/xfhda1sq4lkb49k5nkfac8s2q5xvcrsw-plasma-mobile-6.8.3-dev \
  /nix/store/8yhrpayqqz8ll52w0v35sqbyv2vklnfv-crowbar-4.2-dist \
  /nix/store/z5wmiwg583lxy27pvm7cw14j5wzvklc7-calyx-vpn-0.24.8 \
  /nix/store/s7sqjwr6ay7hvm8gv0h2cpkgamdjxnj7-plasma-mobile-6.8.3-debug \
  /nix/store/8cw8xcsnc4mdqw4rr4689y80ic4w42p0-ivpn-service-3.16.1 \
  /nix/store/95ga3j14gwfihpbjjbhi6a0r42s2fx1f-plasma-nm-6.8.3-dev \
  /nix/store/jvnbg0mbja47c4hkrnviy2cpa0xasc5m-connman_dmenu-0-unstable-2015-09-29 \
  /nix/store/gnig3zxl9xl3q3v1dcix8i3ih7vmgrcr-riseup-vpn-0.24.8 \
  /nix/store/4r1ns226l0hkk5j0lapjg0mq9r0cv8gk-NetworkManager-openvpn-1.12.5 \
  /nix/store/gir3kal1pdq3i68kj1dpjkcky2sqwpj6-python3.14-namespaced-openvpn-0.6.0 \
  /nix/store/7vbskdmrk4wf6wkiabxqbv3wkqfnqr7p-amnezia-vpn-5.0.3.0 \
  /nix/store/ql8d0h0253fyvx27q8vp4zjl5d1ll3zw-coretoppings-5.0.0 \
  /nix/store/raj56mn9j70kgbzx788j4dmvml04yhhl-pritunl-client-1.4.4752.50 \
  /nix/store/awca0cqzf6j63p6x3f7ry5cwbchsc8gw-connman-1.43 \
  /nix/store/jsp4nvf6ms3zs7jpgi69mawvjrb6dkz4-crowbar-4.2 \
  /nix/store/03l3y8zd2ingzi3him2yyw45m4jvxbrb-plasma-setup-6.8.3 \
  /nix/store/ib468zbrr1zcjqzf31lpk4637hy5l0nv-openvpn-2.7.9 \
  /nix/store/kh6ymqziabbwdkzv1kvxbihzh54ikhs6-connman-1.43
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z03yqxa0w46gng48wcschpr3nrz9v6pa-coretoppings-5.0.0 \
  /nix/store/bzrjq17l07xsdcfij8gypmh477b60whk-amnezia-vpn-5.0.3.0 \
  /nix/store/m49mhgvnak5qn5fb930agxznwvnvpc0n-plasma-mobile-6.8.3-devtools \
  /nix/store/m2z6rq6gl0pgh2ypb3pff4xv0nmz5brm-pritunl-client-1.4.4752.50 \
  /nix/store/syj62amk96cs428wnnakdpg149lip6yk-plasma-mobile-6.8.3 \
  /nix/store/nq3isf3riqxbgayj23svri60as1kmizj-plasma-setup-6.8.3-dev \
  /nix/store/f9svj5s913qnxzq0gyfgga5sk05h45qh-crowbar-4.2-dist \
  /nix/store/mca53xqsywqdfl2gz8ng8gm4614h0y2g-plasma-mobile-6.8.3-debug \
  /nix/store/2fxhqcjzd4a3dl3vfgb95b0a1xrjhxrz-plasma-nm-6.8.3-dev \
  /nix/store/w0a7wb65q35na4jyn3inkmanhx5zpq08-connman-1.43 \
  /nix/store/8pi562vq75wamy7i1lvw8169z252hi3b-plasma-setup-6.8.3-debug \
  /nix/store/63lw7z4p2rjd8qa2xix1jvp5401abd2i-plasma-nm-6.8.3-devtools \
  /nix/store/mkmlyscsvcrag8sjn6c5mqlji5pnf2vp-riseup-vpn-0.24.8 \
  /nix/store/39ivahl2bpb98vaxh79djikb23j3mmxi-openvpn-auth-ldap-2.0.4 \
  /nix/store/h293whcpb4s0npmixcphgqj2n9i2zsqm-plasma-nm-6.8.3 \
  /nix/store/f7q87askvsb8gi84gf6kxv3lwqi8fbf5-calyx-vpn-0.24.8 \
  /nix/store/igsz82phhs9x2d2851wnbfqjdla1q7bh-plasma-mobile-6.8.3-dev \
  /nix/store/iaji7y77hdxb8j4536rmbm5zvkzv4xnb-plasma-nm-6.8.3-debug \
  /nix/store/5rq8kyqakm7c39zp72yz0y3alxvwkrjj-connman_dmenu-0-unstable-2015-09-29 \
  /nix/store/zhmgfdqb63j8hsqj660c5lfg5b4ic7n8-openvpn-2.7.9 \
  /nix/store/wnjf3pbj5sjw7c56bwph8y61pi1gchzp-plasma-setup-6.8.3-devtools \
  /nix/store/vqklqf7qq5dm10q7jsiy29zf3amsad84-ivpn-service-3.16.1 \
  /nix/store/4xipsfm7pdi7x1b7gngczxzf9cyk9k2f-python3.14-namespaced-openvpn-0.6.0 \
  /nix/store/w009x7bzs40aj22p7hs7s2a1hkd0lqhv-plasma-setup-6.8.3 \
  /nix/store/n59l8y9fraf13nsci1yww7nwc825pxcm-nordvpn-6.0.2 \
  /nix/store/mqlz39l2f1di65b062n3qx8pxyd0c45x-connman-1.43 \
  /nix/store/1s0p149vicr4afz8cxazc17a2621y736-NetworkManager-openvpn-1.12.5 \
  /nix/store/daz5n2x5wna6x3lq21mpzbx6hi2m0swm-eddie-2.26.2 \
  /nix/store/5fd7mdxdxfa2p7jsb96dnw3k1v8f30gn-crowbar-4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pf7827s4ydjcd84b3r6sflxlf37pgw1b-crowbar-4.2 \
  /nix/store/m2x4lapdx4lx319yr69i5plgdis1mpf7-crowbar-4.2-dist \
  /nix/store/xrvyj0x27rsk9c90jsx5d13dxcnrr6kj-openvpn-2.7.9
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- amnezia-vpn
- connman
- connmanFull
- connman_dmenu
- calyx-vpn
- eddie
- ivpn-service
- crowbar
- ivpn-ui
- CuboCore.coretoppings
- kdePackages.plasma-nm
- namespaced-openvpn
- networkmanager-openvpn
- kdePackages.plasma-mobile
- openvpn
- openvpn-auth-ldap
- nordvpn
- riseup-vpn
- pritunl-client
- kdePackages.plasma-setup

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- calyx-vpn
- amnezia-vpn
- connman
- connman_dmenu
- connmanFull
- eddie
- ivpn-service
- crowbar
- CuboCore.coretoppings
- kdePackages.plasma-nm
- namespaced-openvpn
- networkmanager-openvpn
- nordvpn
- openvpn
- openvpn-auth-ldap
- kdePackages.plasma-mobile
- riseup-vpn
- pritunl-client
- kdePackages.plasma-setup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- crowbar
- openvpn
