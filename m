From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-sqids: 0.2.0 -> 0.3.0
Date: Wed, 07 Oct 2026 18:37:32 +0000
Message-ID: <571459.patch.f302a75d9fe6@nixpkgs.nixlore.dev>
In-Reply-To: <571459@nixpkgs.nixlore.dev>
References: <571459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571459/commits/f302a75d9fe640118d0049260703b3f9c36624f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
index 55c43c9fdd7f..983d7d126ba9 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-sqids/package.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-sqids";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jsenecal";
     repo = "netbox-sqids";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B9BUjaKUqORlITbjiDYFetCaSx8lL0ECRU9yuPkoA0k=";
+    hash = "sha256-c25xnN6aC1GUtVGOdE0uXMM79L/MMO2Cd3avr6eWwXA=";
   };
 
   build-system = [ setuptools ];
