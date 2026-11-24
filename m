From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-documents: 0.8.5 -> 0.8.7
Date: Tue, 24 Nov 2026 03:25:45 +0000
Message-ID: <592406.patch.cfc0fa5daea2@nixpkgs.nixlore.dev>
In-Reply-To: <592406@nixpkgs.nixlore.dev>
References: <592406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592406/commits/cfc0fa5daea26dd89c40c1478a58f6d7ab100a4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
index f78eaa71fe1f..e78793f0d7ce 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-documents";
-  version = "0.8.5";
+  version = "0.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jasonyates";
     repo = "netbox-documents";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hupJ5gbRj/70oslEosob4gT2y2le5vOrq30t3NWl0nQ=";
+    hash = "sha256-u04BQOhzKuuq82xv9x07hoCCaqzPH/gcHiHXLInp0Xs=";
   };
 
   build-system = [ setuptools ];
