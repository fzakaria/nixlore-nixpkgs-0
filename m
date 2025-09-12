From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xaw3d: drop imake
Date: Fri, 12 Sep 2025 22:57:37 +0000
Message-ID: <442407.c3287048856@nixpkgs.nixlore.dev>
In-Reply-To: <442407@nixpkgs.nixlore.dev>
References: <442407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442407#issuecomment-3287048856
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442407`
Commit: `b13023b3b9354dd68e220b914335a23cb89b781a`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- alot
- alot.dist
- haskellPackages.trexio-hs
- meli

  :white_check_mark: 80 packages built:

- Xaw3d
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
- astroid
- auctex
- auctex.tex
- cflow
- cp2k
- cp2k.dev
- cscope
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacspeak
- framac
- gv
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
- klong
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
- supercollider_scel
- trexio
- trexio.dev
- tuntox
- why3
- why3.dev
- why3find
- xfig
- xvkbd

---

Error logs: `x86_64-linux`

haskellPackages.trexio-hs
<pre>      amplitude.single:          OK (0.27s)
          ✓ &lt;interactive&gt; passed 100 tests.
  3D
    Sparse
      mo_2e_int.eri_lr_cholesky: OK (5.08s)
          ✓ &lt;interactive&gt; passed 100 tests.
  4D
    mo_2e_int.eri:               OK (4.97s)
        ✓ &lt;interactive&gt; passed 100 tests.
  6D
    amplitude.triple:            OK (4.43s)
        ✓ &lt;interactive&gt; passed 100 tests.
  8D
    amplitude.quadruple:         OK (6.90s)
        ✓ &lt;interactive&gt; passed 100 tests.

3 out of 15 tests failed (22.46s)
Test suite trexio-test: FAIL
Test suite logged to: dist/test/trexio-hs-0.1.0-trexio-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

meli
<pre>warning: `meli` (lib) generated 4 warnings
warning: `melib` (lib test) generated 58 warnings (58 duplicates)
warning: `melib` (test &quot;imap&quot;) generated 2 warnings
warning: `meli` (lib test) generated 4 warnings (4 duplicates)
    Finished `release` profile [optimized] target(s) in 5m 10s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/meli-122bd262b0d1ecb7)

running 50 tests
test command::tests::test_command_parser_interactive ... ignored
test command::tests::test_command_error_display ... ok
test command::tests::test_command_parser ... ok
test conf::tests::test_conf_progress_spinner_sequence ... ok
test command::tests::test_command_parser_all ... ok
test accounts::tests::test_mailbox_utf7 ... ok
test conf::tests::test_conf_theme_key_values ... ok
test conf::tests::test_conf_theme_parsing ... ok
error: test failed, to rerun pass `-p meli --lib`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/meli-122bd262b0d1ecb7 --skip=test_cli_subcommands` (signal: 11, SIGSEGV: invalid memory reference)</pre>
