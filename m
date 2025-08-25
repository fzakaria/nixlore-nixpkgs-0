From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Mon, 25 Aug 2025 03:38:01 +0000
Message-ID: <436020.c3218722519@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3218722519
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436020`
Commit: [`a019344338d84d8e6a79ab0a5a1ede443234e331`](https://github.com/NixOS/nixpkgs/commit/a019344338d84d8e6a79ab0a5a1ede443234e331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a019344338d84d8e6a79ab0a5a1ede443234e331..pull/436020/head))
Merge: [`4ebe298cc46024d29262d73138a0c936e6ab9d9f`](https://github.com/NixOS/nixpkgs/commit/4ebe298cc46024d29262d73138a0c936e6ab9d9f)

Logs: https://github.com/normalcea/nixpkgs-review-gha/actions/runs/17194670225

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- haskellPackages.trexio-hs
- meli
- mozart2

  :white_check_mark: 91 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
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
- cflow
- cscope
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
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver
- knot-resolver.dev
- lbdb
- lieer
- lieer.dist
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
- ovn
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python312Packages.libknot
- python312Packages.libknot.dist
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python312Packages.pycflow2dot
- python312Packages.pycflow2dot.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- rtags
- supercollider_scel
- trexio
- trexio.dev
- tuntox
- vpp
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

---

Error logs: `x86_64-linux`

haskellPackages.trexio-hs
<pre>      amplitude.single:          OK (1.38s)
          ✓ &lt;interactive&gt; passed 100 tests.
  3D
    Sparse
      mo_2e_int.eri_lr_cholesky: OK (25.92s)
          ✓ &lt;interactive&gt; passed 100 tests.
  4D
    mo_2e_int.eri:               OK (24.45s)
        ✓ &lt;interactive&gt; passed 100 tests.
  6D
    amplitude.triple:            OK (29.20s)
        ✓ &lt;interactive&gt; passed 100 tests.
  8D
    amplitude.quadruple:         OK (37.21s)
        ✓ &lt;interactive&gt; passed 100 tests.

3 out of 15 tests failed (120.66s)
Test suite trexio-test: FAIL
Test suite logged to: dist/test/trexio-hs-0.1.0-trexio-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

meli
<pre>    |                                                                                ++++

warning: `meli` (lib) generated 4 warnings
warning: `melib` (test &quot;imap&quot;) generated 2 warnings
warning: `melib` (lib test) generated 58 warnings (58 duplicates)
warning: `meli` (lib test) generated 4 warnings (4 duplicates)
    Finished `release` profile [optimized] target(s) in 16m 34s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/meli-9c53b3ee2b734856)

running 50 tests
test command::tests::test_command_error_display ... ok
test command::tests::test_command_parser ... ok
test command::tests::test_command_parser_interactive ... ignored
test command::tests::test_command_parser_all ... ok
test accounts::tests::test_mailbox_utf7 ... ok
test conf::tests::test_conf_progress_spinner_sequence ... ok
error: test failed, to rerun pass `-p meli --lib`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/meli-9c53b3ee2b734856 --skip=test_cli_subcommands` (signal: 11, SIGSEGV: invalid memory reference)</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- haskellPackages.trexio-hs
- meli
- mozart2

  :white_check_mark: 91 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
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
- cflow
- cscope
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
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver
- knot-resolver.dev
- lbdb
- lieer
- lieer.dist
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
- ovn
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python312Packages.libknot
- python312Packages.libknot.dist
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python312Packages.pycflow2dot
- python312Packages.pycflow2dot.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- rtags
- supercollider_scel
- trexio
- trexio.dev
- tuntox
- vpp
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

---

Error logs: `aarch64-linux`

haskellPackages.trexio-hs
<pre>      amplitude.single:          OK (0.48s)
          ✓ &lt;interactive&gt; passed 100 tests.
  3D
    Sparse
      mo_2e_int.eri_lr_cholesky: OK (14.90s)
          ✓ &lt;interactive&gt; passed 100 tests.
  4D
    mo_2e_int.eri:               OK (15.54s)
        ✓ &lt;interactive&gt; passed 100 tests.
  6D
    amplitude.triple:            OK (18.26s)
        ✓ &lt;interactive&gt; passed 100 tests.
  8D
    amplitude.quadruple:         OK (15.22s)
        ✓ &lt;interactive&gt; passed 100 tests.

