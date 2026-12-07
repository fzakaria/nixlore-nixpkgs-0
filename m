From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 1.28.0 -> 1.30.0
Date: Mon, 07 Dec 2026 13:24:52 +0000
Message-ID: <598766.patch.d578b90d6234@nixpkgs.nixlore.dev>
In-Reply-To: <598766@nixpkgs.nixlore.dev>
References: <598766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598766/commits/d578b90d6234a18058798107c9ce025e8a8a6c3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 0a2775c94739..be3a857111fb 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoLatestModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "1.28.0";
+  version = "1.30.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoLatestModule (finalAttrs: {
     owner = "databricks";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RUSSl99qHtiUyOwHo3QjLz7O6cYvB0qv2PuhuJFycYQ=";
+    hash = "sha256-RrAAaBkqj0eh6rqKl0ZpDtYzvKPDPrYllAF6DbGbAJg=";
   };
 
-  vendorHash = "sha256-LfBXpwXloyIYaWlw4J+ydlcSy5o584k8UZKVTBKbqrQ=";
+  vendorHash = "sha256-lefjXwC63yKiVOkJ2vuIjo4s5694FRvKHZ6/NlT2Ics=";
 
   subPackages = [ "." ];
 
