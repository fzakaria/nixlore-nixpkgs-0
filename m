From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop jitwit
Date: Wed, 21 Oct 2026 23:31:33 +0000
Message-ID: <577112.patch.05db418efaa9@nixpkgs.nixlore.dev>
In-Reply-To: <577112@nixpkgs.nixlore.dev>
References: <577112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577112/commits/05db418efaa95a176b8473bd4c2cff132802dbfa
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since September 2020, see #576595.
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/ch/chez-matchable/package.nix | 2 +-
 pkgs/by-name/ch/chez-mit/package.nix       | 2 +-
 pkgs/by-name/ch/chez-scmutils/package.nix  | 2 +-
 pkgs/by-name/ch/chez-srfi/package.nix      | 2 +-
 5 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index edbb456f1e08..e63ca99a5765 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13730,12 +13730,6 @@
     githubId = 184898;
     name = "Jirka Marsik";
   };
-  jitwit = {
-    email = "jrn@bluefarm.ca";
-    github = "jitwit";
-    githubId = 51518420;
-    name = "jitwit";
-  };
   jjacke13 = {
     email = "vaios.k@pm.me";
     github = "jjacke13";
diff --git a/pkgs/by-name/ch/chez-matchable/package.nix b/pkgs/by-name/ch/chez-matchable/package.nix
index 229bf43e9ddb..026528008e9e 100644
--- a/pkgs/by-name/ch/chez-matchable/package.nix
+++ b/pkgs/by-name/ch/chez-matchable/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Library for ChezScheme providing the portable hygienic pattern matcher by Alex Shinn";
     homepage = "https://github.com/fedeinthemix/chez-matchable/";
-    maintainers = [ lib.maintainers.jitwit ];
+    maintainers = [ ];
     license = lib.licenses.publicDomain;
   };
 
diff --git a/pkgs/by-name/ch/chez-mit/package.nix b/pkgs/by-name/ch/chez-mit/package.nix
index e6e0fd7ebd12..57d2d5a24df6 100644
--- a/pkgs/by-name/ch/chez-mit/package.nix
+++ b/pkgs/by-name/ch/chez-mit/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "MIT/GNU Scheme compatibility library for Chez Scheme";
     homepage = "https://github.com/fedeinthemix/chez-mit/";
-    maintainers = [ lib.maintainers.jitwit ];
+    maintainers = [ ];
     license = lib.licenses.gpl3Plus;
     broken = stdenv.hostPlatform.isDarwin;
   };
diff --git a/pkgs/by-name/ch/chez-scmutils/package.nix b/pkgs/by-name/ch/chez-scmutils/package.nix
index 7464cf168cbe..6abf72dd58b8 100644
--- a/pkgs/by-name/ch/chez-scmutils/package.nix
+++ b/pkgs/by-name/ch/chez-scmutils/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Port of the 'MIT Scmutils' library to Chez Scheme";
     homepage = "https://github.com/fedeinthemix/chez-scmutils/";
-    maintainers = [ lib.maintainers.jitwit ];
+    maintainers = [ ];
     license = lib.licenses.gpl3;
   };
 
diff --git a/pkgs/by-name/ch/chez-srfi/package.nix b/pkgs/by-name/ch/chez-srfi/package.nix
index 72b043217690..6733d541a81f 100644
--- a/pkgs/by-name/ch/chez-srfi/package.nix
+++ b/pkgs/by-name/ch/chez-srfi/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "This package provides a collection of SRFI libraries for Chez Scheme";
     homepage = "https://github.com/fedeinthemix/chez-srfi/";
-    maintainers = [ lib.maintainers.jitwit ];
+    maintainers = [ ];
     license = lib.licenses.x11;
   };
 
