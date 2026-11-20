From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome-device-builder: 1.28.0 -> 1.28.1
Date: Fri, 20 Nov 2026 22:17:59 +0000
Message-ID: <591036.patch.c8a2138f618f@nixpkgs.nixlore.dev>
In-Reply-To: <591036@nixpkgs.nixlore.dev>
References: <591036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591036/commits/c8a2138f618f0a59bf31305b03653158023957af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome-device-builder/frontend.nix | 2 +-
 pkgs/by-name/es/esphome-device-builder/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
index 1b4d58ea860a..cd9809e63628 100644
--- a/pkgs/by-name/es/esphome-device-builder/frontend.nix
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -14,7 +14,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "esphome-device-builder-frontend";
-  version = "0.1.383";
+  version = "0.1.387";
   pyproject = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 40c3029c1540..8ba83ffcda64 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -34,14 +34,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "esphome-device-builder";
-  version = "1.28.0";
+  version = "1.28.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder";
     tag = finalAttrs.version;
-    hash = "sha256-ff5jzHYOnWgwSeBOLIL9LNvuef2Tib+Mp0dOtHiF9qo=";
+    hash = "sha256-CSRklaJAnV9++fzsz1pI9LpgyyfGMHdmQbwOh7Lgbzs=";
   };
 
   nativeBuildInputs = with pythonPackages; [
