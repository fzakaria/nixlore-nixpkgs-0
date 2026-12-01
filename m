From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-security: 1.6.9 -> 1.6.10
Date: Tue, 01 Dec 2026 21:56:19 +0000
Message-ID: <596301.patch.323f7b247474@nixpkgs.nixlore.dev>
In-Reply-To: <596301@nixpkgs.nixlore.dev>
References: <596301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596301/commits/323f7b24747450b32701ed54e2cdcd013ac17559
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
index 25fe36ab1fab..07180d3c56d9 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-security";
-  version = "1.6.9";
+  version = "1.6.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andy-shady-org";
     repo = "netbox-security";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g98duP/oxEHibIHvV0Fjib2n8+5+ScV2gadwKg0UUcU=";
+    hash = "sha256-RbiY9fpnfXqwssN46J2ZvbPPSGFZuvgpFHN/4P6a5/8=";
   };
 
   build-system = [ setuptools ];
