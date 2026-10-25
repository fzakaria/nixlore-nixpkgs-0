From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.marshmallow-sqlalchemy: 1.5.0 -> 1.6.0
Date: Sun, 25 Oct 2026 02:06:24 +0000
Message-ID: <576240.c6392272022@nixpkgs.nixlore.dev>
In-Reply-To: <576240@nixpkgs.nixlore.dev>
References: <576240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576240#issuecomment-6392272022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576240`
Commit: [`b5f35f1e30f0936893677d511ea40a06474395b2`](https://github.com/NixOS/nixpkgs/commit/b5f35f1e30f0936893677d511ea40a06474395b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5f35f1e30f0936893677d511ea40a06474395b2..pull/576240/head))
Merge: [`2afa373394bd4b0f22f5ce0256de91241ee19511`](https://github.com/NixOS/nixpkgs/commit/2afa373394bd4b0f22f5ce0256de91241ee19511)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152316706/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki55rmjxhfia5w0vl768vf076nm1jxl6-python3.13-marshmallow-sqlalchemy-1.6.0-dist \
  /nix/store/4b1sdq1d83gr73x4j44p8zspw0h1brnw-python3.14-flask-marshmallow-1.5.0-dist \
  /nix/store/4xv8hrj5bxc6lvf89a7zbfjym7kvm2yy-python3.14-roadrecon-2.0.0 \
  /nix/store/5b5w8hm2h6i35psaw59sicy1gh7sd8yr-python3.13-apiflask-3.1.2 \
  /nix/store/j1hg9cpfciw56d9hx3yya2a4blbjkljh-python3.14-apiflask-3.1.2-dist \
  /nix/store/imjgcxqfhkl5nv7d2ki581jrxkl9kjhp-python3.14-roadtools-0.0.2-dist \
  /nix/store/nijhjssqvx5sk44ch32fcmma9i5hdi6x-python3.13-flask-marshmallow-1.5.0 \
  /nix/store/b8xzb3pnr3hmcl7862rw2695ynszp0hc-python3.13-roadtools-0.0.2 \
  /nix/store/rbwi8k86v6fqnihg7kn59z4v6zzkcrpy-python3.14-flask-marshmallow-1.5.0 \
  /nix/store/64zmjxhis70783nz61m49d8aw89wfs65-python3.13-roadrecon-2.0.0-dist \
  /nix/store/3fh3z8sjya35aababci0cwb1n5bsm7vl-python3.13-apiflask-3.1.2-dist \
  /nix/store/yvvifg9nnic4kg37kh1hcyhxw1bvvxjh-python3.14-marshmallow-sqlalchemy-1.6.0-dist \
  /nix/store/gld04vsl3kbjv959hzqgaffzpk7jxv2i-python3.13-marshmallow-sqlalchemy-1.6.0 \
  /nix/store/14qy80w7lq1v4hab90i9h87s0fgcai97-python3.14-roadtools-0.0.2 \
  /nix/store/4pdrlzf8caqpfd8nd403g4qg0h54r69g-python3.14-roadtools-0.0.2 \
  /nix/store/6wr067qcy70ical9n91chr38dhxdv3n0-python3.13-flask-marshmallow-1.5.0-dist \
  /nix/store/2c4k0nmdc87w6ygdfas49gk2b337vb2m-python3.14-apiflask-3.1.2 \
  /nix/store/2sfpv2fmhy1vk65vav17nn8rqndrbnnn-python3.14-marshmallow-sqlalchemy-1.6.0 \
  /nix/store/f6b8cs1y8k0ibbfjj2c4radcvrpjy4pq-python3.14-roadrecon-2.0.0-dist \
  /nix/store/dllyzdfk70ydf9rabsyypjny3kxpk0w4-python3.13-roadtools-0.0.2-dist \
  /nix/store/r35nkwdanwdanlxkj3qihm5qmr9q5s2r-python3.13-roadrecon-2.0.0 \
  /nix/store/3whvhkfk2v2pfc9cmdy9vqnaxy5ff46c-python3.14-roadtools-0.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kavsil8fn9l9yx3lc1idy9qipf6rmxhw-python3.14-roadrecon-2.0.0-dist \
  /nix/store/jqbswj1mm4d7x7vh3x35vmnnnvchwm9f-python3.14-roadtools-0.0.2-dist \
  /nix/store/srlcfgcsisfkdizrfmj3mx2dv8km47xb-python3.14-roadtools-0.0.2-dist \
  /nix/store/8anc8yfp6mpc2n16cg013ln16jq9yh2z-python3.14-roadrecon-2.0.0 \
  /nix/store/812s0yw6rz764b91vr0gfz58nfl4zn3g-python3.13-roadtools-0.0.2-dist \
  /nix/store/s2ziij81vbxidzjm7zf6s7337zjb3y4z-python3.14-flask-marshmallow-1.5.0-dist \
  /nix/store/yb523iqkvlb4ppm0wj3jqnh2crh18kgi-python3.14-marshmallow-sqlalchemy-1.6.0-dist \
  /nix/store/52iyma7yzn4lp77j1a6c0k097xl58vp4-python3.14-marshmallow-sqlalchemy-1.6.0 \
  /nix/store/n9833waf6nv08vqd73gj7vqsjk1pi4cn-python3.13-flask-marshmallow-1.5.0-dist \
  /nix/store/lywppgmkawiy8wg9znwha5j8x9x78lvy-python3.13-apiflask-3.1.2-dist \
  /nix/store/d3xg2ahrnvka1si41lic3yz56axyf2m7-python3.14-flask-marshmallow-1.5.0 \
  /nix/store/k2v1pbvg2rc6dsix412lmfipfic7xlyq-python3.13-roadtools-0.0.2 \
  /nix/store/4l4fic9a43s1l60phindz1spkx4j1bzy-python3.14-apiflask-3.1.2 \
  /nix/store/fjdjc45mnr6y0s3rkl1llz02ksg3naxn-python3.14-roadtools-0.0.2 \
  /nix/store/wz3m3xm5798gpgqd4xs4idx1nibifzil-python3.13-marshmallow-sqlalchemy-1.6.0-dist \
  /nix/store/ypxkhb4hy68kqp8qffwibhiav7zwrpm1-python3.13-roadrecon-2.0.0-dist \
  /nix/store/zcrwp5i58k1kah8wylha36rrd1wqxmf0-python3.13-roadrecon-2.0.0 \
  /nix/store/y6931h3i9lfqc5ipz6yhhf0rn9hqihxj-python3.13-apiflask-3.1.2 \
  /nix/store/clqyjb5v4wxgh8i5pny7mgwv5inyjicp-python3.14-apiflask-3.1.2-dist \
  /nix/store/g0kwlj2b0l5dzqiachbgmq23gr99cls4-python3.13-flask-marshmallow-1.5.0 \
  /nix/store/wdz5n1gpan5jv3n6hbph5bvgbhhjbx7r-python3.14-roadtools-0.0.2 \
  /nix/store/7g98812w90my58bmav2pry9bx4n3njxs-python3.13-marshmallow-sqlalchemy-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/myazwvs9xc0qp2abf2rf8j41q31w8q7g-python3.13-flask-marshmallow-1.5.0-dist \
  /nix/store/wqx1jrmyivsf5pi87qf6040aakkcf7nm-python3.13-flask-marshmallow-1.5.0 \
  /nix/store/p7g06r50mdf6allrx9ia50lrfl9l73wp-python3.14-roadtools-0.0.2-dist \
  /nix/store/24i8486y6a8hz38sqvl0j41igvzi24cy-python3.13-marshmallow-sqlalchemy-1.6.0-dist \
  /nix/store/ldjzqk7kkqi8ik8537nygscn1nbb51py-python3.14-marshmallow-sqlalchemy-1.6.0-dist \
  /nix/store/79q13ldbzwachmj49vv89sczmqg2sd7c-python3.13-marshmallow-sqlalchemy-1.6.0 \
  /nix/store/wmpnahj0plrmh23j3npimmxin854aplc-python3.14-flask-marshmallow-1.5.0 \
  /nix/store/sb7xyn1x508dj6vpnakix8dd07zwkbly-python3.14-roadtools-0.0.2-dist \
  /nix/store/6plpfqqnmyzb5dk068rapp6q60g85x4g-python3.13-roadtools-0.0.2-dist \
  /nix/store/civnzffywbazkly4xy74la9ghrmwrfsv-python3.14-roadtools-0.0.2 \
  /nix/store/g2v0ja7vmwj1zp44pjl41r8h6c3hc6cy-python3.14-roadrecon-2.0.0 \
  /nix/store/nr47pllqy6g6c5iak3bg985q06d02icc-python3.13-roadtools-0.0.2 \
  /nix/store/d40lnxd5z4x3am6ixw4r4mjj33r6jbvy-python3.14-marshmallow-sqlalchemy-1.6.0 \
  /nix/store/yv4nlwa8z4mis7ja8yq8m420svhmx96g-python3.14-roadrecon-2.0.0-dist \
  /nix/store/x5hyyl7lxbb7w5f9c70slqcwbr4l7rgc-python3.13-roadrecon-2.0.0-dist \
  /nix/store/hf2cxwfsid4k7aw08i0x4s2crgypvhx3-python3.14-roadtools-0.0.2 \
  /nix/store/3qsylz8vd9b7rc3pdissja7ymb3z9nwj-python3.13-roadrecon-2.0.0 \
  /nix/store/hldgqnjvkmfb13bpfxkwqbdnczf9600r-python3.14-flask-marshmallow-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.marshmallow-sqlalchemy
- python313Packages.flask-marshmallow
- python313Packages.roadrecon
- python313Packages.roadtools
- python314Packages.flask-marshmallow
- python314Packages.marshmallow-sqlalchemy
- python313Packages.apiflask
- python314Packages.roadrecon
- roadtools
- python314Packages.roadtools
- python314Packages.apiflask

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.marshmallow-sqlalchemy
- python313Packages.flask-marshmallow
- python313Packages.roadrecon
- python313Packages.roadtools
- python314Packages.flask-marshmallow
- python314Packages.marshmallow-sqlalchemy
- python313Packages.apiflask
- python314Packages.roadrecon
- python314Packages.roadtools
- roadtools
- python314Packages.apiflask

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- python313Packages.flask-marshmallow
- python313Packages.marshmallow-sqlalchemy
- python313Packages.roadrecon
- python313Packages.roadtools
- python314Packages.flask-marshmallow
- python314Packages.marshmallow-sqlalchemy
- python314Packages.roadrecon
- python314Packages.roadtools
- roadtools
