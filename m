From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netbox-contract: 2.4.6 -> 2.4.7
Date: Mon, 17 Aug 2026 00:38:32 +0000
Message-ID: <553482.patch.a29e64b6eef0@nixpkgs.nixlore.dev>
In-Reply-To: <553482@nixpkgs.nixlore.dev>
References: <553482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553482/commits/a29e64b6eef08c742a810e3c4e91d812e2368c9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
index 4e8111659dda..0031f5f27c9d 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix
@@ -11,7 +11,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-contract";
-  version = "2.4.6";
+  version = "2.4.7";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlebreuil";
     repo = "netbox-contract";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e8DYjU2UtlWu044e4b5eJWOA/fXDRKLl5AVtaepG0sg=";
+    hash = "sha256-kCb2wOu3bf1y/p5kdjpPivxZmwdmLAUV3nIb1Y/Viiw=";
   };
 
   build-system = [ setuptools ];
