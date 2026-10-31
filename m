From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-contract: 2.5.0 -> 2.6.0
Date: Sat, 31 Oct 2026 03:00:58 +0000
Message-ID: <581246.patch.d4f576adcce6@nixpkgs.nixlore.dev>
In-Reply-To: <581246@nixpkgs.nixlore.dev>
References: <581246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581246/commits/d4f576adcce6c9467ef2c798a4b7768dc1402217
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
index 0bdb29605ab3..d174c8857fd6 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-contract";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlebreuil";
     repo = "netbox-contract";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0k47bxj58kNEIG/wGq1UtpUImV1ZKcqreCBlIvVUnCA=";
+    hash = "sha256-bsRCZ/BFvysmdZmO+OChBYIOKFQFokVZw+xJivIcETs=";
   };
 
   build-system = [ setuptools ];
