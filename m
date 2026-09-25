From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-lifecycle: 1.1.9 -> 1.1.10
Date: Fri, 25 Sep 2026 21:32:03 +0000
Message-ID: <566967.patch.19e15c8eaeec@nixpkgs.nixlore.dev>
In-Reply-To: <566967@nixpkgs.nixlore.dev>
References: <566967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566967/commits/19e15c8eaeec3dae9d5b7b4bdaf3dfbe27c33173
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
index bbfc4c2702c3..a2b9e442e78f 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
@@ -11,14 +11,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-lifecycle";
-  version = "1.1.9";
+  version = "1.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DanSheps";
     repo = "netbox-lifecycle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iCBlwhaf6IFdni7FQyRPtRJVwt04w0Jc4R0CeQlIWCY=";
+    hash = "sha256-XJRToa07iMVMg6AmA0v9OHsF75ZtS74OByKIKLzErBM=";
   };
 
   build-system = [ setuptools ];
