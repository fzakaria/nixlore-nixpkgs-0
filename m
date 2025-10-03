From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: make gc mark trace buffer configurable, disable by default
Date: Fri, 03 Oct 2025 12:25:00 +0000
Message-ID: <448201.c3365488822@nixpkgs.nixlore.dev>
In-Reply-To: <448201@nixpkgs.nixlore.dev>
References: <448201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448201#issuecomment-3365488822
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448201`
Commit: `57d63bffc27b09898aaee36a89440acaa858ecd9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.trexio-hs
- meli

  :white_check_mark: 100 packages built:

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
- cp2k
- cp2k.dev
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
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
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
- why3find
- xdp-tools
- xdp-tools.lib

---

Error logs: `x86_64-linux`

haskellPackages.trexio-hs
<pre>      amplitude.single:          OK (0.34s)
          ✓ &lt;interactive&gt; passed 100 tests.
  3D
    Sparse
      mo_2e_int.eri_lr_cholesky: OK (5.12s)
          ✓ &lt;interactive&gt; passed 100 tests.
  4D
    mo_2e_int.eri:               OK (4.19s)
        ✓ &lt;interactive&gt; passed 100 tests.
  6D
    amplitude.triple:            OK (5.38s)
        ✓ &lt;interactive&gt; passed 100 tests.
  8D
    amplitude.quadruple:         OK (5.70s)
        ✓ &lt;interactive&gt; passed 100 tests.

3 out of 15 tests failed (21.73s)
Test suite trexio-test: FAIL
Test suite logged to: dist/test/trexio-hs-0.1.0-trexio-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

meli
<pre>test terminal::screen::tests::test_take_rows ... ok
test types::helpers::tests::test_file_invalid_path ... ok
test types::segment_tree::tests::test_segment_tree ... ok
test types::tests::test_rate_limit ... ok
test version_migrations::tests::test_version_migrations_returns_correct_migration ... ok
test types::helpers::tests::test_file_delete_on_drop ... ok
test terminal::screen::tests::test_align_inside_area ... ok
test terminal::screen::tests::test_skip_cols_from_end ... ok
test terminal::screen::tests::test_skip_rows_from_end ... ok
test terminal::tests::test_terminal_osc8_print ... ok
test version_migrations::tests::test_version_migrations_version_map ... ok
test terminal::screen::tests::test_take_cols ... ok
test types::helpers::tests::test_file_sanitize_filename ... ok
test conf::tests::test_conf_theme_parsing ... ok
test conf::tests::test_conf_theme_key_values ... ok
test version_migrations::tests::test_version_migrations_ignores_newer_version ... ok
error: test failed, to rerun pass `-p meli --lib`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/meli-122bd262b0d1ecb7 --skip=test_cli_subcommands` (signal: 11, SIGSEGV: invalid memory reference)</pre>
