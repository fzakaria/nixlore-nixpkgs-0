From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-dns: 1.7.3 -> 1.7.4
Date: Thu, 03 Dec 2026 22:40:45 +0000
Message-ID: <597238.patch.16449306b016@nixpkgs.nixlore.dev>
In-Reply-To: <597238@nixpkgs.nixlore.dev>
References: <597238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597238/commits/16449306b0168223a9d3c1502bf7b2ce722a6d5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
index f85a5a169ce4..d44e70e65e1f 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
@@ -7,14 +7,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-plugin-dns";
-  version = "1.7.3";
+  version = "1.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peteeckel";
     repo = "netbox-plugin-dns";
     tag = finalAttrs.version;
-    hash = "sha256-SfBV76A7v2mF16Xmkjojy7BrqAcPKczstXb6tyuZBPs=";
+    hash = "sha256-HaBJlf11VqvEIPRyhzqyRdMOA98zq1MtKIx1nl1cap0=";
   };
 
   build-system = [ setuptools ];
