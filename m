From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.6.2 -> 5.6.3
Date: Thu, 17 Jul 2025 22:42:10 +0000
Message-ID: <426198.c3085730096@nixpkgs.nixlore.dev>
In-Reply-To: <426198@nixpkgs.nixlore.dev>
References: <426198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426198#issuecomment-3085730096
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426198`
Commit: `4dca27c0018735cb2f16f304395e905ce963bf8a`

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
<pre>Processing method call Email/changes: object_type_name = "Email", method_type =Changes, id = "m12"
Parsed Email/changes object Changes { account_id: Id<Account>("A13824"), since_state: State { inner: "17kmfoul44gqb", _ph: PhantomData<fn() -> melib::jmap::email::EmailObject> }, max_changes: None, _ph: PhantomData<fn() -> melib::jmap::email::EmailObject> }
Processing method call Email/get: object_type_name = "Email", method_type =Get, id = "m13"
Parsed Email/get object Get { account_id: Id<Account>("A13824"), ids: Some(ResultReference { result_of: "m12", name: "Email/changes", path: "/created" }), properties: None, _ph: PhantomData<fn() -> melib::jmap::email::EmailObject> }
get.ids = Some(ResultReference { result_of: "m12", name: "Email/changes", path: "/created" })

thread '<unnamed>' panicked at melib/tests/jmap/main.rs:321:74:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'test_jmap_refresh' panicked at melib/tests/jmap/main.rs:919:53:
called `Result::unwrap()` on an `Err` value: Error { summary: "BUG: Could not deserialize server JSON response properly, please report this!\nError EOF while parsing a value at line 1 column 0 at .. Reply from server: ", details: None, source: Some(Error { summary: "", details: None, source: None, inner: Some(Error { path: Path { segments: [] }, original: Error("EOF while parsing a value", line: 1, column: 0) }), related_path: None, kind: External }), inner: None, related_path: None, kind: Bug }

failures:
    test_jmap_refresh

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p melib --test jmap`</pre>

mozart2
<pre>[ 19%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/CodeStore.ozf
[ 19%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Compiler.ozf
[ 20%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Core.ozf
[ 20%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/ForLoop.ozf
[ 20%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/GroundZip.ozf
[ 22%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Lexer.ozf
[ 23%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Macro.ozf
[ 23%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/ListComprehension.ozf
[ 23%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/NewAssembler.ozf
[ 23%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Parser.ozf
[ 24%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/PEG.ozf
[ 25%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Preprocessor.ozf
[ 25%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/PrintName.ozf
[ 26%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/StaticAnalysis.ozf
[ 27%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/WhileLoop.ozf
[ 27%] (stage 0) /build/mozart2-2.0.1-Source/build/lib/stage0/x-oz/system/Unnester.ozf
[ 27%] Built target library_stage_0
[ 27%] Linking CXX static library libmozartvm.a
[ 27%] Built target mozartvm
make: *** [Makefile:166: all] Error 2</pre>
