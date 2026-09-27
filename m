From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashgbx: 4.4 -> 5.1
Date: Sun, 27 Sep 2026 23:24:45 +0000
Message-ID: <567694.patch.8a30a65aeff4@nixpkgs.nixlore.dev>
In-Reply-To: <567694@nixpkgs.nixlore.dev>
References: <567694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567694/commits/8a30a65aeff43f966befde4dac034685af96d4c3
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashgbx/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
index 6f9456da8212..cb5a97de33e0 100644
--- a/pkgs/by-name/fl/flashgbx/package.nix
+++ b/pkgs/by-name/fl/flashgbx/package.nix
@@ -9,13 +9,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flashgbx";
-  version = "4.4";
+  version = "5.1";
 
   src = fetchFromGitHub {
     repo = "FlashGBX";
     owner = "lesserkuma";
     tag = finalAttrs.version;
-    hash = "sha256-C5RljQB6km5yYvFRj/s5AZfMIuMmaqsHnn9BhYWAP4o=";
+    hash = "sha256-34oMTYHVTdDdJ+Bt4XlO2PIjDQa5/rkDpA/N1RQDuaI=";
   };
 
   desktopItems = [
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   propagatedBuildInputs =
     with python3Packages;
     [
+      packaging
       pillow
       pyserial
       pyside6
