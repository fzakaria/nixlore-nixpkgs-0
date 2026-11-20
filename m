From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashgbx: 5.1 -> 5.2.1
Date: Fri, 20 Nov 2026 13:22:12 +0000
Message-ID: <590859.patch.9870f8c9d353@nixpkgs.nixlore.dev>
In-Reply-To: <590859@nixpkgs.nixlore.dev>
References: <590859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590859/commits/9870f8c9d3533b3a178b644253f4b893880497cc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fl/flashgbx/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
index cb5a97de33e0..a46a9d95f656 100644
--- a/pkgs/by-name/fl/flashgbx/package.nix
+++ b/pkgs/by-name/fl/flashgbx/package.nix
@@ -9,13 +9,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flashgbx";
-  version = "5.1";
+  version = "5.2.1";
 
   src = fetchFromGitHub {
     repo = "FlashGBX";
     owner = "lesserkuma";
     tag = finalAttrs.version;
-    hash = "sha256-34oMTYHVTdDdJ+Bt4XlO2PIjDQa5/rkDpA/N1RQDuaI=";
+    hash = "sha256-ludpgyRje7hrMurYM8Yvm3VFnncFU/IR5nNyhWCLRwo=";
   };
 
   desktopItems = [
@@ -49,6 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pyserial
       pyside6
       python-dateutil
+      reedsolo
       requests
       setuptools
       qt6.qtbase
