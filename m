From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-contract: 2.6.0 -> 2.6.1
Date: Tue, 24 Nov 2026 03:29:24 +0000
Message-ID: <592408.patch.42a3fec12222@nixpkgs.nixlore.dev>
In-Reply-To: <592408@nixpkgs.nixlore.dev>
References: <592408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592408/commits/42a3fec122229881a17e13285a1613fadfa094ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
index fba462c133bb..67a6d05386d8 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
@@ -11,7 +11,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-contract";
-  version = "2.6.0";
+  version = "2.6.1";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlebreuil";
     repo = "netbox-contract";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bsRCZ/BFvysmdZmO+OChBYIOKFQFokVZw+xJivIcETs=";
+    hash = "sha256-+BV3eA+6hw+UsGXRplCqIBc1i4ibuZtDd0E+B0uqJL0=";
   };
 
   build-system = [ setuptools ];
