From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miasma: 0.4.3 -> 0.4.4
Date: Sat, 14 Nov 2026 08:44:46 +0000
Message-ID: <588024.patch.e16222740136@nixpkgs.nixlore.dev>
In-Reply-To: <588024@nixpkgs.nixlore.dev>
References: <588024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588024/commits/e16222740136939f9816851a7e447de08b8991a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miasma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miasma/package.nix b/pkgs/by-name/mi/miasma/package.nix
index e5fe0e7099c2..3cf7dfd208b0 100644
--- a/pkgs/by-name/mi/miasma/package.nix
+++ b/pkgs/by-name/mi/miasma/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "miasma";
-  version = "0.4.3";
+  version = "0.4.4";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "austin-weeks";
     repo = "miasma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jv0nKOdynhRiWcMX9uh1BZYmRJ1c9PXWxPr+yDq7XvQ=";
+    hash = "sha256-Hc38GpEtGjiSLlysmIXAYq3QLawxA9XPpWdPyt2Jb48=";
   };
 
-  cargoHash = "sha256-PddTPwQNrLn64CJkPxSsk8N/JVA2Kw7VFCzGt36Virk=";
+  cargoHash = "sha256-iYA6kdotlyquCorPX8E/A9Va0yHH2ahsJOWLzUY11zw=";
 
   nativeBuildInputs = [ pkg-config ];
 