3 out of 15 tests failed (66.22s)
Test suite trexio-test: FAIL
Test suite logged to: dist/test/trexio-hs-0.1.0-trexio-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

meli
<pre>154 |         fn as_body_peek_references(&amp;self) -&gt; imap_types::fetch::MessageDataItem&lt;&#x27;_&gt; {
    |                                                                                ++++

warning: `melib` (test &quot;imap&quot;) generated 2 warnings
warning: `meli` (lib test) generated 4 warnings (4 duplicates)
    Finished `release` profile [optimized] target(s) in 13m 36s
     Running unittests src/lib.rs (target/aarch64-unknown-linux-gnu/release/deps/meli-d9ab812e9bfb1261)

running 50 tests
test accounts::tests::test_mailbox_utf7 ... ok
test command::tests::test_command_error_display ... ok
test command::tests::test_command_parser ... ok
test command::tests::test_command_parser_interactive ... ignored
test conf::tests::test_conf_progress_spinner_sequence ... ok
test command::tests::test_command_parser_all ... ok
test conf::tests::test_conf_theme_parsing ... ok
error: test failed, to rerun pass `-p meli --lib`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/aarch64-unknown-linux-gnu/release/deps/meli-d9ab812e9bfb1261 --skip=test_cli_subcommands` (signal: 11, SIGSEGV: invalid memory reference)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 65 packages failed to build:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- easycrypt
- emacs-pgtk (emacs30-pgtk)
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
- lbdb
- lieer
- lieer.dist
- meli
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
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python312Packages.pycflow2dot
- python312Packages.pycflow2dot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- rtags
- trexio
- trexio.dev
- tuntox
- vimacs
- why3
- why3.dev

  :white_check_mark: 9 packages built:

- auctex
- auctex.tex
- cflow
- cscope
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-macport (emacs29-macport)
- emacs-nox (emacs30-nox)

---

Error logs: `x86_64-darwin`

emacs-pgtk
<pre>umask 022 &amp;&amp; /nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin/mkdir -p &quot;/nix/store/zzm9mjp9z8w1ssdmnr6abh90bl3axc23-emacs-pgtk-30.2/bin&quot;
for file in etags ctags emacsclient  ebrowse ; do \
  /nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin/install -c  ${file} \
    &quot;/nix/store/zzm9mjp9z8w1ssdmnr6abh90bl3axc23-emacs-pgtk-30.2/bin&quot;/` \
      echo ${file} | sed -e &#x27;s/$//&#x27; -e &#x27;s,x,x,&#x27; \
    ` || exit; \
done
make[1]: Leaving directory &#x27;/nix/build/nix-build-emacs-pgtk-30.2.drv-9946-1975521200/emacs-30.2/lib-src&#x27;
/nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin/install -c  src/emacs &quot;/nix/store/zzm9mjp9z8w1ssdmnr6abh90bl3axc23-emacs-pgtk-30.2/bin/`echo emacs-30.2 | sed &#x27;s,x,x,&#x27;`&quot;
/nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin/install -c -m 644 src/emacs.pdmp &quot;/nix/store/zzm9mjp9z8w1ssdmnr6abh90bl3axc23-emacs-pgtk-30.2/libexec/emacs/30.2/x86_64-apple-darwin23.6.0&quot;/emacs-`./src/emacs --fingerprint`.pdmp
chmod 755 &quot;/nix/store/zzm9mjp9z8w1ssdmnr6abh90bl3axc23-emacs-pgtk-30.2/bin/`echo emacs-30.2 | sed &#x27;s,x,x,&#x27;`&quot;
rm -f &quot;/nix/store/zzm9mjp9z8w1ssdmnr6abh90bl3axc23-emacs-pgtk-30.2/bin/`echo emacs | sed &#x27;s,x,x,&#x27;`&quot;
cd &quot;/nix/store/zzm9mjp9z8w1ssdmnr6abh90bl3axc23-emacs-pgtk-30.2/bin&quot; &amp;&amp; ln -s &quot;`echo emacs-30.2 | sed &#x27;s,x,x,&#x27;`&quot; &quot;`echo emacs | sed &#x27;s,x,x,&#x27;`&quot;
Generating native-compiled trampolines...
 Warning: ‘string-make-multibyte’ is an obsolete function (as of 26.1); use ‘decode-coding-string’.
 Warning: ‘invocation-name’ is an obsolete function (as of 27.1); use the variable of the same name.
 Warning: ‘invocation-directory’ is an obsolete function (as of 27.1); use the variable of the same name.
 Warning: ‘run-window-configuration-change-hook’ is an obsolete function (as of 27.1).
 Warning: ‘string-as-unibyte’ is an obsolete function (as of 26.1); use ‘encode-coding-string’.
 Warning: ‘string-as-multibyte’ is an obsolete function (as of 26.1); use ‘decode-coding-string’.</pre>

