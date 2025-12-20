From: "Michael Wright" <33989104+mik-wright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Synology Drive Client to version 4.0.1-17885
Date: Sat, 20 Dec 2025 19:59:27 +0000
Message-ID: <472798.patch.7b98714dc9fa@nixpkgs.nixlore.dev>
In-Reply-To: <472798@nixpkgs.nixlore.dev>
References: <472798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472798/commits/7b98714dc9fa618885fdcd1607bad39def080aa4
X-GitHub-Login: mik-wright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synology-drive-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/synology-drive-client/package.nix b/pkgs/by-name/sy/synology-drive-client/package.nix
index 6e0d223348db..069bbf99e0eb 100644
--- a/pkgs/by-name/sy/synology-drive-client/package.nix
+++ b/pkgs/by-name/sy/synology-drive-client/package.nix
@@ -17,7 +17,7 @@
 let
   pname = "synology-drive-client";
   baseUrl = "https://global.synologydownload.com/download/Utility/SynologyDriveClient";
-  version = "3.5.1-16101";
+  version = "4.0.1-17885";
   buildNumber = lib.last (lib.splitString "-" version);
   meta = {
     description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server";
@@ -57,7 +57,7 @@ let
 
     src = fetchurl {
       url = "${baseUrl}/${version}/Ubuntu/Installer/synology-drive-client-${buildNumber}.x86_64.deb";
-      sha256 = "sha256-VeS5bPcMM4JDCSH5GXkl4OgQjrPKaNDh5PfX28/zqaU=";
+      sha256 = "0cc1ea87ca344649d64f27003526cca498f5df7fcc67cb99d7ccad0d955a28c8";
     };
 
     nativeBuildInputs = [
@@ -101,7 +101,7 @@ let
 
     src = fetchurl {
       url = "${baseUrl}/${version}/Mac/Installer/synology-drive-client-${buildNumber}.dmg";
-      sha256 = "sha256-VyhROpQCeVHNxxYgPUZdAlng15aJ1/IYadz30FThlsw=";
+      sha256 = "0cc1ea87ca344649d64f27003526cca498f5df7fcc67cb99d7ccad0d955a28c8";
     };
 
     nativeBuildInputs = [
