From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dcw-gmt, geographiclib, geoserver, mapserver and 5 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 11:31:01 +0000
Message-ID: <600706.c7618992412@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706#issuecomment-7618992412
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600706`
Commit: [`f207c4c500fad8171c8e70338dc9a37912bf9924`](https://github.com/NixOS/nixpkgs/commit/f207c4c500fad8171c8e70338dc9a37912bf9924) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f207c4c500fad8171c8e70338dc9a37912bf9924..pull/600706/head))
Merge: [`d830c321c16da5e992df300ad59731a478f42202`](https://github.com/NixOS/nixpkgs/commit/d830c321c16da5e992df300ad59731a478f42202)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/48763525097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/3xbnfxkl47i8ihl2rc4nlxnh6v9bgij9-merkaartor-0.20.0 \
  /nix/store/c6h8ir3bjaavskg669xjjvzs5pglv63c-gmt-6.7.0 \
  /nix/store/6ljvgv1r9hq1hdd4g0623blrz25jqval-geographiclib-2.7-doc \
  /nix/store/pvf7lmc84bbssrgw0i5igmbv8s84616z-python3.14-pygmt-0.19.0 \
  /nix/store/qlssfl0gyviqxv9vj7pvs051xdmyxp6a-geoserver-3.0.2 \
  /nix/store/rxwlbwya5kkvksmwxgc2dvqp9f9dgbai-supercell-wx-0.6.2 \
  /nix/store/awj9l5wyl547cf74ps8m9i75dpxdyn2v-python3.13-pygmt-0.19.0-dist \
  /nix/store/gq9dp8gaikriman7lhfwgwrjdd5rkq6l-qgis-unwrapped-4.2.3-man \
  /nix/store/5ak1f6afskick2fhm4ric9bqyjsg90k7-spatialite-gui-2.1.0-beta1 \
  /nix/store/nzp786hijmdzpkap0nsfmwfvii2q6c4y-python3.14-pygmt-0.19.0-dist \
  /nix/store/rb1991lcakkqhl4fzfibl85czcjx66xq-geographiclib-2.7 \
  /nix/store/7012m3f3hlsvwin5ii8kbn39186kb852-saga-9.14.3 \
  /nix/store/bq538d911vvm0anmz86mv8kk0d5k1b3r-mapserver-8.6.6 \
  /nix/store/d51s8m2ib3h8pyx4450cj42mrr35ngk3-python3.13-pygmt-0.19.0 \
  /nix/store/w3crw0cfas0xs2h6kishhrf47r5g3j2a-qgis-4.2.3 \
  /nix/store/rn8dyxr61dih969dazrm14qh2446aa7w-qgis-ltr-unwrapped-3.44.16-man \
  /nix/store/mj0ny04kxwkhbj1fbcbyvrvfad8vspdh-qgis-ltr-3.44.16 \
  /nix/store/vld23w1cqwhmd0dnxqlz6vmp0l6irbrg-dcw-gmt-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/kwilav7drzb0lhblbid61gpqk19z41rw-python3.14-pygmt-0.19.0 \
  /nix/store/zdpbyhhcdmzri1vjyalbnyyyvw5xg4w7-python3.13-pygmt-0.19.0-dist \
  /nix/store/x4c865klbvkfsy2cmpbd625rd3vc4qnp-supercell-wx-0.6.2 \
  /nix/store/3g6q5h252wn4sw9k6pvrn77v8hpd8dkk-mapserver-8.6.6 \
  /nix/store/1hm0adnm0yigwzs0p0niyywdcan9myxb-qgis-4.2.3 \
  /nix/store/qacj1rwpgcfk6h472w59j19kxbfk1m4p-merkaartor-0.20.0 \
  /nix/store/lc07bvs9zdp8lj3b383pyiys8fjyq7f7-geoserver-3.0.2 \
  /nix/store/2v7hxgf7a24dp9xfdkz6gsvv1g6jdm9k-qgis-ltr-unwrapped-3.44.16-man \
  /nix/store/c1ni6apci1v67sw5b1gcsd63c1npk9hl-python3.14-pygmt-0.19.0-dist \
  /nix/store/hkslswd13v6fa2yfm44ym984rfkjdg81-gmt-6.7.0 \
  /nix/store/72fzxk5d9d87j8x2x1541pwpall8zdvg-geographiclib-2.7 \
  /nix/store/jkcs5qrdpmjg3rgv46gl1bf055qq5wjx-geographiclib-2.7-doc \
  /nix/store/i1bljrdm05hwz2v8lq09fbznnsq22lgf-saga-9.14.3 \
  /nix/store/4n0sklcdjqdq0r00lq3rk30nf6b542xq-dcw-gmt-2.2.0 \
  /nix/store/3hxzwncm1khghj31pf3awhlmbj3mc7da-qgis-ltr-3.44.16 \
  /nix/store/han12ja9s3cdslf9wlpwxyqkav7vq15h-qgis-unwrapped-4.2.3-man \
  /nix/store/bamg66d1r81fhdi8qvx25w3lzzwfypwj-python3.13-pygmt-0.19.0 \
  /nix/store/yp79walg7yfhpb58vzam6lgl3fvnkas1-spatialite-gui-2.1.0-beta1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/xzbqkvkhz2kn4wmkwrdhir08n7y21a88-qgis-4.2.3 \
  /nix/store/l3hnc7z8klkrlwc32vlp413w3a7a6h4v-spatialite-gui-2.1.0-beta1 \
  /nix/store/vzgvwpvydv5a6y94pq1qvml9x2297dmi-qgis-ltr-3.44.16 \
  /nix/store/h0rnc7vbxn3hfj1yacf86crq2q35izl7-python3.14-pygmt-0.19.0 \
  /nix/store/7170c7dj796ljj14q87x37qvri7h29sv-saga-9.14.3 \
  /nix/store/3c5qfmyfbzf925msn11r4l2vhxxc2lr7-merkaartor-0.20.0 \
  /nix/store/8s9n1ksw2rz785f34lxnc5c9mbdlqia4-python3.13-pygmt-0.19.0-dist \
  /nix/store/43i9wipn8pqx5adhynxq8fbs46ynpiwl-geographiclib-2.7 \
  /nix/store/58ly69gj54z9jmram2agnrqq8j73mlia-geoserver-3.0.2 \
  /nix/store/x8h0g8wvif8fdn86g18lq1afh62zq38f-python3.14-pygmt-0.19.0-dist \
  /nix/store/0bmqlflklh2bj47z4wldd2cflx7w3s6r-geographiclib-2.7-doc \
  /nix/store/cn7qs9nnnxhd2wq3rbinaw1yrprmqjd5-python3.13-pygmt-0.19.0 \
  /nix/store/5921nfqc28kb64rd0lnqkz32ri0cd40h-gmt-6.7.0 \
  /nix/store/glgadj6z7pv01mp1g977yxws2dwixpn3-dcw-gmt-2.2.0 \
  /nix/store/j3bdrq98c2kdh4d80wq72di5kmykb9b9-mapserver-8.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- dcw-gmt
- geographiclib
- geoserver
- mapserver
- gmt
- merkaartor
- qgis
- python314Packages.pygmt
- python313Packages.pygmt
- qgis-ltr
- supercell-wx
- saga
- spatialite-gui

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- dcw-gmt
- geographiclib
- geoserver
- mapserver
- gmt
- merkaartor
- python314Packages.pygmt
- python313Packages.pygmt
- qgis
- qgis-ltr
- supercell-wx
- spatialite-gui
- saga

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- dcw-gmt
- geographiclib
- geoserver
- gmt
- mapserver
- merkaartor
- python313Packages.pygmt
- python314Packages.pygmt
- qgis
- qgis-ltr
- saga
- spatialite-gui
