From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib3mf: 2.4.1 -> 2.5.0
Date: Sun, 03 May 2026 19:17:14 +0000
Message-ID: <516158.c4366954806@nixpkgs.nixlore.dev>
In-Reply-To: <516158@nixpkgs.nixlore.dev>
References: <516158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516158#issuecomment-4366954806
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516158`
Commit: [`7a506c31814e1de0d043972f3369365c90806805`](https://github.com/NixOS/nixpkgs/commit/7a506c31814e1de0d043972f3369365c90806805) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a506c31814e1de0d043972f3369365c90806805..pull/516158/head))
Merge: [`66f1868fe8b6f546c07f9bd456e5f9e7db2f8aa6`](https://github.com/NixOS/nixpkgs/commit/66f1868fe8b6f546c07f9bd456e5f9e7db2f8aa6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25286781016

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516158-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c8j4d3cq1mizb56axzld1z1q1mz2wivb-kicadaddon-kikit-library-1.8.0 \
  /nix/store/wb6jlgkkiyandr5ld135j2g43cgjig7m-kicadaddon-kikit-1.8.0 \
  /nix/store/v92y1j9zbv3ckdq4sq0abczpzcw18dnr-kikit-1.8.0 \
  /nix/store/4iyrg4kvp02z8jzgn7z5nh25d5qhfl62-kikit-1.8.0-dist \
  /nix/store/g0mc3cn272a13m6i6mpv52qkj24q01lm-lib3mf-2.5.0 \
  /nix/store/fcw927l6jky3mri06940qrrcmfigh8sz-lib3mf-2.5.0-dev \
  /nix/store/0155j28ka0aq7nvarg3cqw3ssg4fbb95-meshlab-2025.07 \
  /nix/store/pqf54gl8qyl9c5aikl5ji5x3hj76k6pn-openscad-unstable-2021.01-unstable-2026-02-25 \
  /nix/store/mk2szyh3vkqnqlwxr5q7q6pykjr6n4na-openscad-2021.01 \
  /nix/store/757f5698aba6w57jk68pfn22948h96kf-python3.13-pymeshlab-2025.7.post1 \
  /nix/store/c3n3xpszm3kklx171wgsr6n0d1kcyfyn-python3.14-pymeshlab-2025.7.post1 \
  /nix/store/jq5qicaycpx819lrmskkk4zyazssgaix-snis-1.0.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516158-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/96x59wdzbqg0z45dsphp5rlr7da5wrcv-kicadaddon-kikit-1.8.0 \
  /nix/store/paz1kvlixg1jxhi4kr5a1j2nw6qc19lg-kicadaddon-kikit-library-1.8.0 \
  /nix/store/rmp6c1yqvzac35yd5xix0napb9vxxn4i-kikit-1.8.0 \
  /nix/store/j6awcg7fq9grd6wyayk143i5qn6wnl46-kikit-1.8.0-dist \
  /nix/store/cbnpmai2n202sn6hj0y2pbfs2bknrg2p-lib3mf-2.5.0 \
  /nix/store/vicms8bq6dp931ab2fz4g5lszmll9527-lib3mf-2.5.0-dev \
  /nix/store/0vd5w72wjn1plk0yy25q58439i9nqisi-meshlab-2025.07 \
  /nix/store/qf1d5ixyhl3nbhb8hgyl4rrcny68fn7a-openscad-2021.01 \
  /nix/store/nq8cfq9h2s368iib7sll8a0g9f9wc417-openscad-unstable-2021.01-unstable-2026-02-25 \
  /nix/store/5w8yhg6bl886ylal4gh3hl60dbk2llwn-python3.13-pymeshlab-2025.7.post1 \
  /nix/store/awv3idf6zy4vxs1nxsp7rb033sn7yr3z-python3.14-pymeshlab-2025.7.post1 \
  /nix/store/0i3dyphcqmygh8yhzm3238g40yxlyhvn-snis-1.0.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516158-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f4n3igly7dpv2syzmnxnw52cfggnjjg6-lib3mf-2.5.0 \
  /nix/store/zx0phv1hpzhz1x92kdb8k5bhqx6s865f-lib3mf-2.5.0-dev \
  /nix/store/5k5x5xsifbpi3hh9i4scm8nzndq9wpwh-meshlab-2025.07 \
  /nix/store/aprbn77qz2g326frxcbxc3cbsa9pq1w6-openscad-unstable-2021.01-unstable-2026-02-25 \
  /nix/store/1sz2d0qinzp35svyg0gnazzrglxpzz3f-openscad-2021.01 \
  /nix/store/5z2p5qaz18xadl6kz5k5scd5i6287pxk-python3.13-pymeshlab-2025.7.post1 \
  /nix/store/8v71rd7mywy2svhwmxlp8nvg4czd287y-python3.14-pymeshlab-2025.7.post1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516158-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k36li6jy6sjinqq6scjvbbcbzcw2b4g9-lib3mf-2.5.0 \
  /nix/store/gs6mzx3w0vlc2rvqm8mdhbjxchxvkjin-lib3mf-2.5.0-dev \
  /nix/store/pswgz933kqaaklbz91hipz7wbqlfllp4-meshlab-2025.07 \
  /nix/store/v7kb9gm5krx8m2wk6g0f9dyrzskl21i1-openscad-2021.01 \
  /nix/store/37gnnj472lwvdvbmbmyykz4si65h91qv-openscad-unstable-2021.01-unstable-2026-02-25 \
  /nix/store/d0264v233g4xjisj27ghgavpw6428p6b-python3.13-pymeshlab-2025.7.post1 \
  /nix/store/dl5qfn0g1nxq4gxc8hlzlhncryv8hw60-python3.14-pymeshlab-2025.7.post1
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- lib3mf
- lib3mf.dev
- meshlab
- openscad
- openscad-unstable
- python313Packages.pymeshlab
- python314Packages.pymeshlab
- snis-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- lib3mf
- lib3mf.dev
- meshlab
- openscad
- openscad-unstable
- python313Packages.pymeshlab
- python314Packages.pymeshlab
- snis-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- lib3mf
- lib3mf.dev
- meshlab
- openscad
- openscad-unstable
- python313Packages.pymeshlab
- python314Packages.pymeshlab

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- lib3mf
- lib3mf.dev
- meshlab
- openscad
- openscad-unstable
- python313Packages.pymeshlab
- python314Packages.pymeshlab
