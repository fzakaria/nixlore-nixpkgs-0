From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-reorder-rack: 1.1.4 -> 1.1.5
Date: Sun, 27 Sep 2026 10:23:46 +0000
Message-ID: <567424.patch.9a3344959db3@nixpkgs.nixlore.dev>
In-Reply-To: <567424@nixpkgs.nixlore.dev>
References: <567424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567424/commits/9a3344959db3d7e826fafc2654c4b0bf3e2cbc58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
index a4d25dfc1fc4..a295074a8c30 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-reorder-rack";
-  version = "1.1.4";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-reorder-rack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lWC+Br66POJe3M8L+Pt5D1pWBr9qSpRLn2TcVMXKje4=";
+    hash = "sha256-DRbWLXQU3W4t0kiUUt0qHLHvuz2sLiH4astl8N8zO38=";
   };
 
   build-system = [
