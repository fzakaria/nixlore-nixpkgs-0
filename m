From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arviz: 1.2.0 -> 1.3.0
Date: Tue, 11 Aug 2026 23:00:24 +0000
Message-ID: <551661.patch.aeeec63b7661@nixpkgs.nixlore.dev>
In-Reply-To: <551661@nixpkgs.nixlore.dev>
References: <551661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551661/commits/aeeec63b7661c3e3884c52c6fa540d8d782431a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/v1.2.0...v1.3.0

Changelog: https://github.com/arviz-devs/arviz/blob/v1.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz-base/default.nix  | 5 +++--
 pkgs/development/python-modules/arviz-plots/default.nix | 5 +++--
 pkgs/development/python-modules/arviz-stats/default.nix | 5 +++--
 pkgs/development/python-modules/arviz/default.nix       | 4 ++--
 4 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/arviz-base/default.nix b/pkgs/development/python-modules/arviz-base/default.nix
index 814e3b911a0d..c85c438ea8a2 100644
--- a/pkgs/development/python-modules/arviz-base/default.nix
+++ b/pkgs/development/python-modules/arviz-base/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  arviz,
   fetchFromGitHub,
 
   # build-system
@@ -24,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz-base";
-  version = "1.2.0";
+  inherit (arviz) version;
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz-base";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IMS5t+ezAoALBxk0PnX7G+DFNfYW20Qd+/M2p1IzktA=";
+    hash = "sha256-viGjQrAeelzC7DBqMA4kltBllDAXJvymWdntOMYapEA=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/arviz-plots/default.nix b/pkgs/development/python-modules/arviz-plots/default.nix
index 315287e2b741..985551deab73 100644
--- a/pkgs/development/python-modules/arviz-plots/default.nix
+++ b/pkgs/development/python-modules/arviz-plots/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  arviz,
   fetchFromGitHub,
 
   # build-system
@@ -41,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz-plots";
-  version = "1.2.0";
+  inherit (arviz) version;
   pyproject = true;
   __structuredAttrs = true;
 
@@ -49,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz-plots";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C08HLWnCixreeMj5imN7iOnYgYUZZ3+XG0lPExL4O1c=";
+    hash = "sha256-FHhF/spTt1KPVG45Dtdkf/C41VbOU+CXUSoeCfOWR50=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/arviz-stats/default.nix b/pkgs/development/python-modules/arviz-stats/default.nix
index 222c202bb5dd..cb8c29bf0f7f 100644
--- a/pkgs/development/python-modules/arviz-stats/default.nix
+++ b/pkgs/development/python-modules/arviz-stats/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  arviz,
   fetchFromGitHub,
 
   # build-system
@@ -38,7 +39,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz-stats";
-  version = "1.2.0";
+  inherit (arviz) version;
   pyproject = true;
   __structuredAttrs = true;
 
@@ -46,7 +47,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz-stats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KA36JGqgsYs5fF1AndsTBkXQ6U/duoebDQ1TOEmaCSc=";
+    hash = "sha256-Kg112pr5Jx3SDYOsrPL6AhRuzSPiUnRw4xpuANfF02Y=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 84f681b56191..db1e5b500e39 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pbYc9ofBTAZ9e7IqAgHXT0EXhbQzovSdc6X3SysAKhw=";
+    hash = "sha256-YQ+0dUXl432cTtBJCNzekHtTiA+c25Q/1P2iqHj+TXk=";
   };
 
   build-system = [
