From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.sqlite3: rename from ocaml_sqlite3
Date: Fri, 21 Aug 2026 05:31:28 +0000
Message-ID: <554931.patch.14337148d6cc@nixpkgs.nixlore.dev>
In-Reply-To: <554931@nixpkgs.nixlore.dev>
References: <554931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554931/commits/14337148d6cc6af458ba03cc368b6e6340797901
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/google-drive-ocamlfuse/default.nix          | 4 ++--
 pkgs/by-name/do/docfd/package.nix                          | 2 +-
 pkgs/by-name/in/infer/package.nix                          | 2 +-
 pkgs/by-name/li/liquidsoap/package.nix                     | 2 +-
 pkgs/by-name/oc/ocaml-pds/package.nix                      | 2 +-
 pkgs/by-name/se/seppo/package.nix                          | 2 +-
 pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix    | 4 ++--
 pkgs/development/ocaml-modules/ocsipersist/sqlite.nix      | 4 ++--
 pkgs/development/ocaml-modules/sqlite3/default.nix         | 7 +++----
 pkgs/top-level/ocaml-packages.nix                          | 5 +++--
 10 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
index 4260630190a4..19c305a9dd2e 100644
--- a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
+++ b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
@@ -6,7 +6,7 @@
   extlib,
   fuse3,
   gapi-ocaml,
-  ocaml_sqlite3,
+  sqlite3,
   otoml,
   tiny_httpd,
   ounit2,
@@ -32,7 +32,7 @@ buildDunePackage (finalAttrs: {
     extlib
     fuse3
     gapi-ocaml
-    ocaml_sqlite3
+    sqlite3
     otoml
     tiny_httpd
   ];
diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
index 71af558b3691..2771bf1addae 100644
--- a/pkgs/by-name/do/docfd/package.nix
+++ b/pkgs/by-name/do/docfd/package.nix
@@ -54,7 +54,7 @@ ocamlPackages.buildDunePackage rec {
     nottui
     nottui-unix
     notty-community
-    ocaml_sqlite3
+    sqlite3
     ocolor
     oseq
     ppx_deriving
diff --git a/pkgs/by-name/in/infer/package.nix b/pkgs/by-name/in/infer/package.nix
index 938573476336..eed9dec8d202 100644
--- a/pkgs/by-name/in/infer/package.nix
+++ b/pkgs/by-name/in/infer/package.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation {
     saturn
     sedlex
     spawn
-    ocaml_sqlite3
+    sqlite3
     tdigest
     xmlm
     zarith
diff --git a/pkgs/by-name/li/liquidsoap/package.nix b/pkgs/by-name/li/liquidsoap/package.nix
index 56a6d390222b..c0eefe665671 100644
--- a/pkgs/by-name/li/liquidsoap/package.nix
+++ b/pkgs/by-name/li/liquidsoap/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     ocamlPackages.shine
     ocamlPackages.soundtouch
     ocamlPackages.speex
-    ocamlPackages.ocaml_sqlite3
+    ocamlPackages.sqlite3
     ocamlPackages.srt
     ocamlPackages.ssl
     ocamlPackages.taglib
diff --git a/pkgs/by-name/oc/ocaml-pds/package.nix b/pkgs/by-name/oc/ocaml-pds/package.nix
index 821bb18e0e80..1bb6f37a90b6 100644
--- a/pkgs/by-name/oc/ocaml-pds/package.nix
+++ b/pkgs/by-name/oc/ocaml-pds/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     process
     sedlex
     toml
-    ocaml_sqlite3
+    sqlite3
   ];
 
   buildFlags = [ "all" ];
diff --git a/pkgs/by-name/se/seppo/package.nix b/pkgs/by-name/se/seppo/package.nix
index de64312ee235..56f31d74bad0 100644
--- a/pkgs/by-name/se/seppo/package.nix
+++ b/pkgs/by-name/se/seppo/package.nix
@@ -44,7 +44,7 @@ ocamlPackages.buildDunePackage {
     lambdasoup
     lwt_ppx
     mirage-crypto-rng
-    ocaml_sqlite3
+    sqlite3
     optint
     safepass
     timedesc
diff --git a/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix b/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix
index 03cefdc7737e..7787a2147051 100644
--- a/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix
+++ b/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix
@@ -1,7 +1,7 @@
 {
   buildDunePackage,
   caqti,
-  ocaml_sqlite3,
+  sqlite3,
   alcotest,
   dune-site,
 }:
@@ -12,7 +12,7 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     caqti
-    ocaml_sqlite3
+    sqlite3
   ];
 
   checkInputs = [
diff --git a/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix b/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix
index aed27a3d03b7..c1c088b7836f 100644
--- a/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix
+++ b/pkgs/development/ocaml-modules/ocsipersist/sqlite.nix
@@ -2,7 +2,7 @@
   buildDunePackage,
   ocsipersist,
   logs,
-  ocaml_sqlite3,
+  sqlite3,
   ocsigen_server,
 }:
 
@@ -12,7 +12,7 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     logs
-    ocaml_sqlite3
+    sqlite3
     ocsipersist
   ];
 
diff --git a/pkgs/development/ocaml-modules/sqlite3/default.nix b/pkgs/development/ocaml-modules/sqlite3/default.nix
index 3ba7a2b2215b..290c9e5a105e 100644
--- a/pkgs/development/ocaml-modules/sqlite3/default.nix
+++ b/pkgs/development/ocaml-modules/sqlite3/default.nix
@@ -7,14 +7,13 @@
   dune-configurator,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "sqlite3";
   version = "5.4.2";
-  duneVersion = "3";
   minimalOCamlVersion = "4.12";
 
   src = fetchurl {
-    url = "https://github.com/mmottl/sqlite3-ocaml/releases/download/${version}/sqlite3-${version}.tbz";
+    url = "https://github.com/mmottl/sqlite3-ocaml/releases/download/${finalAttrs.version}/sqlite3-${finalAttrs.version}.tbz";
     hash = "sha256-MvaPB49L6u1R68J5/vRhRSBf2Yz2x5/pVSGGAfICYhw=";
   };
 
@@ -32,4 +31,4 @@ buildDunePackage rec {
       vbgl
     ];
   };
