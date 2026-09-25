From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-fms: 0.3.0 -> 0.4.1
Date: Fri, 25 Sep 2026 19:46:25 +0000
Message-ID: <566937.patch.98d9100811cb@nixpkgs.nixlore.dev>
In-Reply-To: <566937@nixpkgs.nixlore.dev>
References: <566937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566937/commits/98d9100811cbd85d719bcf2a5a43e692887bdd73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
index a8c59234ad30..8908fcf6fed4 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
@@ -8,7 +8,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-fms";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jsenecal";
     repo = "netbox-fms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5RPcJFxwQYJWUipHU05gp7zovWPnviWHlkqCHEs16tw=";
+    hash = "sha256-GA3Hoq+0a/pWTp0Zwa1aMXBdfOW5P9knDNkK6UMeRJs=";
   };
 
   build-system = [ setuptools ];
