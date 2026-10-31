From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-notices: 1.3.0 -> 1.4.0
Date: Sat, 31 Oct 2026 06:04:18 +0000
Message-ID: <581278.patch.36ee21c0395d@nixpkgs.nixlore.dev>
In-Reply-To: <581278@nixpkgs.nixlore.dev>
References: <581278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581278/commits/36ee21c0395d86d927f29b7fbb203b738102aa23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
index 076d06c227cb..b8b5ab7d6c3e 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-notices/package.nix
@@ -9,7 +9,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-notices";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jsenecal";
     repo = "netbox-notices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-He7F4DAkrrhjNorhJ8Aok8out0txvmtSbiZ4BzRVPWg=";
+    hash = "sha256-o7qVBtqrYXm6PsgO2evYjHgjrMMBDd+DCyzXT8pTXNU=";
   };
 
   build-system = [ setuptools ];
