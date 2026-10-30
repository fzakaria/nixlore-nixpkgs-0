From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synology-drive-client: 4.2.0-20058 -> 4.0.4-17894
Date: Fri, 30 Oct 2026 22:55:05 +0000
Message-ID: <581172.patch.9ffdb9ec47aa@nixpkgs.nixlore.dev>
In-Reply-To: <581172@nixpkgs.nixlore.dev>
References: <581172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581172/commits/9ffdb9ec47aa4da371c27bccbae5ac15a241bc53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synology-drive-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/synology-drive-client/package.nix b/pkgs/by-name/sy/synology-drive-client/package.nix
index e438ba307530..0efcca3acae0 100644
--- a/pkgs/by-name/sy/synology-drive-client/package.nix
+++ b/pkgs/by-name/sy/synology-drive-client/package.nix
@@ -20,7 +20,7 @@
 let
   pname = "synology-drive-client";
   baseUrl = "https://global.synologydownload.com/download/Utility/SynologyDriveClient";
-  version = "4.2.0-20058";
+  version = "4.0.4-17894";
   buildNumberFn = ver: lib.last (lib.splitString "-" ver);
   meta = {
     description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server";
@@ -49,7 +49,7 @@ let
 
     src = fetchurl {
       url = "${baseUrl}/${finalAttrs.version}/Ubuntu/Installer/synology-drive-client-${buildNumberFn finalAttrs.version}.x86_64.deb";
-      sha256 = "sha256-QwAx/fWhLmVc5c/GuWTZtcvd3rzNvz+mtWYFRsuR+Z0=";
+      sha256 = "sha256-y0f59Q3AOvXGbgSy3Qex1EPaNz1tQBsEwBaqhwn3EbE=";
     };
 
     nativeBuildInputs = [
@@ -137,7 +137,7 @@ let
 
     src = fetchurl {
       url = "${baseUrl}/${finalAttrs.version}/Mac/Installer/synology-drive-client-${buildNumberFn finalAttrs.version}.dmg";
-      sha256 = "sha256-oFkyG1ip3+ff9hhRapD4a/Hj+ZrKcEWudIKr4OMtYJQ=";
+      sha256 = "sha256-+Olg97o9WSLggH/jaW7y28w4u39Hu5nfmHOKMnDUgEA=";
     };
 
     nativeBuildInputs = [
