From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlcipher3: fix build by removing conan build dependency
Date: Tue, 24 Feb 2026 23:23:52 +0000
Message-ID: <493659.c3955293110@nixpkgs.nixlore.dev>
In-Reply-To: <493659@nixpkgs.nixlore.dev>
References: <493659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493659#issuecomment-3955293110
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493659`
Commit: [`98e9d6b707db6f1504b456bcf4b31ea2a24fb023`](https://github.com/NixOS/nixpkgs/commit/98e9d6b707db6f1504b456bcf4b31ea2a24fb023) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98e9d6b707db6f1504b456bcf4b31ea2a24fb023..pull/493659/head))
Merge: [`0a3a2c7ab81d14adaf7befa75b4698cd0ad5d85e`](https://github.com/NixOS/nixpkgs/commit/0a3a2c7ab81d14adaf7befa75b4698cd0ad5d85e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22374277792

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493659-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3lkxqppvj1imjxdzjzkc92r4288n7sls-python3.13-sqlcipher3-binary-0.6.2 \
  /nix/store/ifsd67grk89nhqanl0jagkykxnggqlic-python3.13-sqlcipher3-binary-0.6.2-dist \
  /nix/store/wcfph5mys2nrmvn0034d845iihdiqwwa-python3.13-sqlcipher3-wheels-0.6.2 \
  /nix/store/pxr35mnqm4i4hbhypgy0iqywvb713pf3-python3.13-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/517kn7r5b1y1x43vkfd888h0chh6gnkm-python3.13-sqlcipher3-0.6.2 \
  /nix/store/lnx8xip1ng1vpjz56wl6p6dmw9h4qbil-python3.13-sqlcipher3-0.6.2-dist \
  /nix/store/fqmlrz7fgvi8qlk5w9iv3388yh5rrnyn-python3.14-sqlcipher3-binary-0.6.2 \
  /nix/store/ywijsjlkdiv6zch6cbn8cngl08jjp42s-python3.14-sqlcipher3-binary-0.6.2-dist \
  /nix/store/f5b4h69mk49bh69845hf5nxky8p5md3s-python3.14-sqlcipher3-wheels-0.6.2 \
  /nix/store/by886957bn19r3fs1w4nl7f6qcmk58fw-python3.14-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/rnkvccrg8w7jp2l66nq2dzs8djpc3l4s-python3.14-sqlcipher3-0.6.2 \
  /nix/store/w7cw4x4ajv4c2c48cj1fd1m548r306vi-python3.14-sqlcipher3-0.6.2-dist \
  /nix/store/7vj4v9b2z5fjyq5whsipjiv972nlx0ln-signal-export-3.8.1 \
  /nix/store/s6dan6w5j20zb48qjxh7al0j8d4vnyjy-signal-export-3.8.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493659-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rg6fvk996s07n14cq016rg4jdg0s6spf-python3.13-sqlcipher3-0.6.2 \
  /nix/store/bkz35nzdi74l9c8lfwwpaj9r7cb6k0zq-python3.13-sqlcipher3-binary-0.6.2 \
  /nix/store/23mwrrpnd2f4gy5jsshpqynnx89841fa-python3.13-sqlcipher3-binary-0.6.2-dist \
  /nix/store/gdp8mrvj19paky0d5lyn7ni2lsx4fjnp-python3.13-sqlcipher3-wheels-0.6.2 \
  /nix/store/4afya2ad3icgmhm6ih83dj9b3qda4f1k-python3.13-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/bki6qrixyzk3p32pwa3lh8ly06l83bjm-python3.13-sqlcipher3-0.6.2-dist \
  /nix/store/4xik83h0nqmgyb3lwjnkywk1l53j86jq-python3.14-sqlcipher3-0.6.2 \
  /nix/store/nj12kch2xkg1k95fv50mw2agjilvsgwp-python3.14-sqlcipher3-binary-0.6.2 \
  /nix/store/6chn5ky8bfzb1zambdmq750c9zdcvdv2-python3.14-sqlcipher3-binary-0.6.2-dist \
  /nix/store/g1m7jdfh6zmnk2v1nwnqjk4akdscxlaa-python3.14-sqlcipher3-wheels-0.6.2 \
  /nix/store/d4qhk0ypks3x8xi7yw6si9ji9jwj1cbr-python3.14-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/pl3cg706n5n6p13iki8wvk3nia3mvs7y-python3.14-sqlcipher3-0.6.2-dist \
  /nix/store/dvmr167dz7alfr2sir6k13s9nchv6671-signal-export-3.8.1 \
  /nix/store/kfw4lwz3ndzjlv0nr64rkh0vvy2dqb6h-signal-export-3.8.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493659-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rshj6220d1pbddl7xkzgr50ifbphn9kk-python3.13-sqlcipher3-binary-0.6.2 \
  /nix/store/chzd0l6365qam2s8x1lcwmcvayr2gmxr-python3.13-sqlcipher3-binary-0.6.2-dist \
  /nix/store/kihnc19m1xyh0vn5a06v6i2ppv6ak7dv-python3.13-sqlcipher3-wheels-0.6.2 \
  /nix/store/za6sz14fr3bm0n02irjrx5whvzbc0hpp-python3.13-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/px6b92k5h32fcc663xppp8sfl6ksrii9-python3.13-sqlcipher3-0.6.2 \
  /nix/store/i1yzdqy3g3pszlrzyv437h0qn0g9s7y9-python3.13-sqlcipher3-0.6.2-dist \
  /nix/store/01p38c0vjk263977dabwzpndw79x1hzm-python3.14-sqlcipher3-binary-0.6.2 \
  /nix/store/a4rnn9wc1sgqiynhxv9r8wq71cprwfa2-python3.14-sqlcipher3-binary-0.6.2-dist \
  /nix/store/35w0cmz9lgsy08q1sw00jfi9aiz6lwis-python3.14-sqlcipher3-wheels-0.6.2 \
  /nix/store/7hpk3vfv2dcjqyqkwnk6sm0hbks7pl2s-python3.14-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/dxms283dsjarcfd9ynhn5prclxfv2l45-python3.14-sqlcipher3-0.6.2 \
  /nix/store/z6sd0p2pkg1xzhk9ky7b7y9mw3arkn31-python3.14-sqlcipher3-0.6.2-dist \
  /nix/store/acjnppc9q7n9ml6ykjy0vc2i33gi2bfw-signal-export-3.8.1 \
  /nix/store/wnkz302inbms5hdmhp35dkfc4b0jg23j-signal-export-3.8.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493659-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2wk6pbln5wr86bpf87xklr716wlvkwi0-python3.13-sqlcipher3-0.6.2 \
  /nix/store/s9xv28clgdzwnpwxd1a3zbpjaf36a06v-python3.13-sqlcipher3-binary-0.6.2 \
  /nix/store/zyg5r34rjjm0kiki9lvs5m26z2rhj03z-python3.13-sqlcipher3-binary-0.6.2-dist \
  /nix/store/5wp6s9sin72lkkyl98s7wg47hnnhr54b-python3.13-sqlcipher3-wheels-0.6.2 \
  /nix/store/cbwvbdzbb0v8ns0bdkvdyacprk8iz5v1-python3.13-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/g37ys5rsj9g6j4vrmwhd4gxr7ji00hbd-python3.13-sqlcipher3-0.6.2-dist \
  /nix/store/vj6c8mwrw8hv37g7j4slrhmgd4ix60z8-python3.14-sqlcipher3-0.6.2 \
  /nix/store/34q5785lxnx1pmiqd5zacc1cj9zaga90-python3.14-sqlcipher3-binary-0.6.2 \
  /nix/store/76xn6xdfjykhbnrxbw91h41k07asc8yh-python3.14-sqlcipher3-binary-0.6.2-dist \
  /nix/store/ad9mx9zy93dqd0kyvccnyprqwfwhv9j1-python3.14-sqlcipher3-wheels-0.6.2 \
  /nix/store/rkp33bax2pc8il4h26zqy08cnw3k0xbd-python3.14-sqlcipher3-wheels-0.6.2-dist \
  /nix/store/2qlbxxxw39x8yayqvy292vri70l9d7qy-python3.14-sqlcipher3-0.6.2-dist \
  /nix/store/q1f7mrrm9bcx9sbfjypxbxdyrdcbz28c-signal-export-3.8.1 \
  /nix/store/706gp58a73bqn5hv4s20zzkjisvjmsy7-signal-export-3.8.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.sqlcipher3
- python313Packages.sqlcipher3-binary
- python313Packages.sqlcipher3-binary.dist
- python313Packages.sqlcipher3-wheels
- python313Packages.sqlcipher3-wheels.dist
- python313Packages.sqlcipher3.dist
- python314Packages.sqlcipher3
- python314Packages.sqlcipher3-binary
- python314Packages.sqlcipher3-binary.dist
- python314Packages.sqlcipher3-wheels
- python314Packages.sqlcipher3-wheels.dist
- python314Packages.sqlcipher3.dist
- signal-export
- signal-export.dist

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.sqlcipher3
- python313Packages.sqlcipher3-binary
- python313Packages.sqlcipher3-binary.dist
- python313Packages.sqlcipher3-wheels
- python313Packages.sqlcipher3-wheels.dist
- python313Packages.sqlcipher3.dist
- python314Packages.sqlcipher3
- python314Packages.sqlcipher3-binary
- python314Packages.sqlcipher3-binary.dist
- python314Packages.sqlcipher3-wheels
- python314Packages.sqlcipher3-wheels.dist
- python314Packages.sqlcipher3.dist
- signal-export
- signal-export.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- python313Packages.sqlcipher3
- python313Packages.sqlcipher3-binary
- python313Packages.sqlcipher3-binary.dist
- python313Packages.sqlcipher3-wheels
- python313Packages.sqlcipher3-wheels.dist
- python313Packages.sqlcipher3.dist
- python314Packages.sqlcipher3
- python314Packages.sqlcipher3-binary
- python314Packages.sqlcipher3-binary.dist
- python314Packages.sqlcipher3-wheels
- python314Packages.sqlcipher3-wheels.dist
- python314Packages.sqlcipher3.dist
- signal-export
- signal-export.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- python313Packages.sqlcipher3
- python313Packages.sqlcipher3-binary
- python313Packages.sqlcipher3-binary.dist
- python313Packages.sqlcipher3-wheels
- python313Packages.sqlcipher3-wheels.dist
- python313Packages.sqlcipher3.dist
- python314Packages.sqlcipher3
- python314Packages.sqlcipher3-binary
- python314Packages.sqlcipher3-binary.dist
- python314Packages.sqlcipher3-wheels
- python314Packages.sqlcipher3-wheels.dist
- python314Packages.sqlcipher3.dist
- signal-export
- signal-export.dist