haskellPackages.Agda
<pre>	- Agda.Interaction.BasicOps.D:R:ConOfAbsOutputConstraint_boot
	- Agda.Interaction.BasicOps.D:R:ConOfAbsOutputForm_boot
	- Agda.Interaction.BasicOps.D:R:ReifiesToConstraint
	- Agda.Interaction.BasicOps.D:R:ReifiesToProblemConstraint
Warning: Agda.Mimer.Mimer: could not find link destinations for:
	- Agda.Mimer.Mimer.Rep_MimerResult
Warning: Agda.Interaction.Imports: could not find link destinations for:
	- Agda.Interaction.Imports.MainInterface
Warning: Agda.Compiler.MAlonzo.HaskellTypes: could not find link destinations for:
	- Agda.Compiler.MAlonzo.HaskellTypes.PolyApprox
Warning: Agda.Compiler.Backend: could not find link destinations for:
	- Agda.Compiler.Backend.compilerMain
Warning: Agda.Interaction.Highlighting.LaTeX.Base: could not find link destinations for:
	- Agda.Interaction.Highlighting.LaTeX.Base.Debug
Warning: Agda.Interaction.Highlighting.HTML.Base: could not find link destinations for:
	- Agda.Interaction.Highlighting.HTML.Base.HtmlLogAction
	- Agda.Interaction.Highlighting.HTML.Base.HtmlInputSourceFile
	- Agda.Interaction.Highlighting.HTML.Base.Rep_HtmlHighlight
Warning: Agda.Compiler.JS.Compiler: could not find link destinations for:
	- Agda.Compiler.JS.Compiler.Rep_JSOptions</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 54 packages failed to build:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agdaPackages.agda-categories
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- easycrypt
- framac
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- haskellPackages.trexio-hs
- lbdb
- lieer
- lieer.dist
- meli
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
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python312Packages.pycflow2dot
- python312Packages.pycflow2dot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- rtags
- trexio
- trexio.dev
- tuntox
- vimacs
- why3
- why3.dev

  :white_check_mark: 20 packages built:

- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-prelude
- auctex
- auctex.tex
- cflow
- cscope
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-macport (emacs29-macport)
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- haskellPackages.Agda
- haskellPackages.Agda.bin
- haskellPackages.Agda.data
- haskellPackages.Agda.doc
- haskellPackages.agda2hs
- haskellPackages.agda2hs.data
- haskellPackages.agda2hs.doc

---

Error logs: `aarch64-darwin`

