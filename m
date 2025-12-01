From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ocaml=5Fpcre:_8.0.4_=E2=86=92_8.0?= =?utf-8?q?.5?=
Date: Mon, 01 Dec 2025 17:42:43 +0000
Message-ID: <465689.c3597969016@nixpkgs.nixlore.dev>
In-Reply-To: <465689@nixpkgs.nixlore.dev>
References: <465689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465689#issuecomment-3597969016
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465689`
Commit: [`d8b075ebb4692b8dac9af12c98db4016c5ea4854`](https://github.com/NixOS/nixpkgs/commit/d8b075ebb4692b8dac9af12c98db4016c5ea4854) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8b075ebb4692b8dac9af12c98db4016c5ea4854..pull/465689/head))
Merge: [`8e1a07c592f1c5c1895284700f77100abe714c83`](https://github.com/NixOS/nixpkgs/commit/8e1a07c592f1c5c1895284700f77100abe714c83)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/19826324084

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :white_check_mark: 5 packages built:

- ocamlPackages.inifiles
- ocamlPackages.janestreet_csv (ocamlPackages.janeStreet.janestreet_csv)
- patdiff (ocamlPackages.patdiff)
- ocamlPackages.mparser-pcre
- ocamlPackages.ocaml_pcre

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- ocamlPackages.inifiles
- ocamlPackages.janestreet_csv (ocamlPackages.janeStreet.janestreet_csv)
- patdiff (ocamlPackages.patdiff)
- ocamlPackages.mparser-pcre
- ocamlPackages.ocaml_pcre
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- coccinelle
- cvehound
- cvehound.dist
- ocamlPackages.inifiles
- ocamlPackages.janestreet_csv (ocamlPackages.janeStreet.janestreet_csv)
- patdiff (ocamlPackages.patdiff)
- ocamlPackages.mparser-pcre
- ocamlPackages.ocaml_pcre
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- coccinelle
- cvehound
- cvehound.dist
- ocamlPackages.inifiles
- ocamlPackages.janestreet_csv (ocamlPackages.janeStreet.janestreet_csv)
- patdiff (ocamlPackages.patdiff)
- ocamlPackages.mparser-pcre
- ocamlPackages.ocaml_pcre
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
