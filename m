From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-wdm: 0.2.2 -> 0.3.0
Date: Thu, 29 Oct 2026 10:52:51 +0000
Message-ID: <580460.patch.d1200cfe8d81@nixpkgs.nixlore.dev>
In-Reply-To: <580460@nixpkgs.nixlore.dev>
References: <580460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580460/commits/d1200cfe8d8179a05581f51a64732d52c3220cd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix
index 640e2672a5bb..8e9ce0c44cb8 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-wdm/package.nix
@@ -8,7 +8,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-wdm";
-  version = "0.2.2";
+  version = "0.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jsenecal";
     repo = "netbox-wdm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wSW9nLqUIt+L4f8wlqX+Ox7rLnlqzRfQKpf44k+PhKE=";
+    hash = "sha256-3R0+cSL56W8tSC0w9pcVYwd1ODPlx4fFxxmCvi04o8A=";
   };
 
   build-system = [ setuptools ];
