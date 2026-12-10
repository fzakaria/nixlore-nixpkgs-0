From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] erigon: 3.8.2 -> 3.8.3
Date: Thu, 10 Dec 2026 17:37:00 +0000
Message-ID: <600436.patch.a0f325731ead@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/a0f325731ead65ad67dabfff3201b8898d22a05b
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/erigon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index 874f376872ac..31848847f4a4 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "erigon";
-  version = "3.8.2";
+  version = "3.8.3";
 
   src = fetchFromGitHub {
     owner = "erigontech";
     repo = "erigon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qds2aWJFucvrwNJeUXa15WUN9GM9geNMNFHbyYXpPHk=";
+    hash = "sha256-HL0fciBC6vBoSTA63Ej9iJsSwCLwuq8LWMyxdawzb6U=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-JbltIwRC0/Yjp08qW2JylFYN3jdvDlIS3d6ET4i3Bnw=";
+  vendorHash = "sha256-FH35bE5qFeSHj+xsqKVXWSDsheMROwuTsVZFWiqiJA0=";
   proxyVendor = true;
 
   subPackages = [
