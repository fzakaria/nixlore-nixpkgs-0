From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso: 0.7.0 -> 0.7.1
Date: Mon, 27 Jul 2026 03:31:22 +0000
Message-ID: <546156.patch.487f0722fc96@nixpkgs.nixlore.dev>
In-Reply-To: <546156@nixpkgs.nixlore.dev>
References: <546156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546156/commits/487f0722fc969544fb404b244fab8792ce5db6f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
index 18e1525d5f28..1ddb89465f33 100644
--- a/pkgs/by-name/tu/turso/package.nix
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -7,7 +7,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turso";
-  version = "0.7.0";
+  version = "0.7.1";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tursodatabase";
     repo = "turso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eRB8IM7cda7UaYfX5dIubIK4K0M6ydrTxyLAUPB9/WM=";
+    hash = "sha256-4a52wp6yz8mGqOmchnM96ge5AtTvACT9Va8wlakp57g=";
   };
 
-  cargoHash = "sha256-94lXY24XnURv6ebr4I/O8Rzk/iqflo7fib18S7XPhdU=";
+  cargoHash = "sha256-Bf326ohuynvktW7NiMvBX0dXEnNf6BdIB54Cxib1ey8=";
 
   cargoBuildFlags = [
     "--bin"
