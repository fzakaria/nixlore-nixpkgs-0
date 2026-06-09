From: "Gaelan D'costa" <gaelan@tulip.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunsama: 3.1.1 -> 3.4.6
Date: Tue, 09 Jun 2026 02:45:45 +0000
Message-ID: <529744.patch.a4d0b6d4eb2a@nixpkgs.nixlore.dev>
In-Reply-To: <529744@nixpkgs.nixlore.dev>
References: <529744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529744/commits/a4d0b6d4eb2a66467a9bc5270f3e3de196ee7674
X-GitHub-Login: RobotDisco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunsama/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunsama/package.nix b/pkgs/by-name/su/sunsama/package.nix
index 07b202838360..838d16cd2857 100644
--- a/pkgs/by-name/su/sunsama/package.nix
+++ b/pkgs/by-name/su/sunsama/package.nix
@@ -5,11 +5,11 @@
 }:
 
 let
-  version = "3.1.1";
+  version = "3.4.6";
   pname = "sunsama";
   src = fetchurl {
-    url = "https://download.todesktop.com/2003096gmmnl0g1/sunsama-${version}-build-250512vfxlcgvds-x86_64.AppImage";
-    hash = "sha512-VOzD/kWfsP2GR1uYkVUdjAuw9tlKjHRNxYuDSYYH7fn43Bk+wfgom/ofu3it/vQjjtuezkTN6gi96U87ypQrSA==";
+    url = "https://download.todesktop.com/2003096gmmnl0g1/sunsama-${version}-build-260521zej1bgvs1-x86_64.AppImage";
+    hash = "sha512-Stb0Mcap4KmRkj/s5jf1uZLm8sR5KNKGpZKXa2VtBIFxKofS1CxQJDWiJiPSNGsqtezLxmvsC4VSI45isYQSpQ==";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
