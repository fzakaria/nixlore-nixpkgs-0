From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbil*: license asl20 -> asl20 AND lgpl21Only
Date: Thu, 01 Oct 2026 11:22:22 +0000
Message-ID: <568990.patch.f415bd086e41@nixpkgs.nixlore.dev>
In-Reply-To: <568990@nixpkgs.nixlore.dev>
References: <568990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568990/commits/f415bd086e417c9d514e2594e34ea012da2b78f8
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/build.nix          | 7 ++++++-
 pkgs/development/compilers/gerbil/gerbil-leveldb.nix | 7 ++++++-
 pkgs/development/compilers/gerbil/gerbil-libxml.nix  | 7 ++++++-
 pkgs/development/compilers/gerbil/gerbil-libyaml.nix | 7 ++++++-
 pkgs/development/compilers/gerbil/gerbil-lmdb.nix    | 7 ++++++-
 pkgs/development/compilers/gerbil/gerbil-mysql.nix   | 7 ++++++-
 6 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
index 59831e36714c..7b65918cfaa0 100644
--- a/pkgs/development/compilers/gerbil/build.nix
+++ b/pkgs/development/compilers/gerbil/build.nix
@@ -135,7 +135,12 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Gerbil Scheme";
     homepage = "https://github.com/vyzo/gerbil";
-    license = lib.licenses.lgpl21Only; # dual, also asl20, like Gambit
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        lgpl21Only
+      ];
     # NB regarding platforms: regularly tested on Linux and on macOS.
     # Please report success and/or failure to fare.
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/compilers/gerbil/gerbil-leveldb.nix b/pkgs/development/compilers/gerbil/gerbil-leveldb.nix
index d5adf82acac1..f4a9a1e01327 100644
--- a/pkgs/development/compilers/gerbil/gerbil-leveldb.nix
+++ b/pkgs/development/compilers/gerbil/gerbil-leveldb.nix
@@ -28,7 +28,12 @@
   meta = {
     description = "LevelDB bindings for Gerbil";
     homepage = "https://github.com/mighty-gerbils/gerbil-leveldb";
-    license = lib.licenses.asl20;
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        lgpl21Only
+      ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fare ];
   };
diff --git a/pkgs/development/compilers/gerbil/gerbil-libxml.nix b/pkgs/development/compilers/gerbil/gerbil-libxml.nix
index c40d05d549c9..119634c3ba25 100644
--- a/pkgs/development/compilers/gerbil/gerbil-libxml.nix
+++ b/pkgs/development/compilers/gerbil/gerbil-libxml.nix
@@ -28,7 +28,12 @@
   meta = {
     description = "libxml bindings for Gerbil";
     homepage = "https://github.com/mighty-gerbils/gerbil-libxml";
-    license = lib.licenses.asl20;
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        lgpl21Only
+      ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fare ];
   };
diff --git a/pkgs/development/compilers/gerbil/gerbil-libyaml.nix b/pkgs/development/compilers/gerbil/gerbil-libyaml.nix
index dbf3d1cb0566..99f3e0e801b0 100644
--- a/pkgs/development/compilers/gerbil/gerbil-libyaml.nix
+++ b/pkgs/development/compilers/gerbil/gerbil-libyaml.nix
@@ -28,7 +28,12 @@
   meta = {
     description = "libyaml bindings for Gerbil";
     homepage = "https://github.com/mighty-gerbils/gerbil-libyaml";
-    license = lib.licenses.asl20;
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        lgpl21Only
+      ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fare ];
   };
diff --git a/pkgs/development/compilers/gerbil/gerbil-lmdb.nix b/pkgs/development/compilers/gerbil/gerbil-lmdb.nix
index 66cb080ea084..01f23b0dd464 100644
--- a/pkgs/development/compilers/gerbil/gerbil-lmdb.nix
+++ b/pkgs/development/compilers/gerbil/gerbil-lmdb.nix
@@ -28,7 +28,12 @@
   meta = {
     description = "LMDB bindings for Gerbil";
     homepage = "https://github.com/mighty-gerbils/gerbil-lmdb";
-    license = lib.licenses.asl20;
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        lgpl21Only
+      ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fare ];
   };
diff --git a/pkgs/development/compilers/gerbil/gerbil-mysql.nix b/pkgs/development/compilers/gerbil/gerbil-mysql.nix
index e8ab00d4bb13..20915ee37085 100644
--- a/pkgs/development/compilers/gerbil/gerbil-mysql.nix
+++ b/pkgs/development/compilers/gerbil/gerbil-mysql.nix
@@ -28,7 +28,12 @@
   meta = {
     description = "MySQL bindings for Gerbil";
     homepage = "https://github.com/mighty-gerbils/gerbil-mysql";
-    license = lib.licenses.asl20;
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        lgpl21Only
+      ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fare ];
   };
