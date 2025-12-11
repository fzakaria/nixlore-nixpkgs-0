From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: fix build with gcc15
Date: Thu, 11 Dec 2025 23:13:50 +0000
Message-ID: <469993.c3644184549@nixpkgs.nixlore.dev>
In-Reply-To: <469993@nixpkgs.nixlore.dev>
References: <469993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469993#issuecomment-3644184549
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469993`
Commit: `362d3600286d3c1de3ab6686a162f0222a4c800a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- meli

  :white_check_mark: 110 packages built:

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
- ocamlPackages.lambdapi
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
- vpp
- why3
- why3.dev
- why3find
- xdp-tools
- xdp-tools.lib

---

Error logs: `x86_64-linux`

meli
<pre>PASTDATEWARN should complain about Date value being in the past: Value of Date header is 22856636 minutes in the future.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- mail::compose::hooks::tests::test_draft_hook_headerwarn stdout ----
Check for missing/empty From header value…
Check for missing/empty To header value…
Check for invalid Date header value…
Check that valid header values produces no errors…

thread &#x27;mail::compose::hooks::tests::test_draft_hook_headerwarn&#x27; (4133) panicked at meli/src/mail/compose/hooks.rs:354:36:
called `Result::unwrap()` on an `Err` value: Error { summary: &quot;Date header value is invalid.&quot;, details: None, source: None, inner: None, related_path: None, kind: None }

failures:
    mail::compose::hooks::tests::test_draft_hook_datewarn
    mail::compose::hooks::tests::test_draft_hook_headerwarn

test result: FAILED. 47 passed; 2 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.29s

error: test failed, to rerun pass `-p meli --lib`</pre>

---

`meli` does not build on master
