From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-contract: 2.4.7 -> 2.5.0
Date: Wed, 07 Oct 2026 15:52:53 +0000
Message-ID: <571377.patch.7819f5c6834b@nixpkgs.nixlore.dev>
In-Reply-To: <571377@nixpkgs.nixlore.dev>
References: <571377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571377/commits/7819f5c6834b1b3f37a5bf2fda9745867c1810f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
index a0a16b52e530..0bdb29605ab3 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-contract";
-  version = "2.4.7";
+  version = "2.5.0";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlebreuil";
     repo = "netbox-contract";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kCb2wOu3bf1y/p5kdjpPivxZmwdmLAUV3nIb1Y/Viiw=";
+    hash = "sha256-0k47bxj58kNEIG/wGq1UtpUImV1ZKcqreCBlIvVUnCA=";
   };
 
   build-system = [ setuptools ];
