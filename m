From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extractpdfmark: link with iconv explicitly on Darwin
Date: Fri, 10 Oct 2025 07:14:20 +0000
Message-ID: <445598.c3388594340@nixpkgs.nixlore.dev>
In-Reply-To: <445598@nixpkgs.nixlore.dev>
References: <445598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445598#issuecomment-3388594340
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445598`
Commit: `fee2f05dff3b02bd37c108f821d9e41cb6ca0ca1`

---
### `aarch64-darwin`

  :x: 11 packages failed to build:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- rep (kakounePlugins.rep)
- lilypond
- lilypond-with-fonts
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist

  :white_check_mark: 3 packages built:

- extractpdfmark
- lilypond-unstable
- lilypond-unstable-with-fonts

---

Error logs: `aarch64-darwin`

lilypond
<pre>/private/tmp/nix-build-lilypond-2.24.4.drv-0/source/lily/include/smobs.hh:260:14: note: declared private here
  260 |   static SCM smob_trampoline (SCM self, SCM arg1)
      |              ^
In file included from ambitus-engraver.cc:22:
In file included from /private/tmp/nix-build-lilypond-2.24.4.drv-0/source/lily/include/engraver.hh:26:
/private/tmp/nix-build-lilypond-2.24.4.drv-0/source/lily/include/translator.hh:66:3: error: &#x27;smob_trampoline&#x27; is a private member of &#x27;Smob_base&lt;Translator_creator&gt;&#x27;
   66 |   LY_DECLARE_SMOB_PROC (&amp;Translator_creator::call, 1, 0, 0);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/private/tmp/nix-build-lilypond-2.24.4.drv-0/source/lily/include/smobs.hh:245:32: note: expanded from macro &#x27;LY_DECLARE_SMOB_PROC&#x27;
  245 |   LY_DECLARE_STATIC_SMOB_PROC (smob_trampoline&lt;PMF&gt;, REQ, OPT, VAR)
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/private/tmp/nix-build-lilypond-2.24.4.drv-0/source/lily/include/smobs.hh:240:65: note: expanded from macro &#x27;LY_DECLARE_STATIC_SMOB_PROC&#x27;
  240 |     scm_set_smob_apply (smob_tag, reinterpret_cast&lt;scm_t_subr&gt; (FUN), REQ,     \
      |                                                                 ^~~
/private/tmp/nix-build-lilypond-2.24.4.drv-0/source/lily/include/smobs.hh:260:14: note: declared private here
  260 |   static SCM smob_trampoline (SCM self, SCM arg1)
      |              ^
2 errors generated.
make[1]: *** [../make/c++-rules.make:4: out/ambitus-engraver.o] Error 1
make: *** [make/generic-targets.make:6: all] Fehler 2</pre>
