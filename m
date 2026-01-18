From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.iterable-io: 1.0.0 -> 1.0.1
Date: Sun, 18 Jan 2026 17:22:45 +0000
Message-ID: <479634.c3765517521@nixpkgs.nixlore.dev>
In-Reply-To: <479634@nixpkgs.nixlore.dev>
References: <479634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479634#issuecomment-3765517521
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479634`
Commit: [`27367015b7eba0bd0204ee2f7313b39ff3d56585`](https://github.com/NixOS/nixpkgs/commit/27367015b7eba0bd0204ee2f7313b39ff3d56585) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27367015b7eba0bd0204ee2f7313b39ff3d56585..pull/479634/head))
Merge: [`effd8a08f1173b215377cab53dd035ac75e6450e`](https://github.com/NixOS/nixpkgs/commit/effd8a08f1173b215377cab53dd035ac75e6450e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21115571270

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479634-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rsagsd1q0zkkb0xar7cxshdvvaxiv3kn-gnome-keysign-1.3.0 \
  /nix/store/x63jyik2bpqvs6ws1i077x09bn19akr8-gnome-keysign-1.3.0-dist \
  /nix/store/da38rjcvfy9mswpvg4pcph642260lm7v-python3.13-magic-wormhole-0.21.1 \
  /nix/store/3mf8x8pc1zip4gaj0zp2rxf1y61hb4gp-python3.13-magic-wormhole-0.21.1-dist \
  /nix/store/s4p95sivcpw7a778y3pkl1wjac1n2hq6-python3.13-iterable-io-1.0.1 \
  /nix/store/5jayg6vla3x8a3wvjccnbii8xzskfc2n-python3.13-iterable-io-1.0.1-dist \
  /nix/store/c3rkkf3i22ynwyf9mk5w1867rxl34y2k-python3.14-iterable-io-1.0.1 \
  /nix/store/zfj07mqhf5hck7xplgizw4fsxw7mg172-python3.14-iterable-io-1.0.1-dist \
  /nix/store/n21sc093nj7xfi5n6avhjkhj936k7cn5-tahoe-lafs-1.20.0-unstable-2025-10-12 \
  /nix/store/i8sv6n5j84w919lmjymn256q973kag4h-tahoe-lafs-1.20.0-unstable-2025-10-12-dist \
  /nix/store/ndr5jgxzvfz90g8gcn180i8b5lafs4a3-tahoe-lafs-1.20.0-unstable-2025-10-12-doc \
  /nix/store/j4q8f357j472qbqw0r7j6qfz8vjg9m8r-tahoe-lafs-1.20.0-unstable-2025-10-12-info \
  /nix/store/ccrbp7i2zvxyvw3bknrp9zgj4baynylx-tahoe-lafs-1.20.0-unstable-2025-10-12-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479634-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6bqm9vzpbx74fj4rl9asv4vzn2gm7mzr-gnome-keysign-1.3.0 \
  /nix/store/hp3zcjkr8vh5affzniz2j35l7y70ka84-gnome-keysign-1.3.0-dist \
  /nix/store/n1aa3izjx8ym2f0vwn4vnwiai9qc5g0h-python3.13-magic-wormhole-0.21.1 \
  /nix/store/z26yihdgzk9jr0a0dp54w9mh6m77d0bp-python3.13-magic-wormhole-0.21.1-dist \
  /nix/store/yryscfqr4kcjm5fa8cn81mxvzkz2nmyv-python3.13-iterable-io-1.0.1 \
  /nix/store/zmbrkli4g7n3l91m7sf7phaw9kmgp077-python3.13-iterable-io-1.0.1-dist \
  /nix/store/pfcsxw5jazm5fa2v48r974wc6pdpxvly-python3.14-iterable-io-1.0.1 \
  /nix/store/djisk9n2n3lnxg0q40rpzmgn6j390a6c-python3.14-iterable-io-1.0.1-dist \
  /nix/store/0cylwjfhlg77x97ma4gmyzwxkjzfl91g-tahoe-lafs-1.20.0-unstable-2025-10-12 \
  /nix/store/xlnmjmr7zdxq0598l1isll8yqa2ich1q-tahoe-lafs-1.20.0-unstable-2025-10-12-dist \
  /nix/store/61hh529hg634an3h5gcadw6sc9v50ixy-tahoe-lafs-1.20.0-unstable-2025-10-12-doc \
  /nix/store/vgnf8f7b9m8pw2v3cn0qg4rzs6y3i2wd-tahoe-lafs-1.20.0-unstable-2025-10-12-info \
  /nix/store/wzfma5dvish2f4qb3b3diz9f2i892rn8-tahoe-lafs-1.20.0-unstable-2025-10-12-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479634-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g7mwj057699plfbvdsd1dxjinyn7wh38-python3.13-iterable-io-1.0.1 \
  /nix/store/94xjbbsajhmhrm7dc4ps7fzilz0hzlsg-python3.13-iterable-io-1.0.1-dist \
  /nix/store/dmb695nil92d3hk8s58y9h852awf712x-python3.14-iterable-io-1.0.1 \
  /nix/store/w7nk3drhzhzzvpsiszd50zjkjpk6nkxb-python3.14-iterable-io-1.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479634-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g9yhf9q8319iwfw0mfx2766z54llxay2-python3.13-magic-wormhole-0.21.1 \
  /nix/store/cjdvzgqw9ni24fqa2hv11zrvv8z264h2-python3.13-magic-wormhole-0.21.1-dist \
  /nix/store/hikcsic9mfcqqkr5hy2mpwfcy5xwk49l-python3.13-iterable-io-1.0.1 \
  /nix/store/gzrqaparj0f73i783zrpj7zxxk9fapvy-python3.13-iterable-io-1.0.1-dist \
  /nix/store/kchlhf68q2sb3dangbad72lfrvskbkp0-python3.14-iterable-io-1.0.1 \
  /nix/store/1gsllk7c4lbjc54zy7vf8k8dg9yb8ckh-python3.14-iterable-io-1.0.1-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.magic-wormhole
- python314Packages.magic-wormhole.dist

  :white_check_mark: 13 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.iterable-io
- python313Packages.iterable-io.dist
- python314Packages.iterable-io
- python314Packages.iterable-io.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.magic-wormhole
- python314Packages.magic-wormhole.dist

  :white_check_mark: 13 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.iterable-io
- python313Packages.iterable-io.dist
- python314Packages.iterable-io
- python314Packages.iterable-io.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole.dist

  :white_check_mark: 4 packages built:

- python313Packages.iterable-io
- python313Packages.iterable-io.dist
- python314Packages.iterable-io
- python314Packages.iterable-io.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.magic-wormhole
- python314Packages.magic-wormhole.dist

  :white_check_mark: 6 packages built:

- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.iterable-io
- python313Packages.iterable-io.dist
- python314Packages.iterable-io
- python314Packages.iterable-io.dist
