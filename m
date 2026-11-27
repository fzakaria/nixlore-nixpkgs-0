From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 1.26.0 -> 1.28.0
Date: Fri, 27 Nov 2026 13:34:12 +0000
Message-ID: <594096.patch.e705f94398f2@nixpkgs.nixlore.dev>
In-Reply-To: <594096@nixpkgs.nixlore.dev>
References: <594096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594096/commits/e705f94398f2ee902dd89c93049e0ded1f8907c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 6364d1ddc262..0a2775c94739 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoLatestModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "1.26.0";
+  version = "1.28.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoLatestModule (finalAttrs: {
     owner = "databricks";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i/AkLWjYCJ30MwBhzEU93j1+s3grMpJVLwpZfkO/BXI=";
+    hash = "sha256-RUSSl99qHtiUyOwHo3QjLz7O6cYvB0qv2PuhuJFycYQ=";
   };
 
-  vendorHash = "sha256-i6cL1bsU1a3xnog108fx9FhrU8SiwFJB3CuFyRitm/g=";
+  vendorHash = "sha256-LfBXpwXloyIYaWlw4J+ydlcSy5o584k8UZKVTBKbqrQ=";
 
   subPackages = [ "." ];
 
