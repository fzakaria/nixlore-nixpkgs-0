From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-peering-manager: 0.3.1 -> 0.4.0
Date: Sun, 18 Oct 2026 14:13:03 +0000
Message-ID: <575622.patch.6aa31dfcc02f@nixpkgs.nixlore.dev>
In-Reply-To: <575622@nixpkgs.nixlore.dev>
References: <575622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575622/commits/6aa31dfcc02f57c27dabab6060041e8f6951fa56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-peering-manager/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
index 8248fa92c48b..869939c04ab3 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-peering-manager/package.nix
@@ -13,7 +13,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "netbox-peering-manager";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jsenecal";
     repo = "netbox-peering-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+sgQo2ahFHNNfSK8MTT75BbFTgf4GqFRxF9DZtBu2yI=";
+    hash = "sha256-9ApKrlPCM6yzgd0HKJjyzcKIPGk8FT+EIH8ocI5zebw=";
   };
 
   build-system = [ setuptools ];