agdaPackages.cubical
<pre>  Checking Cubical.Homotopy.EilenbergMacLane.WedgeConnectivity (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Homotopy/EilenbergMacLane/WedgeConnectivity.agda).
 Checking Cubical.Homotopy.EilenbergMacLane.Properties (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Homotopy/EilenbergMacLane/Properties.agda).
 Checking Cubical.Homotopy.EilenbergMacLane.Order2 (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Homotopy/EilenbergMacLane/Order2.agda).
  Checking Cubical.Homotopy.EilenbergMacLane.CupProduct (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Homotopy/EilenbergMacLane/CupProduct.agda).
   Checking Cubical.Homotopy.EilenbergMacLane.CupProductTensor (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Homotopy/EilenbergMacLane/CupProductTensor.agda).
   Checking Cubical.Homotopy.EilenbergMacLane.GradedCommTensor (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Homotopy/EilenbergMacLane/GradedCommTensor.agda).
Checking Cubical.Cohomology.EilenbergMacLane.CupProduct (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Cohomology/EilenbergMacLane/CupProduct.agda).
Checking Cubical.Cohomology.EilenbergMacLane.EilenbergSteenrod (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Cohomology/EilenbergMacLane/EilenbergSteenrod.agda).
 Checking Cubical.Homotopy.EilenbergSteenrod (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Homotopy/EilenbergSteenrod.agda).
Checking Cubical.Cohomology.EilenbergMacLane.Groups.Connected (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Cohomology/EilenbergMacLane/Groups/Connected.agda).
Checking Cubical.Cohomology.EilenbergMacLane.Groups.KleinBottle (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Cohomology/EilenbergMacLane/Groups/KleinBottle.agda).
 Checking Cubical.Cohomology.EilenbergMacLane.Groups.RP2 (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Cohomology/EilenbergMacLane/Groups/RP2.agda).
  Checking Cubical.HITs.RPn (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/HITs/RPn.agda).
   Checking Cubical.HITs.RPn.Base (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/HITs/RPn/Base.agda).
    Checking Cubical.Functions.Bundle (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Functions/Bundle.agda).
     Checking Cubical.Structures.TypeEqvTo (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/Structures/TypeEqvTo.agda).
    Checking Cubical.HITs.Pushout.Flattening (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/HITs/Pushout/Flattening.agda).
 Checking Cubical.HITs.KleinBottle (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/HITs/KleinBottle.agda).
  Checking Cubical.HITs.KleinBottle.Base (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/HITs/KleinBottle/Base.agda).
  Checking Cubical.HITs.KleinBottle.Properties (/nix/build/nix-build-cubical-0.9.drv-8366-2361234643/source/Cubical/HITs/KleinBottle/Properties.agda).</pre>

agdaPackages.cubical-mini
<pre>     Checking Data.Reflects.Path (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/Reflects/Path.agda).
   Checking Data.List.Membership (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/List/Membership.agda).
    Checking Data.List.Correspondences.Unary.All (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/List/Correspondences/Unary/All.agda).
  Checking Combinatorics.Power (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Combinatorics/Power.agda).
   Checking Combinatorics.Power.Decidable (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Combinatorics/Power/Decidable.agda).
    Checking Data.Bool (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/Bool.agda).
     Checking Data.Bool.Properties (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/Bool/Properties.agda).
      Checking Data.Bool.Instances.Finite (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/Bool/Instances/Finite.agda).
     Checking Data.Bool.Instances.Everything (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/Bool/Instances/Everything.agda).
      Checking Data.Bool.Instances.Show (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Data/Bool/Instances/Show.agda).
 Checking Homotopy.Everything (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Homotopy/Everything.agda).
  Checking Homotopy.Connectedness (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Homotopy/Connectedness.agda).
  Checking Homotopy.Space.Circle (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Homotopy/Space/Circle.agda).
 Checking Cat.Everything (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Cat/Everything.agda).
  Checking Cat.Base (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Cat/Base.agda).
  Checking Cat.Constructions.Delooping (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Cat/Constructions/Delooping.agda).
   Checking Algebra.Monoid (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Algebra/Monoid.agda).
    Checking Cat.Prelude (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Cat/Prelude.agda).
     Checking Cat.Functor.Base (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Cat/Functor/Base.agda).
     Checking Cat.NT (/nix/build/nix-build-cubical-mini-0.5-unstable-2025-06-13.drv-8366-2361234644/source/src/Cat/NT.agda).</pre>