-}
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0709daa1beba..6a583c73c05f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1513,8 +1513,6 @@ let
 
         ocaml-sat-solvers = callPackage ../development/ocaml-modules/ocaml-sat-solvers { };
 
-        ocaml_sqlite3 = callPackage ../development/ocaml-modules/sqlite3 { };
-
         ocaml-syntax-shims = callPackage ../development/ocaml-modules/ocaml-syntax-shims { };
 
         ocaml-version = callPackage ../development/ocaml-modules/ocaml-version { };
@@ -2063,6 +2061,8 @@ let
 
         spices = callPackage ../development/ocaml-modules/spices { };
 
+        sqlite3 = callPackage ../development/ocaml-modules/sqlite3 { };
+
         srt = callPackage ../development/ocaml-modules/srt {
           inherit (pkgs) srt;
         };
@@ -2382,6 +2382,7 @@ let
         ocaml-vdom = throw "2023-10-09: ocamlPackages.ocaml-vdom was renamed to ocamlPackages.vdom";
         ocaml_lwt = throw "ocamlPackages.ocaml_lwt has been renamed to ocamlPackages.lwt"; # Added 2025-12-05
         ocaml_mysql = throw "ocamlPackages.ocaml_mysql is not maintained, use ocamlPackages.mariadb instead";
+        ocaml_sqlite3 = sqlite3; # Added 2026-08-21
         ocamlfuse = throw "ocamlPackages.ocamlfuse has been removed as it depends on fuse2";
         ocamlgraph_gtk = throw "ocamlPackages.ocamlgraph_gtk has been removed as it depends onlibgnomecanvas, which has been removed from Nixpkgs. Consider using ocamlPackages.ocamlgraph instead."; # Added 2026-07-23
         torch = throw "ocamlPackages.torch has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
