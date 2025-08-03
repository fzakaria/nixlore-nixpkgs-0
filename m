From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.6.3 -> 5.6.4
Date: Sun, 03 Aug 2025 16:13:42 +0000
Message-ID: <430646.c3148524738@nixpkgs.nixlore.dev>
In-Reply-To: <430646@nixpkgs.nixlore.dev>
References: <430646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430646#issuecomment-3148524738
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430646`
Commit: `edf469d8fd8794e676de9a9b5c149a567d2440f1`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- cedille
- gcl

  :x: 2 packages failed to build:

- meli
- mozart2

  :white_check_mark: 85 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda
- alot
- alot.dist
- asn
- astroid
- auctex
- auctex.tex
- automysqlbackup
- cflow
- cscope
- easycrypt
- emacs
- emacs-gtk
- emacs-lsp-booster
- emacs-nox
- emacs-pgtk
- emacspeak
- firehol
- framac
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver
- knot-resolver.dev
- lbdb
- librenms
- lieer
- lieer.dist
- mailutils
- mailutils.debug
- mkpasswd
- mozart2-binary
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
- ocamlPackages.lambdapi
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
- vimPlugins.vim-agda
- vpp
- whois
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

---

Error logs: `x86_64-linux`

meli
<pre>test version_migrations::tests::test_version_migrations_ignores_newer_version ... ok
test conf::tests::test_conf_config_parse ... ok
test accounts::tests::test_accounts_mailbox_by_path_error_msg ... ok
test sqlite3::tests::test_sqlite3_reindex ... ok

failures:

---- utilities::tests::test_utilities_text_input_field stdout ----

thread 'utilities::tests::test_utilities_text_input_field' panicked at meli/src/state.rs:228:49:
called `Result::unwrap()` on an `Err` value: Error { summary: "Could not preprocess configuration file", details: None, source: Some(Error { summary: "", details: None, source: None, inner: Some(Error { summary: "", details: None, source: None, inner: Some(Os { code: 2, kind: NotFound, message: "No such file or directory" }), related_path: Some("/build/.tmp2cj1oe/BC1FE1317E6799FF"), kind: OSError(ENOENT) }), related_path: None, kind: External }), inner: None, related_path: Some("/build/.tmp2cj1oe/BC1FE1317E6799FF"), kind: Configuration }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    utilities::tests::test_utilities_text_input_field

test result: FAILED. 48 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.87s

error: test failed, to rerun pass `-p meli --lib`</pre>

mozart2
<pre>[ 19%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/CodeStore.ozf
[ 20%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Core.ozf
[ 20%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Compiler.ozf
[ 20%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/ForLoop.ozf
[ 20%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/GroundZip.ozf
[ 22%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Lexer.ozf
[ 22%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/ListComprehension.ozf
[ 23%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Macro.ozf
[ 23%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/NewAssembler.ozf
[ 23%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Parser.ozf
[ 24%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/PEG.ozf
[ 25%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Preprocessor.ozf
[ 25%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/PrintName.ozf
[ 26%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/StaticAnalysis.ozf
[ 26%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Unnester.ozf
[ 27%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/WhileLoop.ozf
[ 27%] Built target library_stage_0
[ 27%] Linking CXX static library libmozartvm.a
[ 27%] Built target mozartvm
make: *** [Makefile:166: all] Error 2</pre>
