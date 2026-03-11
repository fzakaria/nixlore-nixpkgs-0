From: "Naitrate" <git@naitrate.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xencelabs: 1.3.4-26 -> 1.3.5-33
Date: Wed, 11 Mar 2026 04:27:29 +0000
Message-ID: <498720.patch.9173e20afc0f@nixpkgs.nixlore.dev>
In-Reply-To: <498720@nixpkgs.nixlore.dev>
References: <498720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498720/commits/9173e20afc0f6b5e68fa064637a28e1050e05958
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix         | 1 +
 pkgs/by-name/xe/xencelabs/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f79839fbbb8c..d0d4ad7b60d9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -129,6 +129,7 @@
   ./hardware/video/webcam/facetimehd.nix
   ./hardware/video/webcam/ipu6.nix
   ./hardware/wooting.nix
+  ./hardware/xencelabs.nix
   ./hardware/xone.nix
   ./hardware/xpad-noone.nix
   ./hardware/xpadneo.nix
diff --git a/pkgs/by-name/xe/xencelabs/package.nix b/pkgs/by-name/xe/xencelabs/package.nix
index c45d9e39f766..73389234cde4 100644
--- a/pkgs/by-name/xe/xencelabs/package.nix
+++ b/pkgs/by-name/xe/xencelabs/package.nix
@@ -14,11 +14,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "xencelabs";
-  version = "1.3.4-26";
+  version = "1.3.5-33";
 
   src = fetchzip {
-    url = "https://download01.xencelabs.com/file/20241225/Xencelabslinux_${version}.zip";
-    sha256 = "sha256-FSxR7SekHqvvRXkNMcSpGumw8TTnRWGPP/N/rya1VOk=";
+    url = "https://download01.xencelabs.com/file/20250804/Linux${version}.zip";
+    sha256 = "sha256-VruYul1HTwg3rSmRwDbPi8PVBUjaGHXTzKEGhGk0nPw=";
   };
 
   nativeBuildInputs = [
