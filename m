From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Tue, 09 Jun 2026 11:50:52 +0000
Message-ID: <528753.c4659424182@nixpkgs.nixlore.dev>
In-Reply-To: <528753@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#issuecomment-4659424182
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528753`
Commit: `bb6913c30411a078c177a012bd4a31388d59cca4`

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- haskellPackages.Agda-executable
- haskellPackages.PandocAgda
- haskellPackages.agda-language-server
- haskellPackages.agda-server
- haskellPackages.agda-snippets
- haskellPackages.agda-snippets-hakyll
- haskellPackages.agda-unused
- haskellPackages.agda2train
- haskellPackages.blagda
- haskellPackages.hakyll-agda
- haskellPackages.notmuch-haskell
- haskellPackages.proof-assistant-bot
- mozart2

  :x: 4 packages failed to build:

- haskellPackages.trexio-hs
- macvim
- meli
- vimacs

  :white_check_mark: 59 packages built:

- aerc
- afew
- agda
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
- cflow
- cscope
- easycrypt
- emacs
- emacs-gtk
- emacs-lsp-booster
- emacs-macport
- emacs-nox
- emacs-pgtk
- emacs31
- emacs31-gtk3
- emacs31-nox
- emacs31-pgtk
- frama-c
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.notmuch
- ivette
- lbdb
- lieer
- macaulay2
- mu
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- ocamlPackages.frama-c
- ocamlPackages.frama-c-lannotate
- ocamlPackages.frama-c-luncov
- ocamlPackages.lambdapi
- pycflow2dot (python313Packages.pycflow2dot)
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.notmuch
- python314Packages.notmuch2
- python314Packages.pycflow2dot
- rtags
- trexio
- vimPlugins.notmuch-vim
- vimPlugins.vim-agda
- why3
- why3find

---

Error logs: `aarch64-darwin`

haskellPackages.trexio-hs
<pre>[2 of 8] Compiling TREXIO.Internal.Marshaller ( src/TREXIO/Internal/Marshaller.hs, dist/build/TREXIO/Internal/Marshaller.o, dist/build/TREXIO/Internal/Marshaller.dyn_o )
[3 of 8] Compiling TREXIO.Internal.TH ( src/TREXIO/Internal/TH.hs, dist/build/TREXIO/Internal/TH.o, dist/build/TREXIO/Internal/TH.dyn_o )
[4 of 8] Compiling TREXIO.LowLevel.Scheme ( src/TREXIO/LowLevel/Scheme.hs, dist/build/TREXIO/LowLevel/Scheme.o, dist/build/TREXIO/LowLevel/Scheme.dyn_o )
src/TREXIO/LowLevel/Scheme.hs:22:10: error: [8;;https://errors.haskell.org/messages/GHC-87897GHC-878978;;]
    • Exception when trying to run compile-time code:
        Received ExitFailure 127 when running
Shell command: gcc -E /nix/var/nix/builds/nix-63949-2110657493/trexio80556-0.c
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

macvim
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7zzxdq6aylbr0i71symmbc9g2awpc6ji-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/kppsrdakdwsdhmb3gngi91d5b8hb66pp-macvim.patch
patching file src/MacVim/vimrc
patching file src/auto/configure
applying patch /nix/store/ysfnls6hvda6i5pxvrmmb5jaffrdszy8-macvim-xcode26.patch
patching file src/MacVim/MacVim.xcodeproj/project.pbxproj
Hunk #1 succeeded at 1187 (offset -4 lines).
xcode-select: error: No developer tools were found and no install could be requested (possibly because there is no active GUI session).
If developer tools are located at a non-default location on disk, use `sudo xcode-select --switch path/to/Xcode.app` to specify the Xcode that you wish to use for command line developer tools.
Use `xcode-select --install` to install the standalone command line developer tools, or visit http://adc.apple.com to download Xcode or the standalone command line tools installation package.
See `man xcode-select` for more details.</pre>

meli
<pre>
---- test_imap_watch stdout ----

thread &#x27;test_imap_watch&#x27; (13210187) panicked at /nix/var/nix/builds/nix-63949-2110654657/meli-0.8.13-vendor/source-registry-0/rusty-fork-0.3.0/src/fork_test.rs:135:9:
child exited unsuccessfully with exit status: 70
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

running 1 test

thread &#x27;test_imap_watch&#x27; (13210191) panicked at melib/tests/imap/main.rs:751:60:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_imap_watch

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `-p melib --test imap`</pre>
