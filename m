From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuba: 0.10.3 -> 0.11.1
Date: Mon, 30 Nov 2026 09:48:22 +0000
Message-ID: <595485.patch.cdce33a60965@nixpkgs.nixlore.dev>
In-Reply-To: <595485@nixpkgs.nixlore.dev>
References: <595485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595485/commits/cdce33a609654a291c4d812ce595ece0e0afb844
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuba/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
index be19991b76b4..dcf5e230baea 100644
--- a/pkgs/by-name/tu/tuba/package.nix
+++ b/pkgs/by-name/tu/tuba/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   vala,
   meson,
   ninja,
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuba";
-  version = "0.10.3";
+  version = "0.11.1";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "GeopJr";
     repo = "Tuba";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uMfxHQOjL1bnKAz0MUUEv2IR4aRiR4UhIM5aHPspJDU=";
+    hash = "sha256-BZTsD/z8VfsSfkRpIRB0cop1Pk0uqZTLHFWJwYsFq2o=";
   };
 
   nativeBuildInputs = [
