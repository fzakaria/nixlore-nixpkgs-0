From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsasl: 2.2.2 -> 2.2.3
Date: Mon, 01 Jun 2026 06:23:24 +0000
Message-ID: <519990.c4590065453@nixpkgs.nixlore.dev>
In-Reply-To: <519990@nixpkgs.nixlore.dev>
References: <519990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519990#issuecomment-4590065453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519990`
Commit: `51fa6640319cf2e3acdac60f21e4e555fd1f2793`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- framac
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 1 package failed to build:

- why3find

  :white_check_mark: 87 packages built:

- aerc
- afew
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
- astroid
- auctex
- automysqlbackup
- cflow
- chiaki-ng
- cp2k
- cscope
- curlFull
- dico
- dnsdist
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- emacspeak
- gobby
- gsasl
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.gsasl
- haskellPackages.notmuch
- haskellPackages.trexio-hs
- idutils
- knobkraft-orm
- knot-dns
- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6
- ladybird
- lbdb
- libinfinity
- lieer
- macaulay2
- mailutils
- meli
- mozart2
- mpop
- msmtp
- mu
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch (vimPlugins.notmuch-vim)
- notmuch-addrlookup
- notmuch-mailmover
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ovn
- pokerth
- pokerth-server
- prometheus-knot-exporter
- pycflow2dot (python313Packages.pycflow2dot)
- python313Packages.libknot
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.libknot
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.pycflow2dot
- rtags
- supercollider_scel
- tests.pkg-config.defaultPkgConfigPackages.libgsasl
- trexio
- vmime
- vpp
- why3
- xdp-tools
- zepp-simulator

---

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
Done: 99% (945/947, 2 left) (jobs: 1)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 1)

Done: 99% (945/947, 2 left, 1 failed) (jobs: 0)
                                               </pre>
