From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: link pam only if supported on the host platform
Date: Sun, 02 Aug 2026 09:13:21 +0000
Message-ID: <548150.c5156779680@nixpkgs.nixlore.dev>
In-Reply-To: <548150@nixpkgs.nixlore.dev>
References: <548150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548150#issuecomment-5156779680
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548150`
Commit: `91aeb13b028d183b43a1f67f3238ee805ac3f38e`

---
### `aarch64-darwin`

  :x: 65 packages failed to build:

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
- frama-c-gui
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.notmuch
- haskellPackages.trexio-hs
- lbdb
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
- pycflow2dot (python314Packages.pycflow2dot)
- python313Packages.notmuch
- python313Packages.notmuch2
- python313Packages.pycflow2dot
- python314Packages.notmuch
- python314Packages.notmuch2
- rtags
- trexio
- vimPlugins.notmuch-vim
- why3
- why3find

---

mailutils
<pre>  &quot;_mu_url_set_path&quot;, referenced from:
      _tempdb in uidnew.o
  &quot;_mu_url_set_scheme&quot;, referenced from:
      _sieve_test_uidnew in uidnew.o
  &quot;_mu_url_sget_path&quot;, referenced from:
      _tempdb in uidnew.o
  &quot;_mu_url_to_string&quot;, referenced from:
      _sieve_test_uidnew in uidnew.o
      _tempdb in uidnew.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:1285: uidnew.la] Error 1
make[4]: Leaving directory &#x27;/nix/var/nix/builds/nix-21601-152878926/mailutils-3.21/libmu_sieve/extensions&#x27;
make[3]: *** [Makefile:1447: all-recursive] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-21601-152878926/mailutils-3.21/libmu_sieve&#x27;
make[2]: *** [Makefile:1264: all] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-21601-152878926/mailutils-3.21/libmu_sieve&#x27;
make[1]: *** [Makefile:1371: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-21601-152878926/mailutils-3.21&#x27;
make: *** [Makefile:1255: all] Error 2</pre>
