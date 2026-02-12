From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: 3.6.1 -> 3.6.2
Date: Thu, 12 Feb 2026 09:26:40 +0000
Message-ID: <489678.c3889733161@nixpkgs.nixlore.dev>
In-Reply-To: <489678@nixpkgs.nixlore.dev>
References: <489678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489678#issuecomment-3889733161
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489678`
Commit: [`da17580c63722d4349a60815a42adfd1867e5115`](https://github.com/NixOS/nixpkgs/commit/da17580c63722d4349a60815a42adfd1867e5115) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da17580c63722d4349a60815a42adfd1867e5115..pull/489678/head))
Merge: [`f200bfeb4aa5f76ce359cbeb5841c51d2381d3b3`](https://github.com/NixOS/nixpkgs/commit/f200bfeb4aa5f76ce359cbeb5841c51d2381d3b3)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21939297967

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489678-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/2bf5frhycx9kra8s4pxq26qi350rszni-froide-0-unstable-2025-09-10 \
  /nix/store/d89sbwi8cs5lb4zs819iaj7yf05g97bl-froide-0-unstable-2025-09-10-dist \
  /nix/store/m0d6l5acpn8vk09gggmyjgdf6bgrc2vb-postgis-3.6.2 \
  /nix/store/yv97c2lh1hc4kvvhw4g10139hjv3kc3g-postgis-3.6.2-doc \
  /nix/store/l7cda6pnlpds0y228hmayarfhr230ksm-postgis-3.6.2 \
  /nix/store/aslqj8mcnjkpcfmxx609al7p78bhwmx4-postgis-3.6.2-doc \
  /nix/store/7rpvyfncip64d3c2ysn24n6hggnnkhja-postgis-3.6.2 \
  /nix/store/8yq649d1n2n34mn1q3idafpdpb36qvz1-postgis-3.6.2-doc \
  /nix/store/vbslc96yp573mdbxkskdy3dlpzb1zhkv-postgis-3.6.2 \
  /nix/store/331izmw7w4diby4mr7f77drcxsfjrw6b-postgis-3.6.2-doc \
  /nix/store/zz849wb28gra4r98yj7rdzcdn16mlwfw-postgis-3.6.2 \
  /nix/store/a6d0387a3kx5np2bj988l1jqdaqpshil-postgis-3.6.2-doc \
  /nix/store/wfl19yi0k320mm96i8zmc0da66xv6km8-umap-3.6.1 \
  /nix/store/8kw0qc3hnirmnf0qyr96lahqw1kknlip-umap-3.6.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489678-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qbd0z0vpaqwwfb7vh69zwlbxbljjinb0-froide-0-unstable-2025-09-10 \
  /nix/store/k6ldn60ypicdril4n55bm3hb77m2xm2h-froide-0-unstable-2025-09-10-dist \
  /nix/store/3d04frw6y8j3dwfpm8krynn1977n80ng-postgis-3.6.2 \
  /nix/store/bybqxfs0cpa8fagmk5sb5d135v0dail2-postgis-3.6.2-doc \
  /nix/store/zbfhrbvw26w9kykljv5c2jhq7hnl5db7-postgis-3.6.2 \
  /nix/store/jqfijnj04wqcgazxvahf6hxx60kxcyl6-postgis-3.6.2-doc \
  /nix/store/if5mjfal7inrv54q91xb7dzz14hm5hfh-postgis-3.6.2 \
  /nix/store/lfa45q1v3hq5zf072xgw14fg3xkwzpqr-postgis-3.6.2-doc \
  /nix/store/1gcnnnlpvwi04i2fbl7908rp5cj4frbk-postgis-3.6.2 \
  /nix/store/5zxqph2mq0xzm71v6pbw0ynrwxdd3wxc-postgis-3.6.2-doc \
  /nix/store/68pi659ig8dvaf7f9jn220xss6b3xiqb-postgis-3.6.2 \
  /nix/store/arqhsxfjfqa37rzswnajyrdwwkvbrm6h-postgis-3.6.2-doc \
  /nix/store/rbjmb54v69pxslmmvg5pipphnm299flg-umap-3.6.1 \
  /nix/store/al2r8zzpry71cpvv8y27jbsylybcir71-umap-3.6.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489678-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/xchvh9sgv5ini5cii37ny0x4205cip4d-postgis-3.6.2 \
  /nix/store/cyv69iiyfansi8zpi08xqw2r6ssr9vsk-postgis-3.6.2-doc \
  /nix/store/hw7hxq1h7w1gaxwz8gkc6p4mr1195gas-postgis-3.6.2 \
  /nix/store/ps1h4p9568v5rcg74k8r4hr2k8xlsw5c-postgis-3.6.2-doc \
  /nix/store/qs78816iqz735wv1z227ihs18y3hblq0-postgis-3.6.2 \
  /nix/store/gzij4z6xdlpplbksqhhz8gvd2dsw4nmh-postgis-3.6.2-doc \
  /nix/store/ym2524f52bj01kxnqvm10x34s2m6ly9w-postgis-3.6.2 \
  /nix/store/zjl52ca2c5v2nn2p4bd4rhciw7mv4pfg-postgis-3.6.2-doc \
  /nix/store/12vkqk7bwl92h2x2x0k32fqpfnhc2wcm-postgis-3.6.2 \
  /nix/store/sx77j61dkbi4mx8c7m3xzrgk5sa9wii2-postgis-3.6.2-doc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489678-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/m8nxinsghzls4wlwpsqxs9yws2bvmwhq-postgis-3.6.2 \
  /nix/store/1b0gdplhczbh0yk02g0rvg3avkhzq90m-postgis-3.6.2-doc \
  /nix/store/nz5swn7ls6ypigxnxcks269dq2pbh90r-postgis-3.6.2 \
  /nix/store/2vq8318yax56lk7l9pj3p7frcfrha449-postgis-3.6.2-doc \
  /nix/store/j00dxmpxm7sgy1r5pagjgxi3awn0yyj4-postgis-3.6.2 \
  /nix/store/6312w8g3gv11qamgppgi8naw8k7wzmsy-postgis-3.6.2-doc \
  /nix/store/hxzwlfrxzf83nsx5kaz9bip8xn4dd1c2-postgis-3.6.2 \
  /nix/store/sz61c7iqbs404bg7mnikl4p4sih5iv9b-postgis-3.6.2-doc \
  /nix/store/nhig2lsvfvqqzwp75f4yiydv1iylmnyj-postgis-3.6.2 \
  /nix/store/vpvbay83jr6kzxald6wd3jp3jncv3mzm-postgis-3.6.2-doc
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- froide
- froide.dist
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- umap
- umap.dist

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- froide
- froide.dist
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- umap
- umap.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
