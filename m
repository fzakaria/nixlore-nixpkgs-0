From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnat{,13,14,15,16}Packages: add sempiternal-aurora as maintainer
Date: Mon, 18 May 2026 12:16:54 +0000
Message-ID: <521558.patch.9cf51da35170@nixpkgs.nixlore.dev>
In-Reply-To: <521558@nixpkgs.nixlore.dev>
References: <521558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521558/commits/9cf51da35170c39f4ac7ba2079ecb1f68ac3da27
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ada-modules/gnatcoll/bindings.nix | 5 ++++-
 pkgs/development/ada-modules/gnatcoll/core.nix     | 5 ++++-
 pkgs/development/ada-modules/gnatcoll/db.nix       | 5 ++++-
 pkgs/development/ada-modules/gnatprove/default.nix | 5 ++++-
 pkgs/development/ada-modules/gpr2/default.nix      | 5 ++++-
 pkgs/development/ada-modules/gprbuild/boot.nix     | 5 ++++-
 pkgs/development/ada-modules/xmlada/default.nix    | 5 ++++-
 7 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
index ac36f2eb242f..aec688c0e1b5 100644
--- a/pkgs/development/ada-modules/gnatcoll/bindings.nix
+++ b/pkgs/development/ada-modules/gnatcoll/bindings.nix
@@ -97,6 +97,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AdaCore/gnatcoll-bindings";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
   };
 })
diff --git a/pkgs/development/ada-modules/gnatcoll/core.nix b/pkgs/development/ada-modules/gnatcoll/core.nix
index 7a404754dc93..73786dbffe40 100644
--- a/pkgs/development/ada-modules/gnatcoll/core.nix
+++ b/pkgs/development/ada-modules/gnatcoll/core.nix
@@ -72,7 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AdaCore/gnatcoll-core";
     description = "GNAT Components Collection - Core packages";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/gnatcoll/db.nix b/pkgs/development/ada-modules/gnatcoll/db.nix
index e6296bd0d793..1269623bf409 100644
--- a/pkgs/development/ada-modules/gnatcoll/db.nix
+++ b/pkgs/development/ada-modules/gnatcoll/db.nix
@@ -105,7 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GNAT Components Collection - Database packages";
     homepage = "https://github.com/AdaCore/gnatcoll-db";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index 08f32dcad85a..5e12eac1c16f 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -251,7 +251,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Software development technology specifically designed for engineering high-reliability applications";
     homepage = "https://github.com/AdaCore/spark2014";
-    maintainers = [ lib.maintainers.jiegec ];
+    maintainers = with lib.maintainers; [
+      jiegec
+      sempiternal-aurora
+    ];
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/development/ada-modules/gpr2/default.nix b/pkgs/development/ada-modules/gpr2/default.nix
index a641d7b82dd2..7447597587b4 100644
--- a/pkgs/development/ada-modules/gpr2/default.nix
+++ b/pkgs/development/ada-modules/gpr2/default.nix
@@ -81,7 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
       llvm-exception
       gpl3Only
     ];
-    maintainers = with lib.maintainers; [ heijligen ];
+    maintainers = with lib.maintainers; [
+      heijligen
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
index d32f71fb4d17..28528f2877b4 100644
--- a/pkgs/development/ada-modules/gprbuild/boot.nix
+++ b/pkgs/development/ada-modules/gprbuild/boot.nix
@@ -106,7 +106,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multi-language extensible build tool";
     homepage = "https://github.com/AdaCore/gprbuild";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/xmlada/default.nix b/pkgs/development/ada-modules/xmlada/default.nix
index 004e8452c060..3c351c653e88 100644
--- a/pkgs/development/ada-modules/xmlada/default.nix
+++ b/pkgs/development/ada-modules/xmlada/default.nix
@@ -33,7 +33,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "XML/Ada: An XML parser for Ada";
     homepage = "https://github.com/AdaCore/xmlada";
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
   };
