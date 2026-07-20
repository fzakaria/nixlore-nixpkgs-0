From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] doc: break complex sentences into simple ones
Date: Mon, 20 Jul 2026 03:13:21 +0000
Message-ID: <543687.patch.e339c0a773b6@nixpkgs.nixlore.dev>
In-Reply-To: <543687@nixpkgs.nixlore.dev>
References: <543687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543687/commits/e339c0a773b613b944c2ad71933fe0fec66e6987
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index b42632f71646..391f42be752c 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -223,7 +223,7 @@ If `null` (which is the default value), the one included in `src` is used.
 
 `env`
 : Extra environment variables to set during the build.
-These are also set inside the [development environment defined by the `passthru.env` attribute in the returned derivation](#haskell-development-environments), but are not set inside a development environment built with [](#haskell-shellFor) that includes this package.
+These are also set inside the [development environment defined by the `passthru.env` attribute in the returned derivation](#haskell-development-environments). They are not set inside a development environment built with [](#haskell-shellFor) that includes this package.
 
 `configureFlags`
 : Extra flags passed when executing the `configure` command of `Setup.hs`.
@@ -573,8 +573,7 @@ $ nix-shell -A haskellPackages.random.env '<nixpkgs>'
 
 The environment contains a GHC which is set up so it finds all
 dependencies of `random`. This environment does not mirror
-the environment used to build the package, but is intended as a convenient
-tool for development and simple debugging. `env` relies on the `ghcWithPackages`
+the environment used to build the package. It is a convenient tool for development and simple debugging. `env` relies on the `ghcWithPackages`
 wrapper which automatically injects a pre-populated package-db into every
 GHC invocation. In contrast, using `nix-shell -A haskellPackages.random` does not result in an environment in which the dependencies are in GHCs package
 database. Instead, the Haskell builder passes in all dependencies explicitly
