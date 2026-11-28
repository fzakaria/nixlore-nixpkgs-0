From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topgrade: 17.16.0 -> 17.17.0
Date: Sat, 28 Nov 2026 17:29:40 +0000
Message-ID: <594649.patch.9875bf844f10@nixpkgs.nixlore.dev>
In-Reply-To: <594649@nixpkgs.nixlore.dev>
References: <594649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594649/commits/9875bf844f10323a3b48904647a60f656cca8dce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topgrade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topgrade/package.nix b/pkgs/by-name/to/topgrade/package.nix
index 36cca3d4a467..769c9294d758 100644
--- a/pkgs/by-name/to/topgrade/package.nix
+++ b/pkgs/by-name/to/topgrade/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topgrade";
-  version = "17.16.0";
+  version = "17.17.0";
 
   src = fetchFromGitHub {
     owner = "topgrade-rs";
     repo = "topgrade";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a2eeivvrjvML8e8varZa3o1xndkpnyCNUDnPim+iV2A=";
+    hash = "sha256-0erAUiCOl2w6HUPmY1Hj9uwcXc7RAFN1dW+BPKBFnRA=";
   };
 
-  cargoHash = "sha256-ioSYCGt/hicvH4Z7EDXcRkrv84cWZBhblP8kBDi5qdA=";
+  cargoHash = "sha256-FSU/o+vRDUMMjywwoRBZBXTjYDwRv4qQIjvv0HXD3zs=";
 
   nativeBuildInputs = [
     installShellFiles
