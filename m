From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: enable structuredAttrs
Date: Thu, 26 Nov 2026 20:48:58 +0000
Message-ID: <593798.c7203101280@nixpkgs.nixlore.dev>
In-Reply-To: <593798@nixpkgs.nixlore.dev>
References: <593798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593798#issuecomment-7203101280
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593798`
Commit: `e5dbda3dac186c360afbf35b786bf3724e18fda0`

---
### `x86_64-linux`

  ❌ 80 packages failed to build:

- aerc
- afew
- agda (agdaPackages.agda)
- agdaPackages.agda-categories
- agdaPackages.standard-library
- agdaPackages.standard-library-classes
- agdaPackages.standard-library-meta
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.agda2hs-base
- cflow
- agdaPackages._1lab
- cscope
- agdaPackages.agda-prelude
- agdaPackages.generics
- emacs (emacs31)
- agdaPackages.functional-linear-algebra
- emacs-lsp-booster
- emacs-nox (emacs31-nox)
- alot
- dnsdist
- agdaPackages.cubical-mini
- easycrypt
- cp2k
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.notmuch
- auctex
- idutils
- haskellPackages.trexio-hs
- emacs-gtk (emacs31-gtk3)
- astroid
- emacs-pgtk (emacs31-pgtk)
- meli
- mozart2
- mu
- muchsync
- mujmap
- knot-dns
- frama-c
- neomutt
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notifymuch
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- knot-resolver_6
- knot-resolver_5
- ovn
- python313Packages.libknot
- nam-shub-of-enki
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.libknot
- python314Packages.notmuch
- python314Packages.notmuch2
- python313Packages.tblite
- python313Packages.pycflow2dot
- rtags
- lbdb
- tblite
- trexio
- pycflow2dot
- vpp
- lieer
- why3
- xdp-tools
- python314Packages.pycflow2dot
- supercollider_scel
- emacspeak
- prometheus-knot-exporter
- knot-resolver-manager_6
- xtb
- vimPlugins.notmuch-vim
- why3find
- frama-c-gui
- python314Packages.tblite

  ✅ 2 packages built:

- automysqlbackup
- mailutils

---

Error logs: `x86_64-linux`

emacs
<pre>libgccjit.so: fatal error: : error writing to /build/libgccjit-zlEHMg/fake.s: No space left on device
compilation terminated.
make[3]: *** [Makefile:331: org/oc.elc] Error 1
make[3]: Leaving directory &#x27;/build/emacs/lisp&#x27;
make[2]: *** [Makefile:383: main-first] Error 2
make[2]: Leaving directory &#x27;/build/emacs/lisp&#x27;
make[1]: *** [Makefile:529: lisp] Error 2
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make[1]: Entering directory &#x27;/build/emacs&#x27;
***
*** &quot;make all&quot; failed with exit status 2.
***
*** You could try to:
*** - run &quot;make bootstrap&quot;, which might fix the problem
*** - run &quot;make V=1&quot;, which displays the full commands invoked by make,
***   to further investigate the problem
***
make[1]: *** [Makefile:410: advice-on-failure] Error 2
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make: *** [Makefile:366: all] Error 2</pre>

emacs-nox
<pre>libgccjit.so: fatal error: : error writing to /build/libgccjit-kPVCdZ/fake.s: No space left on device
compilation terminated.
make[3]: *** [Makefile:331: org/org-element.elc] Error 1
make[3]: Leaving directory &#x27;/build/emacs/lisp&#x27;
make[2]: *** [Makefile:383: main-first] Error 2
make[2]: Leaving directory &#x27;/build/emacs/lisp&#x27;
make[1]: *** [Makefile:529: lisp] Error 2
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make[1]: Entering directory &#x27;/build/emacs&#x27;
***
*** &quot;make all&quot; failed with exit status 2.
***
*** You could try to:
*** - run &quot;make bootstrap&quot;, which might fix the problem
*** - run &quot;make V=1&quot;, which displays the full commands invoked by make,
***   to further investigate the problem
***
make[1]: *** [Makefile:410: advice-on-failure] Error 2
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make: *** [Makefile:366: all] Error 2</pre>

emacs-gtk
<pre>  load(&quot;loadup.el&quot;)

debug-early-backtrace...done
Could not write to dump file: No space left on device, /build/emacs/src/bootstrap-emacs.pdmp
make[2]: *** [Makefile:971: bootstrap-emacs.pdmp] Error 255
make[2]: Leaving directory &#x27;/build/emacs/src&#x27;
make[1]: *** [Makefile:546: src] Error 2
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make[1]: Entering directory &#x27;/build/emacs&#x27;
***
*** &quot;make all&quot; failed with exit status 2.
***
*** You could try to:
*** - run &quot;make bootstrap&quot;, which might fix the problem
*** - run &quot;make V=1&quot;, which displays the full commands invoked by make,
***   to further investigate the problem
***
make[1]: *** [Makefile:410: advice-on-failure] Error 2
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make: *** [Makefile:366: all] Error 2</pre>

emacs-pgtk
<pre>  AR       libgnu.a
ar: libgnu.a: error reading copy-file-range.o: No space left on device
make[2]: *** [Makefile:110: libgnu.a] Error 1
make[2]: Leaving directory &#x27;/build/emacs/lib&#x27;
make[1]: *** [Makefile:529: lib] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/emacs/doc/lispref&#x27;
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make[1]: Entering directory &#x27;/build/emacs&#x27;
***
*** &quot;make all&quot; failed with exit status 2.
***
*** You could try to:
*** - run &quot;make bootstrap&quot;, which might fix the problem
*** - run &quot;make V=1&quot;, which displays the full commands invoked by make,
***   to further investigate the problem
***
make[1]: *** [Makefile:410: advice-on-failure] Error 2
make[1]: Leaving directory &#x27;/build/emacs&#x27;
make: *** [Makefile:366: all] Error 2</pre>
