From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] postgresqlPackages.postgis: 3.6.3 -> 3.6.4
Date: Fri, 24 Jul 2026 09:44:25 +0000
Message-ID: <544871.c5068429044@nixpkgs.nixlore.dev>
In-Reply-To: <544871@nixpkgs.nixlore.dev>
References: <544871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544871#issuecomment-5068429044
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544871`
Commit: [`4c1fdac45c4d273a3d421411350677da3b693156`](https://github.com/NixOS/nixpkgs/commit/4c1fdac45c4d273a3d421411350677da3b693156) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c1fdac45c4d273a3d421411350677da3b693156..pull/544871/head))
Merge: [`b3f62260e02adde132032aeb12950379180472ed`](https://github.com/NixOS/nixpkgs/commit/b3f62260e02adde132032aeb12950379180472ed)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30081379957/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/iz9vv1zbbqksqm27z8480hw8h79m3qpl-postgis-3.6.4-doc \
  /nix/store/4lqx9w9wagz0048c4csrzh0dv8f8c4q9-postgis-3.6.4-doc \
  /nix/store/dbsib90n1hrgwkmxy2sv3xamv10flajj-postgis-3.6.4-doc \
  /nix/store/h5ysahn6syklibnykjll7m1gm553lfcv-postgis-3.6.4 \
  /nix/store/1xhmhnhik73a3glly7l1rmdnhf9lii96-umap-3.7.3 \
  /nix/store/j8jn93y25kd2hxqv3qzxs1q1ldzc9w4f-postgis-3.6.4 \
  /nix/store/fqn9k3ykdr3rkavrflgszd9qvszxwbc7-postgis-3.6.4 \
  /nix/store/6dv81m00lmhmg46sbkz2zg7mdvhx14m3-froide-0-unstable-2025-09-10-dist \
  /nix/store/w6jp8h9qmwkjknimyi26y6l1xd6hjp3f-postgis-3.6.4 \
  /nix/store/7mwzxifbaga49jb6qj4ykqwsg798kvnc-postgis-3.6.4 \
  /nix/store/1vk7d4dsxhzp73sh5m5hvkpv9cdlljl4-froide-0-unstable-2025-09-10 \
  /nix/store/7c5l3r5bj7d20aq8ldjjphjhvrqg9iz2-postgis-3.6.4-doc \
  /nix/store/v8wncqgm7f3m0y3963hwfrm9408flp1p-umap-3.7.3-dist \
  /nix/store/5hah4rx4l30fpdk9831bi43wa7f7x1bd-postgis-3.6.4-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/sjbag004n9jqckpj9i2d6aijqgin5vqi-postgis-3.6.4-doc \
  /nix/store/na7n7h9nlccnc15gpnri9c53r623ynkw-postgis-3.6.4-doc \
  /nix/store/nsip05wvi2q1km1qd8ajsnc52p8pzz50-postgis-3.6.4 \
  /nix/store/iyd1420m0f265smfn5chl48ybiwnwfcz-froide-0-unstable-2025-09-10 \
  /nix/store/x6a7r9pb7nnrm1r89f2ji36899q64dd0-postgis-3.6.4 \
  /nix/store/9bdg16hd9m3cp4fi3cxs3i0w7y2nf2wb-postgis-3.6.4-doc \
  /nix/store/1rkys5905mhjxg8ajgnikj63hazav8j7-postgis-3.6.4 \
  /nix/store/qfc0lf2zlcn85qva39zs4wv3k3lkpb74-postgis-3.6.4-doc \
  /nix/store/waygbsksl16k5a42pkmrx68yvyps2r1c-postgis-3.6.4 \
  /nix/store/j1ln977lg4jgj2xjwpqq56hndh70akih-postgis-3.6.4-doc \
  /nix/store/p44lm3f47ipd57zvgw9nv8jwkaij0day-postgis-3.6.4 \
  /nix/store/1d9p4dn8p56nxm7xhyhqc0dnp4q1wkx2-umap-3.7.3 \
  /nix/store/g91bf3vc1vpi4dzgx9l9xi1p34wiz9l7-froide-0-unstable-2025-09-10-dist \
  /nix/store/lc0xzxrziap3zls9y0iaz09z2pz3ni05-umap-3.7.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/lm688lihaj1vd9qj9laajwvf4l46dg6a-postgis-3.6.4 \
  /nix/store/31q44knknsbz7dwc49dap2jhpnpzbc10-postgis-3.6.4 \
  /nix/store/pv7ah21s24fkv9vc07i2yd3q8lhclws7-postgis-3.6.4 \
  /nix/store/d1cy0xm5h6hb8fyb1fhx9dbvqdzsmgsn-postgis-3.6.4-doc \
  /nix/store/ad14jrky1rccwc3gh3b3hbbc7si57gxz-postgis-3.6.4 \
  /nix/store/h3vf6gnric2zsv2sbbq97cafq59n3l5r-postgis-3.6.4-doc \
  /nix/store/ijwsz03bfvs4nnaadv7bxmb0l40nfgmw-postgis-3.6.4-doc \
  /nix/store/pgrdm6kbnr002jy7498zwjyfjfqmr4rm-postgis-3.6.4-doc \
  /nix/store/icll35bjnj8nm79b975pr7x4f97wbx35-postgis-3.6.4-doc \
  /nix/store/z06ivi657b7dzckp8vzc7jnscrcljind-postgis-3.6.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/45324micx2l681l8xxlvypqjqpk0gax6-postgis-3.6.4-doc \
  /nix/store/xnfrd39vd8r9s9w0hvav5lkcqdap6x2a-postgis-3.6.4-doc \
  /nix/store/lndyj756fy01bb5bg5z8rywyq8v2i3vj-postgis-3.6.4 \
  /nix/store/6j9rgb2ibfqhm3zbzn9afpxs40m3sjjh-postgis-3.6.4-doc \
  /nix/store/xww649hc9n1i1fiqdq0rqvi9vkc4yapg-postgis-3.6.4 \
  /nix/store/hnc5xjx7lwb71c1wz9nxyla0h92fg3rz-postgis-3.6.4 \
  /nix/store/7qz90qp3fxak65l3lq4slqdl4ky35ql0-postgis-3.6.4 \
  /nix/store/64lbvnk6k2ahwxnpmapph2iggw98piyy-postgis-3.6.4-doc \
  /nix/store/gpl8xm60jhswwsz5qg01nsyxz7fn2a9j-postgis-3.6.4 \
  /nix/store/5yfq8b27nny829swaj3b8m6ixb3dsgan-postgis-3.6.4-doc
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- froide
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresql18Packages.postgis
- umap

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- froide
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresql18Packages.postgis
- umap

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresql18Packages.postgis

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- postgresql14Packages.postgis
- postgresql15Packages.postgis
- postgresql16Packages.postgis
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresql18Packages.postgis
