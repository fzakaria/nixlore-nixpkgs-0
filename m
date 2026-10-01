From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmer: 7.4.2 -> 7.5.0
Date: Thu, 01 Oct 2026 11:32:31 +0000
Message-ID: <568992.patch.23fbc32b0ca8@nixpkgs.nixlore.dev>
In-Reply-To: <568992@nixpkgs.nixlore.dev>
References: <568992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568992/commits/23fbc32b0ca88f7f13da1e141ea75d895c97ed43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index 5ea714add596..9f1b9afa5ad1 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -61,7 +61,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wasmer";
-  version = "7.4.2";
+  version = "7.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -70,13 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "wasmerio";
     repo = "wasmer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mmp8icAz/tDjR4Hv4WdAmSWeYs6Mis3UTemhU8vxJzE=";
+    hash = "sha256-zqaLkGzC996/B2PSYwsM1XKtohpehYeG9bZ32WOKNvM=";
     fetchSubmodules = true;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-UnHK5gmlzUeuYOS4WpQ4m6DoTGranz8MW/j7G+rytVA=";
+    hash = "sha256-7Hre4zes2iBuCGNQDg3ofBbH/lvN4pVuz8D0sYLPnaA=";
   };
 
   nativeBuildInputs = [
