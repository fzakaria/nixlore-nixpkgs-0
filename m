From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: 0.70 -> 0.71
Date: Sat, 21 Nov 2026 23:15:22 +0000
Message-ID: <591267.c7070750839@nixpkgs.nixlore.dev>
In-Reply-To: <591267@nixpkgs.nixlore.dev>
References: <591267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591267#issuecomment-7070750839
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591267`
Commit: [`b8f6e125082a5af448b653663619f7a3802cb698`](https://github.com/NixOS/nixpkgs/commit/b8f6e125082a5af448b653663619f7a3802cb698) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8f6e125082a5af448b653663619f7a3802cb698..pull/591267/head))
Merge: [`f8135209d3c64d8fd1e213f044ee1dd6b6451081`](https://github.com/NixOS/nixpkgs/commit/f8135209d3c64d8fd1e213f044ee1dd6b6451081)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44956195151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnnkrcab3qq67y130sp4aiwa8f9b40qi-python3.14-amaranth-boards-0-unstable-2026-08-13-dist \
  /nix/store/p8qmfq34z2yvm75nm0kbz0yzb1p8krb8-python3.14-luna-usb-0.2.3-dist \
  /nix/store/hynp136lv3gb4gngyfmghazvjc5mmrpf-python3.14-amaranth-soc-0.1a-unstable-2026-05-23 \
  /nix/store/0p3ck2fqvgav1131h0rjv3h7whfxzr0x-python3.14-luna-usb-0.2.3 \
  /nix/store/1zr9lvrhxg5vvhl9xn46axb78py3jbyr-python3.13-cynthion-0.2.5-dist \
  /nix/store/0vggpfav3lxbx5s6xq9ay1sdcxb2hg9h-python3.14-luna-soc-0.3.2 \
  /nix/store/rrlpl42xs2jwigcsz7zgqmjgzvlia16s-python3.13-cynthion-0.2.5 \
  /nix/store/xhjczicywlzq5bysk50ly3mqrhqld0q6-python3.13-amaranth-soc-0.1a-unstable-2026-05-23-dist \
  /nix/store/2bk051hhr0a77kn4l7bs2kwyp41yylqq-python3.14-amaranth-0.5.10-dist \
  /nix/store/pyrpg1fcb6ki4z9p5d217lsgqqrhmccs-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/ipf6v3vnlyx9whqj9151by64jbgj0jq2-python3.14-cynthion-0.2.5-dist \
  /nix/store/0kdcr8c58zzd9z0ajpbwlbjbgn07ald1-python3.14-cynthion-0.2.5-dist \
  /nix/store/r2qsm6v079vh8iqr4c2mwsjwg59dr1w7-python3.13-amaranth-0.5.10-dist \
  /nix/store/46ggygz6mzlvs2h7nry88n5aarsw25q6-python3.14-amaranth-soc-0.1a-unstable-2026-05-23-dist \
  /nix/store/swdjy7wsfkjgr9157bdf25dh0249d8ms-python3.13-luna-soc-0.3.2-dist \
  /nix/store/r4lw9pyrghb7zz860rmmgz3f1gp6ykmp-sby-0.71 \
  /nix/store/dvr97im45pjna45pzhj8b7bsky8raj7i-python3.14-cynthion-0.2.5 \
  /nix/store/q790ynr58vspipssai7sbfq5w6g0grqa-glasgow-0-unstable-2025-07-25 \
  /nix/store/kxsc247n32rv9pgs1zsv375rg683a253-python3.13-luna-usb-0.2.3-dist \
  /nix/store/9889rg57fgf0gxvlfd769ac4rz7l0jsi-python3.14-amaranth-boards-0-unstable-2026-08-13 \
  /nix/store/9cf3i9v7qyjknafj4im30f8cpw13z2b4-python3.13-amaranth-soc-0.1a-unstable-2026-05-23 \
  /nix/store/aqafvsyrqw47fnvyzz16yrgyd6grp4dz-python3.13-amaranth-boards-0-unstable-2026-08-13-dist \
  /nix/store/vjjfmmxyxnq3arill17hq95ja1wxi8hd-python3.14-cynthion-0.2.5 \
  /nix/store/k1gccmrqh6gjgfrrq2i9466ikfrsvs13-python3.14-amaranth-0.5.10 \
  /nix/store/rji6hriw7c9si47gx29skvwzl7k0h10y-python3.13-amaranth-0.5.10 \
  /nix/store/fq28497wy12g05iv3sr4i6hrv4pj97wp-python3.13-luna-usb-0.2.3 \
  /nix/store/px5qjlsfwn20w23f9dybm3lwqg4mzdvk-python3.13-amaranth-boards-0-unstable-2026-08-13 \
  /nix/store/g6wvybv349z5rdm3vsmpjwpsashc3x64-python3.13-luna-soc-0.3.2 \
  /nix/store/p611v464mgqga064i63p5gf6qcwngxgf-python3.14-luna-soc-0.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rv1fnr97s19h8ikxkf4k4ldg9ahb691h-python3.14-cynthion-0.2.5 \
  /nix/store/b9zyk3x7kh13wh8fcmh63j943zgipf8i-python3.13-amaranth-0.5.10 \
  /nix/store/xvy18p8xmyvivpcsc8vpw0naa071ilc3-python3.14-luna-usb-0.2.3-dist \
  /nix/store/frvdcsa1m12c7xd2y2byff57iw0gx5y9-python3.14-amaranth-boards-0-unstable-2026-08-13 \
  /nix/store/mv4rpw0vcmr0q5rbmapfackplhby51ia-python3.14-amaranth-soc-0.1a-unstable-2026-05-23-dist \
  /nix/store/ksp5b0bak8fq1xv5s5vr0q4y09q7sz18-python3.14-cynthion-0.2.5 \
  /nix/store/m2z75lbvvwb9fi2i1b3ga2q8wrl9rrz1-python3.13-amaranth-soc-0.1a-unstable-2026-05-23-dist \
  /nix/store/s2sjf2krm255vaxz6kk7y76zq1wzsc1v-python3.13-amaranth-0.5.10-dist \
  /nix/store/s3qbrnij9s2r7pikj7bxd8w5396dbc73-python3.14-amaranth-boards-0-unstable-2026-08-13-dist \
  /nix/store/lgsvlcah7vvppkh7dv79gz11srqi6ri5-python3.13-luna-soc-0.3.2 \
  /nix/store/p7891jrw8qm56212wnj6mk5jpzm6dbcn-python3.14-cynthion-0.2.5-dist \
  /nix/store/d7iy5xjncan73z6yr96wrv3nkrn94663-python3.14-amaranth-soc-0.1a-unstable-2026-05-23 \
  /nix/store/v1vk2mi5b4abz8zqp6pcrcgbw3wlh2y3-python3.13-amaranth-boards-0-unstable-2026-08-13-dist \
  /nix/store/qv88fhicpbwzvfhah5cd0mkrwm9csl7v-sby-0.71 \
  /nix/store/64lvxbna0yhx0k9klsyffrl329xkwac1-python3.13-amaranth-boards-0-unstable-2026-08-13 \
  /nix/store/hd3xi1zk618h3cbnr2db3mg1pxw1vzm3-python3.13-luna-usb-0.2.3-dist \
  /nix/store/ns6g5mxpvygfvnfs2hcr40l5fdn55pq9-glasgow-0-unstable-2025-07-25 \
  /nix/store/7x3m2w22whdsaf4qrvdlcc6flfk3rhsg-python3.14-amaranth-0.5.10-dist \
  /nix/store/l0sg19pi1c70qznbyv35j46sv7rk7wwi-python3.13-luna-usb-0.2.3 \
  /nix/store/yi92fc6hxk7r4agybrzvsij8428qb7v6-python3.14-luna-usb-0.2.3 \
  /nix/store/g4mx2zf23y1s9xamzbkxy1spxxrnr7ix-python3.13-cynthion-0.2.5-dist \
  /nix/store/xjhyspk6h04dzhzjibzgvd9byb000xk3-python3.13-cynthion-0.2.5 \
  /nix/store/5ywyv7kfhiadknpnhyfj1v5p44s6pi3z-python3.14-luna-soc-0.3.2 \
  /nix/store/fx74lfrpqynzsilh877spfcnbpdzds45-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/pd8glm7k9nc468w4py2nz4vajrz2v9nx-python3.14-amaranth-0.5.10 \
  /nix/store/vygs8q17ims7brx202qm6va1ps6pbhjs-python3.14-cynthion-0.2.5-dist \
  /nix/store/4g17shr4l157az4yacbq4cldkv1rira9-python3.13-luna-soc-0.3.2-dist \
  /nix/store/qr08lsbrxmgj3x3sxyshk8015lsip0wn-python3.13-amaranth-soc-0.1a-unstable-2026-05-23 \
  /nix/store/qam7psyl1bz67hbx4k5d04b3cffa32fd-python3.14-luna-soc-0.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33lngh1avlfmg7vjvzcicg76dcsl7vk6-python3.14-amaranth-boards-0-unstable-2026-08-13-dist \
  /nix/store/b1z1ykllx83x2vkj8zfyarkq0wj07kwg-python3.13-luna-soc-0.3.2 \
  /nix/store/a6p0rsm5lqya8rj1dfx84iygghxc2zdy-python3.14-cynthion-0.2.5 \
  /nix/store/c9l9bcj4q3h0vwcwlbvy7818apx5xxl3-python3.14-cynthion-0.2.5-dist \
  /nix/store/p42qcag3qnvx7j7rqgg8rzs6aa5zsqfx-python3.13-cynthion-0.2.5-dist \
  /nix/store/fzbvl95qslhvrmwfp0y3a3ns5d93i38i-python3.14-cynthion-0.2.5-dist \
  /nix/store/hkz2xmgnl74il127174wim0mvjsdkcyi-glasgow-0-unstable-2025-07-25-dist \
  /nix/store/k6i2mlmkr92308lik732anc1qy9vk4wv-python3.14-amaranth-0.5.10 \
  /nix/store/npkl79wgxjcfngql9z6mplih28gwv3rz-python3.13-amaranth-boards-0-unstable-2026-08-13 \
  /nix/store/4pxk38hn9rbcc2m01v2yjzid8m7dag9p-python3.14-amaranth-0.5.10-dist \
  /nix/store/b27j4p9cv1k382506dc3ki1x572kq5w7-python3.13-amaranth-0.5.10-dist \
  /nix/store/l6817b1nf2f5m6sjml3rzx8dhf23gwhl-python3.14-amaranth-soc-0.1a-unstable-2026-05-23 \
  /nix/store/78g85gm5si76zq9fkjqdhkwlvxf97qa9-python3.13-luna-soc-0.3.2-dist \
  /nix/store/rxp1gpgr3zcfh8697355yj2dg3v6qy12-python3.14-luna-soc-0.3.2-dist \
  /nix/store/rsqp1fjksb2xbhnb2dkw295q8233x395-python3.14-luna-usb-0.2.3 \
  /nix/store/6m69avrs8g9iih41nyyk3s3m49brr7r4-glasgow-0-unstable-2025-07-25 \
  /nix/store/x4p0c2xf7ilfx24daj08q092zrp9mxv2-python3.14-cynthion-0.2.5 \
  /nix/store/8sl0dgrkjavbiva24mp20g2225cl1y1p-python3.14-luna-usb-0.2.3-dist \
  /nix/store/w3a1g98406w98d459wh64fh17vmsy7k4-python3.13-amaranth-soc-0.1a-unstable-2026-05-23-dist \
  /nix/store/h7w14lrmny3dipwbh75i82w3d7sncmm9-python3.13-luna-usb-0.2.3-dist \
  /nix/store/b7cka7jkx8kb3nmgbb1zsajwaa6axq3m-python3.14-amaranth-boards-0-unstable-2026-08-13 \
  /nix/store/ys7dnkbd92s6w7shfj9lrx7by24c5fxf-python3.13-amaranth-soc-0.1a-unstable-2026-05-23 \
  /nix/store/92amc0pv93x475zjlym42v85m1081989-sby-0.71 \
  /nix/store/g6jrcjw3dk63ijckwabdxldxyfx74219-python3.14-luna-soc-0.3.2 \
  /nix/store/yqjfnqd3xdzykw6xknarxxq9j0mldl3z-python3.13-cynthion-0.2.5 \
  /nix/store/f3ahgkwph6sjgk4ck5kiw7ynn1a8n78i-python3.13-luna-usb-0.2.3 \
  /nix/store/y6cyzyn8vkwamfddhxr669afv9p17v1r-python3.13-amaranth-boards-0-unstable-2026-08-13-dist \
  /nix/store/yqnykav8y3grf7w3p36mls1cqvz1gnz2-python3.13-amaranth-0.5.10 \
  /nix/store/dgqvx9f98vxj9v640cm4rh8xaswpf747-python3.14-amaranth-soc-0.1a-unstable-2026-05-23-dist
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- glasgow
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- cynthion
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby
- python314Packages.cynthion
- python313Packages.cynthion

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- glasgow
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- cynthion
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby
- python313Packages.cynthion
- python314Packages.cynthion

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- cynthion
- glasgow
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cynthion
- python313Packages.luna-soc
- python313Packages.luna-usb
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cynthion
- python314Packages.luna-soc
- python314Packages.luna-usb
- sby
