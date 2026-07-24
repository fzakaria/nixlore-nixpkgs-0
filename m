From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{qscintilla,pyqt6-qscintilla}: update attribute name and pname to match python metadata
Date: Fri, 24 Jul 2026 14:39:14 +0000
Message-ID: <544955.c5071063751@nixpkgs.nixlore.dev>
In-Reply-To: <544955@nixpkgs.nixlore.dev>
References: <544955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544955#issuecomment-5071063751
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544955`
Commit: [`e3110eb3100d55bedb74af5b100746bc77413732`](https://github.com/NixOS/nixpkgs/commit/e3110eb3100d55bedb74af5b100746bc77413732) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3110eb3100d55bedb74af5b100746bc77413732..pull/544955/head))
Merge: [`001f992d04db6b6e6417074b112c9c245072d5a4`](https://github.com/NixOS/nixpkgs/commit/001f992d04db6b6e6417074b112c9c245072d5a4)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30085542059/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/r85c9dq61jp3vq0f46n66riy94z9pb8v-python3.13-pyqt6-qscintilla-2.14.1 \
  /nix/store/3ijvzp85kf0j04g5q6hqakkw5qbyrjk5-qgis-unwrapped-4.0.3-man \
  /nix/store/c4nvx3j68jj12vhaa6i5n32nbnk88qpp-python3.14-qscintilla-2.14.1 \
  /nix/store/rwa1v6y3dl1c0kd6h3nm2qmqr8p841w5-qgis-4.0.3 \
  /nix/store/ji37lwa3cs58c8bv80cbbhj79id27dpn-python3.13-qscintilla-2.14.1 \
  /nix/store/miyxx6y1jaqm7sd8si5y9v5z584fxsgn-python3.14-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/z6nxxsx2vjr4mm0dsbivm2mg5y4zan4s-python3.14-qscintilla-2.14.1-dist \
  /nix/store/7k3kjb83z7vjxkz45ykga6vh1y75sqwi-python3.14-pyqt6-qscintilla-2.14.1 \
  /nix/store/x48gmn1vis3s4dlmxpc22w9lwp184sif-qgis-ltr-3.44.11 \
  /nix/store/2x7x3hlxlci86a63r7zsravqr1fvifsf-python3.13-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/6namzy1q1lrih23w35bxglb98a5zf0h7-qgis-ltr-unwrapped-3.44.11-man \
  /nix/store/6f603jsyk3lkvy8wwcz3l0jgm0aclc6d-python3.13-qscintilla-2.14.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/krhvjjvnp04rbbbmi1smpxr7nka9p343-python3.14-qscintilla-2.14.1-dist \
  /nix/store/hgjb7ac1k9z1wrgxmwznvrgkvilc7418-python3.13-qscintilla-2.14.1 \
  /nix/store/k5ypyhfrigamlljqdzsr2da1hbs22pg1-python3.14-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/5dvylb8b7hcqsxawd8k68wmvgd4nb25v-qgis-4.0.3 \
  /nix/store/66cq5ngfggd88ykskq0bl88ac0ch99k3-python3.14-pyqt6-qscintilla-2.14.1 \
  /nix/store/62xskxifj65xq80rkza2fmra4irhns41-qgis-ltr-unwrapped-3.44.11-man \
  /nix/store/r5l4pifrx4kdv6y512ib0vp56hl0q6z3-python3.13-pyqt6-qscintilla-2.14.1 \
  /nix/store/hlxv1y3j0brn0vi45w04an0pv55sfhxb-python3.13-qscintilla-2.14.1-dist \
  /nix/store/xjgidw71h5df4d13iqbjq9mi0ikn7l99-qgis-ltr-3.44.11 \
  /nix/store/3d02aah19r1w878qs0xg8dp41f5v99q7-python3.14-qscintilla-2.14.1 \
  /nix/store/kra8ms65nm5niyv2ckkf3v8nyjdpnv8y-python3.13-pyqt6-qscintilla-2.14.1-dist \
  /nix/store/9sh5gmdq48gpbw4jyzvl6i2q09vlg8kc-qgis-unwrapped-4.0.3-man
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
  /nix/store/521jmqifgyizwnf067jdj22ncalhr6g5-qgis-ltr-3.44.11 \
  /nix/store/dydhrcg6yaiij1kc6gjccm5kf2n0c2yc-python3.14-qscintilla-2.14.1 \
  /nix/store/wr5p0rxnshrhapsl6d523i6bqr4ha11k-python3.13-qscintilla-2.14.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tortoisehg

  :white_check_mark: 6 packages built:

- python313Packages.pyqt6-qscintilla
- python313Packages.qscintilla
- python314Packages.pyqt6-qscintilla
- python314Packages.qscintilla
- qgis
- qgis-ltr

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tortoisehg

  :white_check_mark: 6 packages built:

- python313Packages.pyqt6-qscintilla
- python313Packages.qscintilla
- python314Packages.pyqt6-qscintilla
- python314Packages.qscintilla
- qgis
- qgis-ltr

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- python313Packages.pyqt6-qscintilla
- python314Packages.pyqt6-qscintilla
- qgis

  :white_check_mark: 3 packages built:

- python313Packages.qscintilla
- python314Packages.qscintilla
- qgis-ltr
