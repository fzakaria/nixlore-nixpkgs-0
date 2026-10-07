From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-dns: 1.7.2 -> 1.7.3
Date: Wed, 07 Oct 2026 15:56:30 +0000
Message-ID: <571378.patch.00e1e748f8ca@nixpkgs.nixlore.dev>
In-Reply-To: <571378@nixpkgs.nixlore.dev>
References: <571378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571378/commits/00e1e748f8cab29b4cffa885852bc1f64ebf7fd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
index 762e3da0c2a7..cfc49a794839 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
@@ -9,14 +9,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-plugin-dns";
-  version = "1.7.2";
+  version = "1.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peteeckel";
     repo = "netbox-plugin-dns";
     tag = finalAttrs.version;
-    hash = "sha256-oHR5bZG3ycFm6dWqStJTq9Dzl8I1/rKRCG+GYmTy+i0=";
+    hash = "sha256-SfBV76A7v2mF16Xmkjojy7BrqAcPKczstXb6tyuZBPs=";
   };
 
   build-system = [ setuptools ];
