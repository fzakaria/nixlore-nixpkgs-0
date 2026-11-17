From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.2.0 -> 0.2.1
Date: Tue, 17 Nov 2026 14:43:15 +0000
Message-ID: <589542.patch.5bb06c05d5a5@nixpkgs.nixlore.dev>
In-Reply-To: <589542@nixpkgs.nixlore.dev>
References: <589542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589542/commits/5bb06c05d5a57fc321da6914054cd4368944f82b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index 493e17569ad8..042a80f6eb86 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -18,7 +18,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.2.0";
+  version = "0.2.1";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lQsKX0mj9MRW06kGTVRw4CsuY7+CNA/MfdmF88dJAlE=";
+    hash = "sha256-m1IAzPE9+lUFDUrcYEUjbpnswBhGm64G/8F7LmR9OnY=";
   };
 
-  cargoHash = "sha256-ZckDvQFoQ6JchmBcpfto/qQ2s1m4pXspal3OXY/uVAs=";
+  cargoHash = "sha256-o7t4PjYnMeSGNbwy/i8x7f2SpIB0eZ6Wq27uW+RBqCI=";
 
   nativeBuildInputs = [
     cmake
