From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netbox-documents: 0.8.2 -> 0.8.4
Date: Thu, 02 Jul 2026 12:38:27 +0000
Message-ID: <537787.patch.0cf9e0b7308a@nixpkgs.nixlore.dev>
In-Reply-To: <537787@nixpkgs.nixlore.dev>
References: <537787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537787/commits/0cf9e0b7308ac23cfb63adbe4497644901d0d348
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-documents/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
index 393cf1ab3b6e..3ecc5ebc286e 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "netbox-documents";
-  version = "0.8.2";
+  version = "0.8.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jasonyates";
     repo = "netbox-documents";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XFVfNLU9a/0tQAVTrN2B1Oia/isOD8G5BdA3fVUn2sM=";
+    hash = "sha256-6t7r/98UILL73JT1TwUBAqygQOtOWj1s1bY7IbRcUKQ=";
   };
 
   build-system = [ setuptools ];
