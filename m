From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: fix portability issue affecting musl
Date: Wed, 06 May 2026 17:19:38 +0000
Message-ID: <517247.c4390411152@nixpkgs.nixlore.dev>
In-Reply-To: <517247@nixpkgs.nixlore.dev>
References: <517247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517247#issuecomment-4390411152
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517247`
Commit: [`392134d3cb3bcb5581eb6bc6284033aa0012f6fb`](https://github.com/NixOS/nixpkgs/commit/392134d3cb3bcb5581eb6bc6284033aa0012f6fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/392134d3cb3bcb5581eb6bc6284033aa0012f6fb..pull/517247/head))
Merge: [`1f0b6087bd1003d12bc85198920b8cfd766175b8`](https://github.com/NixOS/nixpkgs/commit/1f0b6087bd1003d12bc85198920b8cfd766175b8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25435034008

---
### `x86_64-linux`

  :x: 1 package failed to build:

- why3find

  :white_check_mark: 114 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- alot
- alot.dist
- astroid
- auctex
- auctex.tex
- automysqlbackup
- cflow
- cp2k
- cp2k.dev
- cscope
- dnsdist
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- emacspeak
- framac
- haskellPackages.Agda
- haskellPackages.Agda.bin
- haskellPackages.Agda.data
- haskellPackages.Agda.doc
- haskellPackages.agda2hs
- haskellPackages.agda2hs.data
- haskellPackages.agda2hs.doc
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- haskellPackages.trexio-hs
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev
- lbdb
- lieer
- lieer.dist
- mailutils
- mailutils.debug
- meli
- mozart2
- mu
- mu.mu4e
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python313Packages.libknot
- python313Packages.libknot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python314Packages.libknot
- python314Packages.libknot.dist
- python314Packages.notmuch
- python314Packages.notmuch.dist
- python314Packages.notmuch2
- python314Packages.notmuch2.dist
- python314Packages.pycflow2dot
- python314Packages.pycflow2dot.dist
- rtags
- supercollider_scel
- trexio
- trexio.dev
- vpp
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

---

Error logs: `x86_64-linux`

why3find
<pre>@@ -9,7 +9,10 @@
   File &quot;mergesort.mlw&quot;, line 17, characters 11-16: proof failed
   Goal Mergesort.merge: ✘
     merge [VC for merge]
-  Theory mergesort.Mergesort: ✘ (4/5)
+  File &quot;mergesort.mlw&quot;, line 44, characters 11-20: proof failed
+  Goal Mergesort.mergesort: ✘
+    mergesort [VC for mergesort]
+  Theory mergesort.Mergesort: ✘ (3/5)
   Error: 1 unproved file
   Summary:
   Warning: Goal &quot;merge&quot;: tactic &#x27;split_vc&#x27; shadowed by &#x27;compute_in_goal&#x27;
Done: 99% (942/945, 3 left) (jobs: 2)

Done: 99% (943/946, 3 left, 1 failed) (jobs: 2)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 1)

Done: 99% (946/948, 2 left, 1 failed) (jobs: 0)
                                               </pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- why3find

  :white_check_mark: 111 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- alot
- alot.dist
- astroid
- auctex
- auctex.tex
- automysqlbackup
- cflow
- cscope
- dnsdist
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- emacspeak
- framac
- haskellPackages.Agda
- haskellPackages.Agda.bin
- haskellPackages.Agda.data
- haskellPackages.Agda.doc
- haskellPackages.agda2hs
- haskellPackages.agda2hs.data
- haskellPackages.agda2hs.doc
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- haskellPackages.trexio-hs
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- knot-resolver_5
- knot-resolver_5.dev
- knot-resolver_6
- knot-resolver_6.config_py
- knot-resolver_6.dev
- lbdb
- lieer
- lieer.dist
- mailutils
- mailutils.debug
- meli
- mozart2
- mu
- mu.mu4e
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python313Packages.libknot
- python313Packages.libknot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python314Packages.libknot
- python314Packages.libknot.dist
- python314Packages.notmuch
- python314Packages.notmuch.dist
- python314Packages.notmuch2
- python314Packages.notmuch2.dist
- python314Packages.pycflow2dot
- python314Packages.pycflow2dot.dist
- rtags
- supercollider_scel
- trexio
- trexio.dev
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

---

Error logs: `aarch64-linux`

why3find
<pre>@@ -9,7 +9,10 @@
   File &quot;mergesort.mlw&quot;, line 17, characters 11-16: proof failed
   Goal Mergesort.merge: ✘
     merge [VC for merge]
-  Theory mergesort.Mergesort: ✘ (4/5)
+  File &quot;mergesort.mlw&quot;, line 44, characters 11-20: proof failed
+  Goal Mergesort.mergesort: ✘
+    mergesort [VC for mergesort]
+  Theory mergesort.Mergesort: ✘ (3/5)
   Error: 1 unproved file
   Summary:
   Warning: Goal &quot;merge&quot;: tactic &#x27;split_vc&#x27; shadowed by &#x27;compute_in_goal&#x27;
Done: 99% (941/946, 5 left) (jobs: 3)

Done: 99% (943/946, 3 left, 1 failed) (jobs: 2)

Done: 99% (943/946, 3 left, 1 failed) (jobs: 1)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 1)
                                               </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- framac
- haskellPackages.trexio-hs
- meli
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- vimacs
- why3find

  :white_check_mark: 73 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- auctex
- auctex.tex
- cflow
- cscope
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-macport (emacs30-macport)
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- haskellPackages.Agda
- haskellPackages.Agda.bin
- haskellPackages.Agda.data
- haskellPackages.Agda.doc
- haskellPackages.agda2hs
- haskellPackages.agda2hs.data
- haskellPackages.agda2hs.doc
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- lbdb
- lieer
- lieer.dist
- mailutils
- mu
- mu.mu4e
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python314Packages.notmuch
- python314Packages.notmuch.dist
- python314Packages.notmuch2
- python314Packages.notmuch2.dist
- python314Packages.pycflow2dot
- python314Packages.pycflow2dot.dist
- rtags
- trexio
- trexio.dev
- why3
- why3.dev

---

Error logs: `aarch64-darwin`

framac
<pre>Done: 99% (15853/15889, 36 left) (jobs: 3)

Done: 99% (15855/15889, 34 left) (jobs: 3)

Done: 99% (15859/15889, 30 left) (jobs: 3)

Done: 99% (15861/15889, 28 left) (jobs: 3)

Done: 99% (15863/15889, 26 left) (jobs: 3)

Done: 99% (15865/15889, 24 left) (jobs: 3)

Done: 99% (15871/15889, 18 left) (jobs: 3)

Done: 99% (15876/15889, 13 left) (jobs: 3)

Done: 99% (15886/15889, 3 left) (jobs: 1)

Installing Frama-C to /nix/store/xnwx7dmnaaikczkcaqk3v7b00bfbl67a-frama-c-31.0
 Copying and relocating files...make: *** [share/Makefile.installation:82: install] Error 1</pre>

haskellPackages.trexio-hs
<pre>[2 of 8] Compiling TREXIO.Internal.Marshaller ( src/TREXIO/Internal/Marshaller.hs, dist/build/TREXIO/Internal/Marshaller.o, dist/build/TREXIO/Internal/Marshaller.dyn_o )
[3 of 8] Compiling TREXIO.Internal.TH ( src/TREXIO/Internal/TH.hs, dist/build/TREXIO/Internal/TH.o, dist/build/TREXIO/Internal/TH.dyn_o )
[4 of 8] Compiling TREXIO.LowLevel.Scheme ( src/TREXIO/LowLevel/Scheme.hs, dist/build/TREXIO/LowLevel/Scheme.o, dist/build/TREXIO/LowLevel/Scheme.dyn_o )
src/TREXIO/LowLevel/Scheme.hs:22:10: error: [8;;https://errors.haskell.org/messages/GHC-87897GHC-878978;;]
    • Exception when trying to run compile-time code:
        Received ExitFailure 127 when running
Shell command: gcc -E /nix/build/nix-19364-124013368/trexio74064-0.c
Standard error:

/bin/sh: gcc: command not found

      Code: (do trexio &lt;- runIO getJsonSpec
                lift trexio)
    • In the untyped splice:
        $(do trexio &lt;- runIO getJsonSpec
             lift trexio)
   |
22 | scheme = $(do
   |          ^^^^...
</pre>

meli
<pre>
---- test_imap_watch stdout ----

thread &#x27;test_imap_watch&#x27; (2293159) panicked at /nix/build/nix-19364-124013347/meli-0.8.13-vendor/source-registry-0/rusty-fork-0.3.0/src/fork_test.rs:135:9:
child exited unsuccessfully with exit status: 70
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

running 1 test

thread &#x27;test_imap_watch&#x27; (2293163) panicked at melib/tests/imap/main.rs:751:60:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_imap_watch

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p melib --test imap`</pre>

