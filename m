From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] pkgs/stdenv: fix typos
Date: Thu, 11 Sep 2025 16:39:10 +0000
Message-ID: <442086.patch.09643973d99f@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/09643973d99f8cfeaae555546e7b8b67c190e4ce
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/booter.nix                        | 2 +-
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 2 +-
 pkgs/stdenv/generic/default.nix               | 2 +-
 pkgs/stdenv/linux/default.nix                 | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 81458cdb0339..35a0498706fc 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -31,7 +31,7 @@
 #   [ pkgset -> (args to stage/default.nix) or ({ __raw = true; } // pkgs) ]
 #   -> pkgset
 #
-# In english: This takes a list of function from the previous stage pkgset and
+# In English: This takes a list of function from the previous stage pkgset and
 # returns the final pkgset. Each of those functions returns, if `__raw` is
 # undefined or false, args for this stage's pkgset (the most complex and
 # important arg is the stdenv), or, if `__raw = true`, simply this stage's
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index a716ca389d1c..46c463bf4884 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -230,7 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
           rpath='@loader_path/..'
           ;;
         *)
-          echo unkown executable $1 >&2
+          echo unknown executable $1 >&2
           exit 1
           ;;
         esac
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 4d9bb81fbbce..d28af17692cb 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -8,7 +8,7 @@ let
       initialPath,
 
       # If we don't have a C compiler, we might either have `cc = null` or `cc =
-      # throw ...`, but if we do have a C compiler we should definiely have `cc !=
+      # throw ...`, but if we do have a C compiler we should definitely have `cc !=
       # null`.
       #
       # TODO(@Ericson2314): Add assert without creating infinite recursion
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index bd26a6024ce5..790e43345024 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -23,7 +23,7 @@
 # Stages are described below along with their definitions.
 #
 # Debugging stdenv dependency graph:
-# An useful tool to explore dependencies across stages is to use
+# A useful tool to explore dependencies across stages is to use
 # '__bootPackages' attribute of 'stdenv. Examples of last 3 stages:
 # - stdenv
 # - stdenv.__bootPackages.stdenv
