From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{qscintilla,pyqt6-qscintilla}: update attribute name and pname to match python metadata
Date: Thu, 23 Jul 2026 22:16:59 +0000
Message-ID: <544955.c5064082355@nixpkgs.nixlore.dev>
In-Reply-To: <544955@nixpkgs.nixlore.dev>
References: <544955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544955#issuecomment-5064082355
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544955`
Commit: [`c44e30e93b24730834a1ebe45d0236c435b073d4`](https://github.com/NixOS/nixpkgs/commit/c44e30e93b24730834a1ebe45d0236c435b073d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c44e30e93b24730834a1ebe45d0236c435b073d4..pull/544955/head))
Merge: [`963e255d6d66d72ae8569c6d14d9dc3f705893c5`](https://github.com/NixOS/nixpkgs/commit/963e255d6d66d72ae8569c6d14d9dc3f705893c5)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30034117731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/96mrdxg5va1njd7zgqdp2q3k090av7a2-qgis-unwrapped-4.0.3-man \
  /nix/store/c4nvx3j68jj12vhaa6i5n32nbnk88qpp-python3.14-qscintilla-2.14.1 \
  /nix/store/miyxx6y1jaqm7sd8si5y9v5z584fxsgn-python3.14-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/r85c9dq61jp3vq0f46n66riy94z9pb8v-python3.13-pyqt6-qscintilla-2.14.1 \
  /nix/store/2x7x3hlxlci86a63r7zsravqr1fvifsf-python3.13-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/ncxzghk6rw2mdcv92x8ixyjz9nvhw9dw-qgis-4.0.3 \
  /nix/store/ji37lwa3cs58c8bv80cbbhj79id27dpn-python3.13-qscintilla-2.14.1 \
  /nix/store/z6nxxsx2vjr4mm0dsbivm2mg5y4zan4s-python3.14-qscintilla-2.14.1-dist \
  /nix/store/lm77k748618d086jpmp8jp3nbj3yp270-qgis-ltr-3.44.11 \
  /nix/store/xpadiq2br8bnqgfcp83rma5w7kbnzj39-qgis-ltr-unwrapped-3.44.11-man \
  /nix/store/6f603jsyk3lkvy8wwcz3l0jgm0aclc6d-python3.13-qscintilla-2.14.1-dist \
  /nix/store/7k3kjb83z7vjxkz45ykga6vh1y75sqwi-python3.14-pyqt6-qscintilla-2.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/p33v87by5vkw0aax0jwqdjbw83lyf0a5-qgis-ltr-unwrapped-3.44.11-man \
  /nix/store/r5l4pifrx4kdv6y512ib0vp56hl0q6z3-python3.13-pyqt6-qscintilla-2.14.1 \
  /nix/store/z5x42v7a7lxslgrczwqbczad26r7b3hv-qgis-unwrapped-4.0.3-man \
  /nix/store/krhvjjvnp04rbbbmi1smpxr7nka9p343-python3.14-qscintilla-2.14.1-dist \
  /nix/store/kra8ms65nm5niyv2ckkf3v8nyjdpnv8y-python3.13-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/66cq5ngfggd88ykskq0bl88ac0ch99k3-python3.14-pyqt6-qscintilla-2.14.1 \
  /nix/store/5rnxwqavyv6bnbji4035s3c968dsprwd-qgis-4.0.3 \
  /nix/store/hgjb7ac1k9z1wrgxmwznvrgkvilc7418-python3.13-qscintilla-2.14.1 \
  /nix/store/76chbnzjjpzr6qm7dxrjbwl4phyk5gpl-qgis-ltr-3.44.11 \
  /nix/store/k5ypyhfrigamlljqdzsr2da1hbs22pg1-python3.14-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/hlxv1y3j0brn0vi45w04an0pv55sfhxb-python3.13-qscintilla-2.14.1-dist \
  /nix/store/3d02aah19r1w878qs0xg8dp41f5v99q7-python3.14-qscintilla-2.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qp7i6vq7c8i29m1n7b2b5l5ahp7g5h3b-python3.13-qscintilla-2.14.1 \
  /nix/store/lfsal2lxrkgf3ypwmd0rwfp7bzh6lqca-python3.14-qscintilla-2.14.1-dist \
  /nix/store/gahgmph96b7pnqsns4a62j5nrhrrj33m-qgis-ltr-3.44.11 \
  /nix/store/dydhrcg6yaiij1kc6gjccm5kf2n0c2yc-python3.14-qscintilla-2.14.1 \
  /nix/store/wr5p0rxnshrhapsl6d523i6bqr4ha11k-python3.13-qscintilla-2.14.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tortoisehg

  :white_check_mark: 6 packages built:

- python313Packages.qscintilla (python313Packages.qscintilla-qt5)
- python313Packages.qscintilla-qt6
- python314Packages.qscintilla (python314Packages.qscintilla-qt5)
- python314Packages.qscintilla-qt6
- qgis
- qgis-ltr

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tortoisehg

  :white_check_mark: 6 packages built:

- python313Packages.qscintilla (python313Packages.qscintilla-qt5)
- python313Packages.qscintilla-qt6
- python314Packages.qscintilla (python314Packages.qscintilla-qt5)
- python314Packages.qscintilla-qt6
- qgis
- qgis-ltr

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- python313Packages.qscintilla-qt6
- python314Packages.qscintilla-qt6
- qgis

  :white_check_mark: 3 packages built:

- python313Packages.qscintilla (python313Packages.qscintilla-qt5)
- python314Packages.qscintilla (python314Packages.qscintilla-qt5)
- qgis-ltr
