From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop nek0
Date: Thu, 12 Feb 2026 15:45:33 +0000
Message-ID: <489825.patch.9cb385d421eb@nixpkgs.nixlore.dev>
In-Reply-To: <489825@nixpkgs.nixlore.dev>
References: <489825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489825/commits/9cb385d421ebbc875d5481f878055e44ab2f1806
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ------
 pkgs/by-name/kr/krita-unwrapped/package.nix | 1 -
 pkgs/by-name/ks/kseexpr/package.nix         | 2 +-
 pkgs/by-name/la/lager/package.nix           | 2 +-
 pkgs/by-name/zu/zug/package.nix             | 2 +-
 5 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3c6fe29eb87..4c10eca0cf36 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18666,12 +18666,6 @@
     githubId = 166791;
     name = "Neil Mayhew";
   };
-  nek0 = {
-    email = "nek0@nek0.eu";
-    github = "nek0";
-    githubId = 1859691;
-    name = "Amedeo Molnár";
-  };
   nekitdev = {
     email = "nekit@nekit.dev";
     github = "nekitdev";
diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
index 18eb4de3e7b1..2b4832005846 100644
--- a/pkgs/by-name/kr/krita-unwrapped/package.nix
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -153,7 +153,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://krita.org/";
     maintainers = with lib.maintainers; [
       sifmelcara
-      nek0
     ];
     mainProgram = "krita";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ks/kseexpr/package.nix b/pkgs/by-name/ks/kseexpr/package.nix
index 2df3ab19c848..fafad3921687 100644
--- a/pkgs/by-name/ks/kseexpr/package.nix
+++ b/pkgs/by-name/ks/kseexpr/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://invent.kde.org/graphics/kseexpr";
     description = "Embeddable expression evaluation engine";
-    maintainers = with lib.maintainers; [ nek0 ];
+    maintainers = [ ];
     license = lib.licenses.lgpl3Plus;
   };
 })
diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
index 248c8ee0f4cf..3d5ed2498317 100644
--- a/pkgs/by-name/la/lager/package.nix
+++ b/pkgs/by-name/la/lager/package.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/arximboldi/lager";
     description = "C++ library for value-oriented design using the unidirectional data-flow architecture — Redux for C++";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nek0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
index 97eb691bbb90..2ffc1c446ec5 100644
--- a/pkgs/by-name/zu/zug/package.nix
+++ b/pkgs/by-name/zu/zug/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/arximboldi/zug";
     description = "Library for functional interactive c++ programs";
-    maintainers = with lib.maintainers; [ nek0 ];
+    maintainers = [ ];
     license = lib.licenses.boost;
   };
 })
