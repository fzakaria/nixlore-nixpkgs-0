From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-contract: 2.4.6 -> 2.4.7
Date: Thu, 27 Aug 2026 05:27:06 +0000
Message-ID: <556920.patch.873b5ffab244@nixpkgs.nixlore.dev>
In-Reply-To: <556920@nixpkgs.nixlore.dev>
References: <556920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556920/commits/873b5ffab2441f8be60615261d36ea136b501a5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix
index 62ab7b4be746..a0a16b52e530 100644
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-contract";
-  version = "2.4.6";
+  version = "2.4.7";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlebreuil";
     repo = "netbox-contract";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e8DYjU2UtlWu044e4b5eJWOA/fXDRKLl5AVtaepG0sg=";
+    hash = "sha256-kCb2wOu3bf1y/p5kdjpPivxZmwdmLAUV3nIb1Y/Viiw=";
   };
 
   build-system = [ setuptools ];
