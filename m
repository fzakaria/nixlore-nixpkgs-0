From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 1.22.1 -> 1.26.0
Date: Mon, 16 Nov 2026 00:22:25 +0000
Message-ID: <588815.patch.365a83f31b4e@nixpkgs.nixlore.dev>
In-Reply-To: <588815@nixpkgs.nixlore.dev>
References: <588815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588815/commits/365a83f31b4e8f3f866023b537a51b431381f1be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 3916770e9a63..6364d1ddc262 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoLatestModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "1.22.1";
+  version = "1.26.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoLatestModule (finalAttrs: {
     owner = "databricks";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HtFTeQqCgrKYX7sdh+pGJJw3PD4Q3PGWTDXjdMwPr94=";
+    hash = "sha256-i/AkLWjYCJ30MwBhzEU93j1+s3grMpJVLwpZfkO/BXI=";
   };
 
-  vendorHash = "sha256-DIWYP72gchuhwCfP6kOW6WcIcjhAPumZLIVJ5+bcVuE=";
+  vendorHash = "sha256-i6cL1bsU1a3xnog108fx9FhrU8SiwFJB3CuFyRitm/g=";
 
   subPackages = [ "." ];
 
