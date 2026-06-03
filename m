From: "Jade Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add jade
Date: Wed, 03 Jun 2026 17:00:19 +0000
Message-ID: <527659.patch.15a909e8d75f@nixpkgs.nixlore.dev>
In-Reply-To: <527659@nixpkgs.nixlore.dev>
References: <527659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527659/commits/15a909e8d75fff879ca96c9ee9a76193b32b6b7a
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 nixos/modules/services/hardware/hddfancontrol.nix    |  2 +-
 .../editors/kakoune/plugins/overrides.nix            |  2 +-
 pkgs/by-name/au/autotier/package.nix                 |  2 +-
 pkgs/by-name/hd/hddfancontrol/package.nix            |  2 +-
 pkgs/by-name/li/lib45d/package.nix                   |  2 +-
 .../python-modules/imbalanced-learn/default.nix      |  2 +-
 .../python-modules/pyquerylist/default.nix           |  2 +-
 .../python-modules/sklearn-compat/default.nix        |  2 +-
 9 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 292e24c778dc..25e9561b0582 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12092,6 +12092,12 @@
     github = "Jaculabilis";
     githubId = 10787844;
   };
+  jadewilk = {
+    name = "Jade Wilk";
+    email = "p.wilk@student.reading.ac.uk";
+    github = "jadewilk";
+    githubId = 50517631;
+  };
   jaduff = {
     email = "jdduffpublic@proton.me";
     github = "jaduff";
@@ -21588,12 +21594,6 @@
     githubId = 43863;
     name = "Philip Taron";
   };
-  philipwilk = {
-    name = "Philip Wilk";
-    email = "p.wilk@student.reading.ac.uk";
-    github = "philipwilk";
-    githubId = 50517631;
-  };
   philocalyst = {
     name = "Myles Wirth";
     email = "milestheperson@posteo.net";
diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
index 567d6295ed1c..e6f80950b91b 100644
--- a/nixos/modules/services/hardware/hddfancontrol.nix
+++ b/nixos/modules/services/hardware/hddfancontrol.nix
@@ -10,7 +10,7 @@ let
 in
 
 {
-  meta.maintainers = with lib.maintainers; [ philipwilk ];
+  meta.maintainers = with lib.maintainers; [ jadewilk ];
 
   imports = [
     (lib.mkRemovedOptionModule [
diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
index ed0cbd1c17e5..054ad9cebd92 100644
--- a/pkgs/applications/editors/kakoune/plugins/overrides.nix
+++ b/pkgs/applications/editors/kakoune/plugins/overrides.nix
@@ -230,7 +230,7 @@ self: super: {
       homepage = "https://github.com/catppuccin/kakoune/";
       license = lib.licenses.mit;
       platforms = lib.platforms.all;
-      maintainers = with lib.maintainers; [ philipwilk ];
+      maintainers = with lib.maintainers; [ jadewilk ];
     };
   };
 }
diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
index 0f6acdfc068a..77a5eb87119f 100644
--- a/pkgs/by-name/au/autotier/package.nix
+++ b/pkgs/by-name/au/autotier/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/45Drives/autotier";
     description = "Passthrough FUSE filesystem that intelligently moves files between storage tiers based on frequency of use, file age, and tier fullness";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ philipwilk ];
+    maintainers = with lib.maintainers; [ jadewilk ];
     mainProgram = "autotier"; # cli, for file system use autotierfs
     platforms = lib.platforms.linux; # uses io_uring so only available on linux not unix
   };
diff --git a/pkgs/by-name/hd/hddfancontrol/package.nix b/pkgs/by-name/hd/hddfancontrol/package.nix
index 089dd611b092..8822ea5a6d98 100644
--- a/pkgs/by-name/hd/hddfancontrol/package.nix
+++ b/pkgs/by-name/hd/hddfancontrol/package.nix
@@ -66,7 +66,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       benley
-      philipwilk
+      jadewilk
     ];
     mainProgram = "hddfancontrol";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/li/lib45d/package.nix b/pkgs/by-name/li/lib45d/package.nix
index 33dcb2aa08e9..9deb5a4f8ddf 100644
--- a/pkgs/by-name/li/lib45d/package.nix
+++ b/pkgs/by-name/li/lib45d/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/45Drives/lib45d";
     description = "45Drives C++ Library";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ philipwilk ];
+    maintainers = with lib.maintainers; [ jadewilk ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index 15ac55cb6783..65d8e16aec29 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -83,7 +83,7 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       rmcgibbo
-      philipwilk
+      jadewilk
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
index af03588470e7..0d91523a101f 100644
--- a/pkgs/development/python-modules/pyquerylist/default.nix
+++ b/pkgs/development/python-modules/pyquerylist/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage {
     description = "Extension of base Python list that you can query";
     homepage = "https://github.com/markmuetz/pyquerylist";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ philipwilk ];
+    maintainers = with lib.maintainers; [ jadewilk ];
   };
 }
diff --git a/pkgs/development/python-modules/sklearn-compat/default.nix b/pkgs/development/python-modules/sklearn-compat/default.nix
index 59da0f123eb9..494a080ce458 100644
--- a/pkgs/development/python-modules/sklearn-compat/default.nix
+++ b/pkgs/development/python-modules/sklearn-compat/default.nix
@@ -47,6 +47,6 @@ buildPythonPackage rec {
     description = "Ease multi-version support for scikit-learn compatible library";
     homepage = "https://github.com/sklearn-compat/sklearn-compat";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ philipwilk ];
+    maintainers = with lib.maintainers; [ jadewilk ];
   };
 }
