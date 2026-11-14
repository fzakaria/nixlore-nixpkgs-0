From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix .dir-locals.el arbitrary code execution
Date: Sat, 14 Nov 2026 09:46:56 +0000
Message-ID: <587956.c6875437839@nixpkgs.nixlore.dev>
In-Reply-To: <587956@nixpkgs.nixlore.dev>
References: <587956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587956#issuecomment-6875437839
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587956`
Commit: `0005cfc2b86213819359988cb5e7d564efc95344`

---
### `x86_64-linux`

  ❌ 19 packages failed to build:

- aerc
- afew
- alot
- meli
- muchsync
- mujmap
- notifymuch
- notmuch
- haskellPackages.notmuch
- notmuch-addrlookup
- notmuch-mailmover
- astroid
- neomutt
- python313Packages.notmuch
- python314Packages.notmuch2
- python314Packages.notmuch
- python313Packages.notmuch2
- lieer
- vimPlugins.notmuch-vim

  ✅ 61 packages built:

- agda (agdaPackages.agda)
- agdaPackages.standard-library-meta
- agdaPackages.agda-prelude
- agdaPackages.generics
- cflow
- cscope
- agdaPackages.agda-categories
- agdaPackages.standard-library-classes
- emacs (emacs31)
- agdaPackages.cubical
- emacs-lsp-booster
- agdaPackages.functional-linear-algebra
- emacs-nox (emacs31-nox)
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.standard-library
- agdaPackages._1lab
- easycrypt
- haskellPackages.Agda
- haskellPackages.agda2hs
- agdaPackages.cubical-mini
- idutils
- haskellPackages.trexio-hs
- cp2k
- dnsdist
- knot-resolver_5
- knot-resolver_6
- auctex
- mu
- frama-c
- mozart2
- knot-dns
- nam-shub-of-enki
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- knot-resolver-manager_6
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- emacs-gtk (emacs31-gtk3)
- ovn
- lbdb
- emacs-pgtk (emacs31-pgtk)
- python314Packages.libknot
- python313Packages.libknot
- rtags
- python314Packages.tblite
- trexio
- tblite
- python313Packages.tblite
- vpp
- xdp-tools
- xtb
- emacspeak
- prometheus-knot-exporter
- pycflow2dot
- why3find
- why3
- python313Packages.pycflow2dot
- python314Packages.pycflow2dot
- supercollider_scel
- frama-c-gui

---

notmuch
<pre> PASS   init, configured location
 PASS   configured tag prefix
 PASS   default version is 1
 PASS   illegal version
 PASS   init version=0
 PASS   initial commit version=0
 PASS   second commit repo=0
 PASS   checkout repo=0
 PASS   init version=1
 PASS   initial commit version=1
 PASS   second commit repo=1
 PASS   checkout repo=1

Notmuch test suite complete.
1902/1914 tests passed.
11 broken tests failed as expected.
1 test failed.
All tests in 2 files skipped.
ERROR: some tests failed; first failed returned error code 1
make: *** [test/Makefile.local:75: test] Error 1</pre>
