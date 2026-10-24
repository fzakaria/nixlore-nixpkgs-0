From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastbencode: 0.3.11 -> 0.3.12
Date: Sat, 24 Oct 2026 23:18:54 +0000
Message-ID: <578356.c6390795768@nixpkgs.nixlore.dev>
In-Reply-To: <578356@nixpkgs.nixlore.dev>
References: <578356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578356#issuecomment-6390795768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578356`
Commit: [`1f6b3f6e9c5c394cada51b55f00446a4c3167742`](https://github.com/NixOS/nixpkgs/commit/1f6b3f6e9c5c394cada51b55f00446a4c3167742) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f6b3f6e9c5c394cada51b55f00446a4c3167742..pull/578356/head))
Merge: [`37a66c1d4b5969f2d85615f1e53a4aed824616f2`](https://github.com/NixOS/nixpkgs/commit/37a66c1d4b5969f2d85615f1e53a4aed824616f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140333550/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hb7wi1zw2yn03pzl3pz7y5x8rgxpz410-python3.13-check-manifest-0.51-dist \
  /nix/store/6x35cy68sj60vys4cdjnbakls5zmlasn-nix-prefetch-bzr-26.11 \
  /nix/store/bprzf53faqdjzz4drrf6mgryzvpshyfl-python3.14-fastbencode-0.3.12 \
  /nix/store/rlv4npmxf5830r02d4cfkb42fzh2hng0-flatpak-builder-1.4.10-doc \
  /nix/store/314kjm7z9dcgzrwaxhm28xwfgax1fvhn-python3.13-check-manifest-0.51 \
  /nix/store/5gj4smnaj09b3r0084rznrjb9dyx3yl5-flatpak-builder-1.4.10-man \
  /nix/store/5him319b88asrj794b02jpcav8alg6ng-vcs2l-1.1.7 \
  /nix/store/x8c6ik65xbp5kx67myqm0iax4ff8acja-hydra-0-unstable-2026-10-08 \
  /nix/store/37z4489g1n2qrx6idhhqs4wxpqbr2g0l-luarocks-packages-updater-0.0.1-dist \
  /nix/store/aijmvp2ina9ygkc0cfxmhwp661s98bwi-flatpak-builder-1.4.10-installedTests \
  /nix/store/v0240iiv6sp39iyikfc9hv55hk8xklbi-python3.14-fastbencode-0.3.12-dist \
  /nix/store/qpvbvnxki2rginssgj84h29dryzl9cjl-python3.13-breezy-3.3.21 \
  /nix/store/brgzsk6607by8kbdys5ixjwfjlqkrjm0-hydra-0-unstable-2026-10-08-doc \
  /nix/store/frg04v3f5lldic48jrrhib7ln35gcsc1-python3.13-breezy-3.3.21-dist \
  /nix/store/3bcw004n89ilvr5dh2h3rw5c08q64clk-python3.14-check-manifest-0.51-dist \
  /nix/store/vvsznrsw3kdm6i5mkkjb6ia8db332a4x-python3.14-breezy-3.3.21 \
  /nix/store/1ad2kyjw92bi8h08qf98hzh6kdssp337-nix-prefetch-scripts \
  /nix/store/jxs7qypmnc9qnn8cvikxhx5q6n14nkxq-python3.13-fastbencode-0.3.12 \
  /nix/store/v9m2v5x50xbl0fmrlkpfwxcswdd89xh2-luarocks-packages-updater-0.0.1 \
  /nix/store/hknvq2b43qwqd1s6z7ncrz4ldy3qfaa0-python3.14-breezy-3.3.21 \
  /nix/store/lh51xfh8k1b1n9zhbpsnqrh2izx8v34z-devpi-client-7.2.1 \
  /nix/store/zzskyfh4992r8g9y182f6w5igkgzxfp1-devpi-client-7.2.1-dist \
  /nix/store/6cj5k3bxnn9mknhcp1n1lvl0qsplhpak-silver-platter-0.8.4 \
  /nix/store/gxb0k73lc6wzdz297b0m5zphg7algvgq-nix-update-source-0.7.0 \
  /nix/store/40x7f2zi61gciwzcdlqfvglx26alry53-cabal2nix-2.21.3 \
  /nix/store/wlmbhhn21i9f3hcfhpj66kf16cbv0i11-python3.13-fastbencode-0.3.12-dist \
  /nix/store/64j5gmfqx0qmbxmyrjqalgcbwdnrb24i-vcs2l-1.1.7-dist \
  /nix/store/nmv3ac1zcpw3z441myp3mpz0pn6y7wmf-flatpak-builder-1.4.10 \
  /nix/store/pn26psq9ixcvzivdllgnlb08yvxyzwby-nix-update-source-0.7.0-dist \
  /nix/store/j0yn6fgya7z1bv2n1n6bih72nzyi9srw-python3.14-breezy-3.3.21-dist \
  /nix/store/f1qs7c8h5pq3sml3s1hbhpl925v336pi-python3.14-check-manifest-0.51 \
  /nix/store/ngv7w9chcx3r138jpkng6vq3py8q9vnk-python3.14-breezy-3.3.21-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zn0qqa5k7zaxvrapyz7bdz7334d0dhcq-python3.13-breezy-3.3.21-dist \
  /nix/store/5jwm8dgdlfi0wm3445idbb8nfrfkfv4v-luarocks-packages-updater-0.0.1 \
  /nix/store/9h4xm5fj4hx0g9wl3wgsd6fjz3j9mfnr-python3.13-breezy-3.3.21 \
  /nix/store/ln4zplh38gkk2ij600j05gfh6wr0x8iy-flatpak-builder-1.4.10-man \
  /nix/store/xg8arfxm1bqdbcgjb0dw12jcmhd646yi-python3.13-check-manifest-0.51-dist \
  /nix/store/6nddwh0ayvz2dcr3iw0r81k73s1ypy31-vcs2l-1.1.7 \
  /nix/store/dapdhsnidxzs97aisjc5za641ikglizx-nix-update-source-0.7.0-dist \
  /nix/store/17qrhn03f5czzisnwg12ma8j8qqcq2ab-flatpak-builder-1.4.10 \
  /nix/store/c44v4sc643v5pym4qwym02qnjhg8v28l-python3.13-fastbencode-0.3.12-dist \
  /nix/store/qs4k7d5jrblk3y4wzyq7hxprcfgqf6yc-flatpak-builder-1.4.10-doc \
  /nix/store/5z656gw5ids9qz5a0vh7s2g65r0kyxrf-python3.14-breezy-3.3.21-dist \
  /nix/store/jma79g4yk1x46ds2434dcij9kf2kx3zv-vcs2l-1.1.7-dist \
  /nix/store/69lsy99hdyhnfd7a0yk8fslxaxl97dzh-devpi-client-7.2.1 \
  /nix/store/xpww6b6xaalp54a2xlwlrl8psxi1i00k-nix-prefetch-bzr-26.11 \
  /nix/store/5dsfj7jqjl2pz5a6qab3kllzk1h4vr2y-python3.14-fastbencode-0.3.12 \
  /nix/store/qlnwlgaxk8b0ly1aa0c7rd3hz8biwwpd-nix-prefetch-scripts \
  /nix/store/v288n166r4vy4d4fm47dj4b7x7abhb9z-hydra-0-unstable-2026-10-08-doc \
  /nix/store/pgiii8bfdnw94na3gv95rnwligzcrq9k-python3.14-check-manifest-0.51 \
  /nix/store/1gqv822vqkdks52jdn7wr7ldimgk7zsw-python3.13-fastbencode-0.3.12 \
  /nix/store/9mjhyiqjrckn9jpcvyg5b2nrx0z1l6d1-nix-update-source-0.7.0 \
  /nix/store/xp14gc8pr9v702a8f1pg6791gqfbgfqd-python3.14-breezy-3.3.21 \
  /nix/store/k49zbii8cpdx3aagl69j8p4ar4qgprx0-luarocks-packages-updater-0.0.1-dist \
  /nix/store/p0xsncbz3knb68dikxaky0n3xh18kl6h-devpi-client-7.2.1-dist \
  /nix/store/asc0zp08z7n2ydn1kapy94n6jqdhdq2b-flatpak-builder-1.4.10-installedTests \
  /nix/store/3czw5d8mhh3yfdaqdfwny6cjds9p5bs6-python3.14-breezy-3.3.21-dist \
  /nix/store/0kkc1hwbgvpj0vmlv60iv9ckx1zkxivq-cabal2nix-2.21.3 \
  /nix/store/a3rqpfy39pvngmjb6h65bilgrnldww1r-hydra-0-unstable-2026-10-08 \
  /nix/store/5im46kbzggmwdpbkgcq0m21p8hpzl4xd-python3.13-check-manifest-0.51 \
  /nix/store/4a8c12fpkbrwpvchfz2d3xzrjhmacmw8-python3.14-fastbencode-0.3.12-dist \
  /nix/store/n95c40xqp7ldgnhjwvz3mgmwm4f46dcb-python3.14-breezy-3.3.21 \
  /nix/store/08hn42n67bag2ja9isdxsr1sd04w9cmb-python3.14-check-manifest-0.51-dist \
  /nix/store/y98kz38nnvjkqkm4qg6dibf4x87q664r-silver-platter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0x7c6m3qmm0y0dmsvsv3j5yy56cr009w-python3.13-check-manifest-0.51-dist \
  /nix/store/gnz81gsnl1hb0h590hri8c5gisxjibav-python3.14-breezy-3.3.21 \
  /nix/store/pcm18nhz07m52yfyqngzd3lmnz2bribg-python3.14-breezy-3.3.21-dist \
  /nix/store/87xr8yga9jg4g94yxwswm8ksz2q203pc-python3.13-fastbencode-0.3.12 \
  /nix/store/i6wddy1sln23yklwsrvg98wv6vbi09fa-python3.13-breezy-3.3.21-dist \
  /nix/store/dz23qc5v5ka0hdqgrnbys4xj3avb4hyj-python3.14-breezy-3.3.21 \
  /nix/store/rm7g9dchyip4n7ihwyggp09rj9xpb32s-python3.14-breezy-3.3.21-dist \
  /nix/store/w1z54w0qdzbmbzsdvw83r7j35s467m2s-python3.13-breezy-3.3.21 \
  /nix/store/54fygy7l41rchpznanys1sk3j6sncnva-python3.14-fastbencode-0.3.12 \
  /nix/store/1s7jdrl2m2k1gmj70slcvzkzy3yfdd14-devpi-client-7.2.1 \
  /nix/store/94fhsgwqqwj4ylxnwx75a47799cgmsrd-vcs2l-1.1.7 \
  /nix/store/w2h4nm9vh57y10hsa621lvibh6fysv72-vcs2l-1.1.7-dist \
  /nix/store/sb53hmn0kjkg8q4j0py0y3vz3sb1jaga-luarocks-packages-updater-0.0.1-dist \
  /nix/store/qqhvq2701jwhm275zlcvfaa5ya4xz7ys-python3.14-check-manifest-0.51 \
  /nix/store/mp5jcq33hgb5iy1z254f9hlk94dlbk6q-luarocks-packages-updater-0.0.1 \
  /nix/store/3bhvzbg1d3dx9f4fwc7hgs3ba968fh5y-python3.13-check-manifest-0.51 \
  /nix/store/g9d0v9iqzmlm6fp5h1f6bj36h3cksfpd-nix-prefetch-scripts \
  /nix/store/8wgz6avp8sa24l44bsh0b10whf8rl862-nix-update-source-0.7.0-dist \
  /nix/store/2qz81pzx6lr0pycx3b709h43nl9clw0d-nix-prefetch-bzr-26.11 \
  /nix/store/simglz3h9h52693v8sg0g1808vjmc2r9-python3.14-check-manifest-0.51-dist \
  /nix/store/w38ii9vfglsnc1r7m13pcpg2p9621r3s-devpi-client-7.2.1-dist \
  /nix/store/1fa4hq0hwkl54ha21d7fw163pch0h8gf-python3.14-fastbencode-0.3.12-dist \
  /nix/store/7pxg8nld83qvmjmm1i788lngfm7azp46-silver-platter-0.8.4 \
  /nix/store/7djvx8wycvi8zsqjyssp157v4aghb9fz-nix-update-source-0.7.0 \
  /nix/store/s342mnchxfh6m5dpbk0jpbbqmnbg335b-python3.13-fastbencode-0.3.12-dist \
  /nix/store/v2izymhr4b8hbh00yil2gnxqxv3jj0hf-cabal2nix-2.21.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.silver-platter
- python313Packages.silver-platter

  :white_check_mark: 17 packages built:

- breezy
- devpi-client
- cabal2nix
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- flatpak-builder
- python313Packages.breezy
- python313Packages.fastbencode
- python313Packages.check-manifest
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.fastbencode
- silver-platter
- vcs2l
- hydra

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 17 packages built:

- breezy
- devpi-client
- cabal2nix
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- flatpak-builder
- hydra
- python313Packages.fastbencode
- python313Packages.breezy
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.fastbencode
- silver-platter
- python313Packages.check-manifest
- vcs2l

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 15 packages built:

- breezy
- cabal2nix
- devpi-client
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.fastbencode
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.fastbencode
- silver-platter
- vcs2l
