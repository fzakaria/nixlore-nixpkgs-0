From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/treewide: drop 'obviously' filler word
Date: Sat, 03 Oct 2026 15:29:49 +0000
Message-ID: <569872.patch.37c7aaba5c6e@nixpkgs.nixlore.dev>
In-Reply-To: <569872@nixpkgs.nixlore.dev>
References: <569872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569872/commits/37c7aaba5c6e050ae5cf095211970b1a21c1e24f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 5 ++---
 doc/languages-frameworks/rust.section.md    | 2 +-
 doc/packages/locales.section.md             | 2 +-
 doc/stdenv/stdenv.chapter.md                | 2 +-
 4 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 9af8fe72b0e5..01ede73ea065 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -550,8 +550,7 @@ turtle-incremental-build
 ## Development environments {#haskell-development-environments}
 
 In addition to building and installing Haskell software, Nixpkgs can also
-provide development environments for Haskell projects. This has the obvious
-advantage that you benefit from `cache.nixos.org` and no longer need to compile
+provide development environments for Haskell projects. This has the advantage that you benefit from `cache.nixos.org` and no longer need to compile
 all project dependencies yourself. While it is often very useful, this is not
 the primary use case of our package set. Have a look at the section
 [available package versions](#haskell-available-versions) to learn which
@@ -638,7 +637,7 @@ inside the shell as expected.
 
 ### shellFor {#haskell-shellFor}
 
-Having to install tools globally is obviously not great, especially if you want
+Having to install tools globally is not great, especially if you want
 to provide a batteries-included `shell.nix` with your project. Luckily there's a
 proper tool for making development environments out of packages' build
 environments: `shellFor`, a function exposed by every haskell package set. It
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index f6d798ff6cee..4d6d4fddc095 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -348,7 +348,7 @@ In some instances, it may be necessary to disable testing altogether (with `doCh
   unnecessary build steps to speed up the build.
 * If tests are highly impure (e.g. due to network usage).
 
-There will obviously be some corner-cases not listed above where it's sensible to disable tests.
+There will be some corner-cases not listed above where it's sensible to disable tests.
 The above are just guidelines, and exceptions may be granted on a case-by-case basis.
 
 However, please check if it's possible to disable a problematic subset of the
diff --git a/doc/packages/locales.section.md b/doc/packages/locales.section.md
index f7339131a7b8..2e39ac9e49ed 100644
--- a/doc/packages/locales.section.md
+++ b/doc/packages/locales.section.md
@@ -2,4 +2,4 @@
 
 To allow simultaneous use of packages linked against different versions of `glibc` with different locale archive formats, Nixpkgs patches `glibc` to rely on the `LOCALE_ARCHIVE` environment variable.
 
-On non-NixOS distributions, this variable is obviously not set. This can cause regressions in language support or even crashes in some Nixpkgs-provided programs. The simplest way to mitigate this problem is exporting the `LOCALE_ARCHIVE` variable pointing to `${glibcLocales}/lib/locale/locale-archive`. The drawback (and the reason this is not the default) is the relatively large (a hundred MiB) size of the full set of locales. It is possible to build a custom set of locales by overriding parameters `allLocales` and `locales` of the package.
+On non-NixOS distributions, this variable is not set. This can cause regressions in language support or even crashes in some Nixpkgs-provided programs. The simplest way to mitigate this problem is exporting the `LOCALE_ARCHIVE` variable pointing to `${glibcLocales}/lib/locale/locale-archive`. The drawback (and the reason this is not the default) is the relatively large (a hundred MiB) size of the full set of locales. It is possible to build a custom set of locales by overriding parameters `allLocales` and `locales` of the package.
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index f7756c8167b9..0f190eee9daa 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -613,7 +613,7 @@ Specifies the phases. You can change the order in which phases are executed, or
 
 The elements of `phases` must not contain spaces. If `phases` is specified as a Nix Language attribute, it should be specified as lists instead of strings. The same rules apply to the `*Phases` variables.
 
-It is discouraged to set this variable, as it is easy to miss some important functionality hidden in some of the less obviously needed phases (like `fixupPhase` which patches the shebang of scripts).
+It is discouraged to set this variable, as it is easy to miss some important functionality hidden in some of the less obvious phases (like `fixupPhase` which patches the shebang of scripts).
 Usually, if you just want to add a few phases, it’s more convenient to set one of the `*Phases` variables below.
 
 ##### `prePhases` {#var-stdenv-prePhases}
