From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: enable tests on darwin
Date: Mon, 03 Aug 2026 07:31:33 +0000
Message-ID: <548624.c5163534145@nixpkgs.nixlore.dev>
In-Reply-To: <548624@nixpkgs.nixlore.dev>
References: <548624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548624#issuecomment-5163534145
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548624`
Commit: `5f3c967d9075d581a726ee854075927dca5ab5de`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- frama-c-gui
- haskellPackages.trexio-hs
- lbdb
- pycflow2dot (python314Packages.pycflow2dot)
- python313Packages.pycflow2dot

  :white_check_mark: 60 packages built:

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
- auctex
- cflow
- cscope
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-macport (emacs30-macport)
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- emacs31
- emacs31-gtk3
- emacs31-nox
- emacs31-pgtk
- frama-c
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.notmuch
- lieer
- macaulay2
- mailutils
- meli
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
- ocamlPackages_latest.frama-c
- ocamlPackages_latest.frama-c-lannotate
- ocamlPackages_latest.frama-c-luncov
- ocamlPackages_latest.lambdapi
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.notmuch
- python314Packages.notmuch2
- rtags
- trexio
- vimPlugins.notmuch-vim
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
Shell command: gcc -E /nix/var/nix/builds/nix-81001-4044738221/trexio85036-0.c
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

pycflow2dot
<pre>source root is pycflow2dot-0.2.3
setting SOURCE_DATE_EPOCH to timestamp 1606157292 of file &quot;pycflow2dot-0.2.3/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-81001-4044738220/pycflow2dot-0.2.3/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 3, in &lt;module&gt;
    from pkg_resources import parse_version
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python313Packages.pycflow2dot
<pre>source root is pycflow2dot-0.2.3
setting SOURCE_DATE_EPOCH to timestamp 1606157292 of file &quot;pycflow2dot-0.2.3/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing setuptoolsBuildPhase
setup.py build flags: &#x27;&#x27;
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-81001-4044738219/pycflow2dot-0.2.3/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 3, in &lt;module&gt;
    from pkg_resources import parse_version
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>
