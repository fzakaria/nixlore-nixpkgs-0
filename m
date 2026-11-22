From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.16.0 -> 1.17.0
Date: Sun, 22 Nov 2026 13:56:56 +0000
Message-ID: <591736.c7080178827@nixpkgs.nixlore.dev>
In-Reply-To: <591736@nixpkgs.nixlore.dev>
References: <591736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591736#issuecomment-7080178827
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 591736 --tests`
Commit: [`d164824ab9f0413b0a3cbb69ad076c18480dae94`](https://github.com/NixOS/nixpkgs/commit/d164824ab9f0413b0a3cbb69ad076c18480dae94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d164824ab9f0413b0a3cbb69ad076c18480dae94..pull/591736/head))
Merge: [`3912660c7dac89cbee2053f3d96515c57fb8956d`](https://github.com/NixOS/nixpkgs/commit/3912660c7dac89cbee2053f3d96515c57fb8956d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/45029778348/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7hm6w1s4s5pqnzjb1mk5cqfkj1xwdgzf-nix-update-1.17.0 \
  /nix/store/l3k2vlivlgl7iy7a3dj5gwknrr0ikh3x-nix-update-1.17.0-dist \
  /nix/store/kpz62z2mgczsc4n08csvdwnsrq4wvxfk-nix-update-1.17.0 \
  /nix/store/glk9byr5ikjsv0kxh7fpiqzigkyghbfn-nix-update-1.17.0 \
  /nix/store/z2frpbrv6741r2cvr47gp20kaxif5lpi-nix-update-1.17.0 \
  /nix/store/1q52b2v2k8451a7xzw4j0q0ris9a5ymb-mdbook-graphviz-0.3.1 \
  /nix/store/3cny411b4w563anzciyj1aiz013kminn-nix-update-1.17.0-dist \
  /nix/store/ln5ipikmmnw7nil31da0ppcjq20nj202-nix-update-1.17.0-dist \
  /nix/store/6m6cyf77wryp0ygjc33dk8qrzg1mav9r-nix-update-1.17.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fv63jlag4627yx0x64v1vxbvkvj8p8a1-nix-update-1.17.0 \
  /nix/store/cf30i5249f57q101i7kzmyhakih1v6cs-nix-update-1.17.0 \
  /nix/store/m23v4wzm1g059kgr5vcl8rgshza5gbwc-nix-update-1.17.0 \
  /nix/store/rmcxrlj6sa0kw5gmgck26xjdk1mcbp2p-nix-update-1.17.0-dist \
  /nix/store/qr4j6wxgq8jsml5qs35kqjixmr47kgp5-nix-update-1.17.0-dist \
  /nix/store/hfxlspk36j8jia59yp03kyfahdz92nzy-nix-update-1.17.0-dist \
  /nix/store/91gb2a98k6ds9nv0p56h3wxqaxzvf88a-nix-update-1.17.0-dist \
  /nix/store/r68mffp5qi14h0fs81xijhribp21ja2p-nix-update-1.17.0 \
  /nix/store/rw0cz2yzqz6wmz16h2br4d19cpw893a7-mdbook-graphviz-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gbiv2b132w47aj5cq9cl8a2bhf3aih3f-nix-update-1.17.0 \
  /nix/store/7l6hm52m1b5sbzq76kqg964578y3484x-nix-update-1.17.0-dist \
  /nix/store/kirf3gwdbn7h1hwg0s4xv7wwj4yiw0f9-nix-update-1.17.0-dist \
  /nix/store/ka0ymy2yn59d31hs4j2xnkma93npf9f5-nix-update-1.17.0 \
  /nix/store/8dj2kkw0bw72gpzmv1kipy5dxxi82m8y-mdbook-graphviz-0.3.1 \
  /nix/store/59s9h9aglvvxmvmhxqp94a5sxgn970ag-nix-update-1.17.0 \
  /nix/store/fqdlm8wscl4hfyv940626sl1c1drl96r-nix-update-1.17.0 \
  /nix/store/j4pnj2q9ml9wnamnc884y1fi9bp55ygb-nix-update-1.17.0-dist \
  /nix/store/26mvp7a749g8wmkd1xkjp5f2d68n9q0q-nix-update-1.17.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.git.nix-update
- lixPackageSets.lix_2_96.nix-update
- nix-update
- mdbook-graphviz

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.git.nix-update
- nix-update
- mdbook-graphviz
- lixPackageSets.lix_2_96.nix-update

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_96.nix-update
- mdbook-graphviz
- nix-update
