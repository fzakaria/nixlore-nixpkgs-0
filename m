From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix .dir-locals.el arbitrary code execution
Date: Sat, 14 Nov 2026 17:41:40 +0000
Message-ID: <587956.c6881621828@nixpkgs.nixlore.dev>
In-Reply-To: <587956@nixpkgs.nixlore.dev>
References: <587956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587956#issuecomment-6881621828
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587956`
Commit: `b8a3dd6fcd6f3ee3e33b9f2975e994b435b3975f`

---
### `x86_64-linux`

  ❌ 20 packages failed to build:

- aerc
- alot
- afew
- haskellPackages.notmuch
- mujmap
- meli
- notmuch
- notmuch-addrlookup
- notifymuch
- notmuch-mailmover
- muchsync
- astroid
- neomutt
- python313Packages.notmuch2
- python314Packages.notmuch2
- python313Packages.notmuch
- why3find
- python314Packages.notmuch
- lieer
- vimPlugins.notmuch-vim

  ✅ 60 packages built:

- agdaPackages.standard-library-meta
- agdaPackages._1lab
- agdaPackages.cubical
- agdaPackages.agda-prelude
- cflow
- cscope
- agdaPackages.functional-linear-algebra
- agdaPackages.agdarsec
- emacs (emacs31)
- dnsdist
- emacs-lsp-booster
- emacs-nox (emacs31-nox)
- agdaPackages.standard-library-classes
- agdaPackages.standard-library
- agdaPackages.cubical-mini
- agdaPackages.generics
- agda (agdaPackages.agda)
- haskellPackages.Agda
- agdaPackages.agda-categories
- haskellPackages.agda2hs
- haskellPackages.trexio-hs
- idutils
- agdaPackages.agda2hs-base
- easycrypt
- cp2k
- knot-resolver_6
- knot-dns
- auctex
- mozart2
- mu
- frama-c
- emacs-pgtk (emacs31-pgtk)
- knot-resolver_5
- nam-shub-of-enki
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ovn
- python313Packages.libknot
- lbdb
- knot-resolver-manager_6
- python314Packages.libknot
- rtags
- prometheus-knot-exporter
- trexio
- python314Packages.tblite
- tblite
- why3
- vpp
- xdp-tools
- python313Packages.tblite
- xtb
- emacs-gtk (emacs31-gtk3)
- supercollider_scel
- emacspeak
- python313Packages.pycflow2dot
- pycflow2dot
- python314Packages.pycflow2dot
- frama-c-gui

---

notmuch
<pre> PASS   checkout (git.safe_fraction)
 PASS   checkout
 PASS   archive
 PASS   status
 PASS   status (global config argument)
 PASS   fetch
 PASS   merge
 PASS   push
 PASS   reset
 PASS   reset (require force for large change)
FATAL: /build/notmuch-0.40/test/T850-git.sh: interrupted by signal 15

&#x27;/build/notmuch-0.40/test/test-results/T850-git&#x27; does not exist!
Notmuch test suite complete.
1851/1862 tests passed.
11 broken tests failed as expected.
All tests in 2 files skipped.
1 test failed to report results.
ERROR: some tests failed; first failed returned error code 124
make: *** [test/Makefile.local:75: test] Error 1</pre>

why3find
<pre>   File &quot;mergesort.mlw&quot;, line 17, characters 11-16: proof failed
   Goal Mergesort.merge: ✘
     merge [VC for merge]
-  Theory mergesort.Mergesort: ✘ (4/5)
+  File &quot;mergesort.mlw&quot;, line 32, characters 11-16: proof failed
+  Goal Mergesort.split: ✘
+    split [VC for split]
+  File &quot;mergesort.mlw&quot;, line 44, characters 11-20: proof failed
+  Goal Mergesort.mergesort: ✘
+    mergesort [VC for mergesort]
+  Theory mergesort.Mergesort: ✘ (2/5)
   Error: 1 unproved file
   Summary:
   Warning: Goal &quot;merge&quot;: tactic &#x27;split_vc&#x27; shadowed by &#x27;compute_in_goal&#x27;
Done: 99% (944/946, 2 left) (jobs: 1)

Done: 99% (944/946, 2 left, 1 failed) (jobs: 1)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 0)
                                               </pre>
