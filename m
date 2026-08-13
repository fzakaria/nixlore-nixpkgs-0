From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai-{core,cli}: 1.15.14 -> 1.15.15
Date: Thu, 13 Aug 2026 12:53:37 +0000
Message-ID: <552286.patch.3d18519ef785@nixpkgs.nixlore.dev>
In-Reply-To: <552286@nixpkgs.nixlore.dev>
References: <552286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552286/commits/3d18519ef7850ee538a84f6f619f7ea4c94ae5e7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai-cli/default.nix  | 2 +-
 pkgs/development/python-modules/crewai-core/default.nix | 4 ++--
 pkgs/development/python-modules/crewai/default.nix      | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crewai-cli/default.nix b/pkgs/development/python-modules/crewai-cli/default.nix
index d1c19f09636e..2ef355496381 100644
--- a/pkgs/development/python-modules/crewai-cli/default.nix
+++ b/pkgs/development/python-modules/crewai-cli/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-cli";
-  version = "1.15.14";
+  version = "1.15.15";
   pyproject = true;
   __structuredAttrs = true;
 
diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix
index 6b9a2d4d717b..5e1196766d07 100644
--- a/pkgs/development/python-modules/crewai-core/default.nix
+++ b/pkgs/development/python-modules/crewai-core/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-core";
-  version = "1.15.14";
+  version = "1.15.15";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = finalAttrs.version;
-    hash = "sha256-xhNj6Flo9c/Bh/n/TwEJ2naS5SEf59RBCYZfcLxq8ds=";
+    hash = "sha256-5c1kRoBOSFDqN04TaWgrQu3d0krQRh7Jx37k7nSq+ck=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai-core";
diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index bc1f12e3d744..7dca7f23ab34 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.14";
+  version = "1.15.15";
   pyproject = true;
   __structuredAttrs = true;
 
