From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roomarranger: 11.1.0 -> 11.3.0, fix build
Date: Sat, 21 Nov 2026 21:06:53 +0000
Message-ID: <591475.patch.8db74e21f5ce@nixpkgs.nixlore.dev>
In-Reply-To: <591475@nixpkgs.nixlore.dev>
References: <591475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591475/commits/8db74e21f5ce14d63c30c32264d21d55d8d4c942
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of ZHF 26.11
---
 pkgs/by-name/ro/roomarranger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
index 7dcccaa1228c..453da4860987 100644
--- a/pkgs/by-name/ro/roomarranger/package.nix
+++ b/pkgs/by-name/ro/roomarranger/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "11.1.0";
+  version = "11.3.0";
 
   desktopItem = makeDesktopItem {
     type = "Application";
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://f000.backblazeb2.com/file/rooarr/rooarr${lib.versions.major version}${lib.versions.minor version}${lib.versions.patch version}-linux64.tar.gz";
-    hash = "sha256-ddNv4Tm5rHm+atwg7zPnqdyTN2ssBf+2tpzzUTbopws=";
+    hash = "sha256-LfBGMXzpubG7/RlvrwqKtwSEJ9ZpklptXQ0ic3A0JyY=";
   };
 
   nativeBuildInputs = [
