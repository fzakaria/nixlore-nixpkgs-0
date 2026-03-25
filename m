From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: revert use of nss_wrapper for tests
Date: Wed, 25 Mar 2026 17:16:31 +0000
Message-ID: <503376.c4128328196@nixpkgs.nixlore.dev>
In-Reply-To: <503376@nixpkgs.nixlore.dev>
References: <503376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503376#issuecomment-4128328196
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503376`
Commit: `f1016868df7c25f6aeedae64ea6685c5f5a01729`

---
### `x86_64-linux`

  :x: 115 packages failed to build:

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
- why3find
- xdp-tools
- xdp-tools.lib

---

Error logs: `x86_64-linux`

mailutils
<pre>## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;imap4d/tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bug-mailutils@gnu.org&gt;
   Subject: [GNU Mailutils 3.21] testsuite: 107 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;imap4d/tests/testsuite.dir&#x27;.

make[3]: *** [Makefile:1586: check-local] Error 1
make[3]: Leaving directory &#x27;/build/mailutils-3.21/imap4d/tests&#x27;
make[2]: *** [Makefile:1444: check-am] Error 2
make[2]: Leaving directory &#x27;/build/mailutils-3.21/imap4d/tests&#x27;
make[1]: *** [Makefile:1518: check-recursive] Error 1
make[1]: Leaving directory &#x27;/build/mailutils-3.21/imap4d&#x27;
make: *** [Makefile:1371: check-recursive] Error 1</pre>
