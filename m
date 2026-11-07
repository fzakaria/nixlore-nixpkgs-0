From: "Payas Relekar" <payas@relekar.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: remove bhankas
Date: Sat, 07 Nov 2026 08:58:46 +0000
Message-ID: <584338.patch.5fc035820988@nixpkgs.nixlore.dev>
In-Reply-To: <584338@nixpkgs.nixlore.dev>
References: <584338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584338/commits/5fc035820988e88936e37130b5082150d228153b
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 6 ------
 nixos/modules/services/misc/workout-tracker.nix | 2 +-
 nixos/modules/services/web-apps/goatcounter.nix | 2 +-
 nixos/modules/services/web-apps/ocis.nix        | 1 -
 nixos/tests/goatcounter.nix                     | 2 +-
 nixos/tests/ocis.nix                            | 1 -
 nixos/tests/workout-tracker.nix                 | 2 +-
 pkgs/by-name/go/go-org/package.nix              | 2 +-
 pkgs/by-name/oc/ocis_5-bin/package.nix          | 2 --
 pkgs/by-name/wo/workout-tracker/package.nix     | 1 -
 10 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28162a7e4f30..974b6277c138 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3799,12 +3799,6 @@
     githubId = 34919100;
     name = "Brendan Hall";
   };
-  bhankas = {
-    email = "payas@relekar.org";
-    github = "bhankas";
-    githubId = 24254289;
-    name = "Payas Relekar";
-  };
   bhansconnect = {
     github = "bhansconnect";
     githubId = 8334696;
diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
index 617363e6c398..269cd3491311 100644
--- a/nixos/modules/services/misc/workout-tracker.nix
+++ b/nixos/modules/services/misc/workout-tracker.nix
@@ -80,5 +80,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ bhankas ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
index 318915fb88ff..f3b289a84e0b 100644
--- a/nixos/modules/services/web-apps/goatcounter.nix
+++ b/nixos/modules/services/web-apps/goatcounter.nix
@@ -76,5 +76,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ bhankas ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index 004010abc157..6fb0fd3a8582 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -201,7 +201,6 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-    bhankas
     ramblurr
   ];
 }
diff --git a/nixos/tests/goatcounter.nix b/nixos/tests/goatcounter.nix
index b3dfe6f267f7..8ef9d87e95eb 100644
--- a/nixos/tests/goatcounter.nix
+++ b/nixos/tests/goatcounter.nix
@@ -3,7 +3,7 @@
 {
   name = "goatcounter";
 
-  meta.maintainers = with lib.maintainers; [ bhankas ];
+  meta.maintainers = [ ];
 
   nodes.machine =
     { config, ... }:
diff --git a/nixos/tests/ocis.nix b/nixos/tests/ocis.nix
index 275a13799035..5d1a3b8ff3de 100644
--- a/nixos/tests/ocis.nix
+++ b/nixos/tests/ocis.nix
@@ -163,7 +163,6 @@ in
   name = "ocis";
 
   meta.maintainers = with lib.maintainers; [
-    bhankas
     ramblurr
   ];
 
diff --git a/nixos/tests/workout-tracker.nix b/nixos/tests/workout-tracker.nix
index b937e3e6e09e..eadcc9850bb1 100644
--- a/nixos/tests/workout-tracker.nix
+++ b/nixos/tests/workout-tracker.nix
@@ -3,7 +3,7 @@
 {
   name = "workout-tracker";
 
-  meta.maintainers = with lib.maintainers; [ bhankas ];
+  meta.maintainers = [ ];
 
   nodes.machine =
     { config, ... }:
diff --git a/pkgs/by-name/go/go-org/package.nix b/pkgs/by-name/go/go-org/package.nix
index 1fd1189485e0..e2816d842d7f 100644
--- a/pkgs/by-name/go/go-org/package.nix
+++ b/pkgs/by-name/go/go-org/package.nix
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     description = "Org-mode parser and static site generator in go";
     homepage = "https://niklasfasching.github.io/go-org";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bhankas ];
+    maintainers = [ ];
     mainProgram = "go-org";
   };
 })
diff --git a/pkgs/by-name/oc/ocis_5-bin/package.nix b/pkgs/by-name/oc/ocis_5-bin/package.nix
index 00e35dfab40c..623b3633f4b1 100644
--- a/pkgs/by-name/oc/ocis_5-bin/package.nix
+++ b/pkgs/by-name/oc/ocis_5-bin/package.nix
@@ -64,8 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       ramblurr
-      bhankas
-      ramblurr
     ];
 
     platforms =
diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index e7827d7cdf75..6572fea1e48d 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -69,7 +69,6 @@ buildGoModule {
     license = lib.licenses.mit;
     mainProgram = "workout-tracker";
     maintainers = with lib.maintainers; [
-      bhankas
       sikmir
     ];
   };
