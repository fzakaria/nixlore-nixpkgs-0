From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jarl: 0.5.0 -> 0.7.1
Date: Wed, 21 Oct 2026 16:05:13 +0000
Message-ID: <576901.patch.709b7142119a@nixpkgs.nixlore.dev>
In-Reply-To: <576901@nixpkgs.nixlore.dev>
References: <576901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576901/commits/709b7142119a49d7089d01da9953dbb6c256d02f
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jarl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
index 1b70e8ff0af3..cd44faee49ef 100644
--- a/pkgs/by-name/ja/jarl/package.nix
+++ b/pkgs/by-name/ja/jarl/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jarl";
-  version = "0.5.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "etiennebacher";
     repo = "jarl";
     tag = finalAttrs.version;
-    hash = "sha256-MFP1xMNnJ9mfHuUu6hqE9B7nRgI2HfXBpblo3sFnAwo=";
+    hash = "sha256-BAhfhoDMDgcRa/ylmsyAnJmDBD0CVOkSzkb6mCUDADY=";
   };
 
   postPatch = ''
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                    '(?:/nix)?/(?:build)/(?:nix[\-0-9]+/)?'
   '';
 
-  cargoHash = "sha256-Rhv9Wku/bRl28nrXYof+6VAgl2K4ysILRQa1v19r0pU=";
+  cargoHash = "sha256-qhwiwawHaPJCsKMfoJBlKlZ/cunUyymTvFDKwdlv3aM=";
 
   # integrations test require git at build time (jarl >= 0.5.0)
   nativeBuildInputs = [
