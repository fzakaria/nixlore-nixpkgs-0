From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-secrets: 3.1.1 -> 3.1.2
Date: Wed, 28 Oct 2026 05:37:05 +0000
Message-ID: <579934.patch.2bbdab9a3572@nixpkgs.nixlore.dev>
In-Reply-To: <579934@nixpkgs.nixlore.dev>
References: <579934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579934/commits/2bbdab9a35723f8d94b99b9cc57ffa266b60a72d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
index afcc328a0efe..fbcb930136e7 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
@@ -12,14 +12,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-secrets";
-  version = "3.1.1";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Onemind-Services-LLC";
     repo = "netbox-secrets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XB4upeu2C2ok0jmLX47tOjrjV4b/WXCpgtlRz9+MgAs=";
+    hash = "sha256-fCeghFaCPhP2aG8A8WIQDkkEk5ueIZ797hq1c6xhZnY=";
   };
 
   build-system = [ setuptools ];
