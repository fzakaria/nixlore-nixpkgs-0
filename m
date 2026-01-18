From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magic-wormhole: 0.21.1 -> 0.22.0
Date: Sun, 18 Jan 2026 17:38:50 +0000
Message-ID: <476245.c3765532619@nixpkgs.nixlore.dev>
In-Reply-To: <476245@nixpkgs.nixlore.dev>
References: <476245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476245#issuecomment-3765532619
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476245`
Commit: [`c4df0fd7af1964f4e9d93d232fcbb7596b71aa88`](https://github.com/NixOS/nixpkgs/commit/c4df0fd7af1964f4e9d93d232fcbb7596b71aa88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4df0fd7af1964f4e9d93d232fcbb7596b71aa88..pull/476245/head))
Merge: [`7ac3fa7866cfaa51197d60530710a7f670dc3748`](https://github.com/NixOS/nixpkgs/commit/7ac3fa7866cfaa51197d60530710a7f670dc3748)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21115799219

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476245-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/grnlj4irh5jjbzchn9m9a9sfdrd4xnc6-gnome-keysign-1.3.0 \
  /nix/store/pjqmp31qdjr99g5iixp1sr1qia8jg186-gnome-keysign-1.3.0-dist \
  /nix/store/lxp56mqljbp3r9hlpr4kb7w2w8rjg66i-python3.13-magic-wormhole-0.22.0 \
  /nix/store/i50pndgjr88mssmnb8d0h0yqi2vqb55g-python3.13-magic-wormhole-0.22.0-dist \
  /nix/store/y2daxrj2vazywa6pqk8ppsv4pln0lip9-tahoe-lafs-1.20.0-unstable-2025-10-12 \
  /nix/store/3kcxz620jjrnlxaiqzhxwc17pn7amrv2-tahoe-lafs-1.20.0-unstable-2025-10-12-dist \
  /nix/store/c6yifd028wh7p8ksmawfnlz1m77jpvbb-tahoe-lafs-1.20.0-unstable-2025-10-12-doc \
  /nix/store/phfgbvkgqaxv7ls2h3ynnka46rkdqmai-tahoe-lafs-1.20.0-unstable-2025-10-12-info \
  /nix/store/s2d0sl6m2fll8ggjcy99c9jzwwdvwf3y-tahoe-lafs-1.20.0-unstable-2025-10-12-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476245-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sxyp3aazs2yasvdl0l4045rvwy33202m-gnome-keysign-1.3.0 \
  /nix/store/8c3hv1nxx7cw6hbpjfx50vgagcr1y1v2-gnome-keysign-1.3.0-dist \
  /nix/store/ywjw0h78ijcqljich6b43r576ynb03qa-python3.13-magic-wormhole-0.22.0 \
  /nix/store/1j21hxrzhh2rz8icgaiy4cs97dcyqiq5-python3.13-magic-wormhole-0.22.0-dist \
  /nix/store/vjlrw5ai4623vaj4ks4z60c6hwgmk0r9-tahoe-lafs-1.20.0-unstable-2025-10-12 \
  /nix/store/1y3snn2bsnppz11l0ikha7xr9h05pdjh-tahoe-lafs-1.20.0-unstable-2025-10-12-dist \
  /nix/store/9j9kybzyzbk33fspjxbpkzjk9sd6g8fn-tahoe-lafs-1.20.0-unstable-2025-10-12-doc \
  /nix/store/m1kvk084afix20n0805r8bp97ggzd043-tahoe-lafs-1.20.0-unstable-2025-10-12-info \
  /nix/store/kgh2j12m8q0ar9vqzkyi5b1x6ymarxk5-tahoe-lafs-1.20.0-unstable-2025-10-12-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476245-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4m8v76ijb9nljf1zm8vrizhyna5pdb1k-python3.13-magic-wormhole-0.22.0 \
  /nix/store/kh3l461hf4l0nppzzbgy8klhk7r6r9ps-python3.13-magic-wormhole-0.22.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.magic-wormhole
- python314Packages.magic-wormhole.dist

  :white_check_mark: 9 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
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

  :white_check_mark: 9 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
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

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.magic-wormhole
- python314Packages.magic-wormhole.dist

  :white_check_mark: 2 packages built:

- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
