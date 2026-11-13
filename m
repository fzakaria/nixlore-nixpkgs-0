From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hurl: 8.0.1 -> 8.1.0
Date: Fri, 13 Nov 2026 13:48:37 +0000
Message-ID: <587687.patch.4cda6ed82e67@nixpkgs.nixlore.dev>
In-Reply-To: <587687@nixpkgs.nixlore.dev>
References: <587687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587687/commits/4cda6ed82e679b1418cc667a543966b0910f523d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hurl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
index 9d1b35ac427c..01127802bda5 100644
--- a/pkgs/by-name/hu/hurl/package.nix
+++ b/pkgs/by-name/hu/hurl/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hurl";
-  version = "8.0.1";
+  version = "8.1.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Orange-OpenSource";
     repo = "hurl";
     tag = finalAttrs.version;
-    hash = "sha256-DVxY7vjZpcqptq/4CUxo5WX7+Bf9o/sxGobZ7+BMXHM=";
+    hash = "sha256-bCe1PIgJTFiPz6NJ2uNpKfUBQ4KI9ejKbd6j7M6i1eY=";
   };
 
-  cargoHash = "sha256-rBn14XK1DrwRfe4Mo0aezF4lLhQf4PtsRYkuM1wcZXU=";
+  cargoHash = "sha256-LVqvOjeTyY2xredPkJ0pihaqAqcWGCMatoOev+aN0xc=";
 
   nativeBuildInputs = [
     pkg-config
