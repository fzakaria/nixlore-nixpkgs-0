From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.patch: 2.0.0 -> 3.0.0
Date: Mon, 04 Aug 2025 05:32:23 +0000
Message-ID: <430828.patch.9084fd4bbe81@nixpkgs.nixlore.dev>
In-Reply-To: <430828@nixpkgs.nixlore.dev>
References: <430828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430828/commits/9084fd4bbe81be397fc67d5d4f27c0367f1a1d1e
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hannesm/patch/releases/tag/v3.0.0-beta1
https://github.com/hannesm/patch/releases/tag/v3.0.0
---
 pkgs/development/ocaml-modules/patch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/patch/default.nix b/pkgs/development/ocaml-modules/patch/default.nix
index 2615b3d3e4ac..2041373dd3af 100644
--- a/pkgs/development/ocaml-modules/patch/default.nix
+++ b/pkgs/development/ocaml-modules/patch/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage rec {
   pname = "patch";
-  version = "2.0.0";
+  version = "3.0.0";
 
   minimalOCamlVersion = "4.03";
 
@@ -17,7 +17,7 @@ buildDunePackage rec {
     owner = "hannesm";
     repo = "patch";
     tag = "v${version}";
-    hash = "sha256-xqcUZaKlbyXF2//MbCom7/pGA2ej6KHYI3rizXwoqTY=";
+    hash = "sha256-WIleUxfGp8cvQHYAyRRI6S/MSP4u0BbEyAqlRxCb/To=";
   };
 
   checkInputs = [
