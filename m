From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome-device-builder: 1.26.0 -> 1.28.0
Date: Sun, 08 Nov 2026 17:05:11 +0000
Message-ID: <585006.patch.c52e8aea4e34@nixpkgs.nixlore.dev>
In-Reply-To: <585006@nixpkgs.nixlore.dev>
References: <585006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585006/commits/c52e8aea4e345c016c27995f39c085228930be1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome-device-builder/frontend.nix | 6 +++---
 pkgs/by-name/es/esphome-device-builder/package.nix  | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
index 24a6fc1502d4..1b4d58ea860a 100644
--- a/pkgs/by-name/es/esphome-device-builder/frontend.nix
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -14,21 +14,21 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "esphome-device-builder-frontend";
-  version = "0.1.373";
+  version = "0.1.383";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder-frontend";
     tag = finalAttrs.version;
-    hash = "sha256-vroab1H3RsznC6CLf3DirOa6kufp3gBwNVW0FoR8vH4=";
+    hash = "sha256-f4g7f7Dk2GF90W/pGIO/HYxLyUCVLkTCICYoh6F+e0M=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-3hLkPDFCxG55AuixG5AQhDJyyBEWPhBmNF1HdNo8Lfk=";
+    hash = "sha256-L1cPOKkucTILtRseBemQ23VlUu4L+IKbgmgUKJDphF0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 50d9248bf1be..2b7ee7a5dbac 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -34,14 +34,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "esphome-device-builder";
-  version = "1.26.0";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder";
     tag = finalAttrs.version;
-    hash = "sha256-S1y0IXrCQV/EK9gQ7UdSKfdKJZK6UY6q7NdFEcy7yao=";
+    hash = "sha256-ff5jzHYOnWgwSeBOLIL9LNvuef2Tib+Mp0dOtHiF9qo=";
   };
 
   nativeBuildInputs = with pythonPackages; [