why3find
<pre>File &quot;tests/replay.t/run.t&quot;, line 1, characters 0-0:
(cd _build/default &amp;&amp; /nix/store/ckx0pqn935algz20fpw2h588xr012mnh-diffutils-3.12/bin/diff -u tests/replay.t/run.t tests/replay.t/run.t.corrected)
--- tests/replay.t/run.t	1970-01-01 00:00:01.000000000 +0000
+++ tests/replay.t/run.t.corrected	2026-05-06 16:50:50.644787958 +0000
@@ -9,7 +9,10 @@
   File &quot;mergesort.mlw&quot;, line 17, characters 11-16: proof failed
   Goal Mergesort.merge: ✘
     merge [VC for merge]
-  Theory mergesort.Mergesort: ✘ (4/5)
+  File &quot;mergesort.mlw&quot;, line 44, characters 11-20: proof failed
+  Goal Mergesort.mergesort: ✘
+    mergesort [VC for mergesort]
+  Theory mergesort.Mergesort: ✘ (3/5)
   Error: 1 unproved file
   Summary:
   Warning: Goal &quot;merge&quot;: tactic &#x27;split_vc&#x27; shadowed by &#x27;compute_in_goal&#x27;
Done: 99% (941/945, 4 left) (jobs: 3)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 1)
                                               </pre>
