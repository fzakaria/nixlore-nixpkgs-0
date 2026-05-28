From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conspy: 1.16 -> 1.17
Date: Thu, 28 May 2026 00:34:27 +0000
Message-ID: <525077.patch.b9f0dd057b98@nixpkgs.nixlore.dev>
In-Reply-To: <525077@nixpkgs.nixlore.dev>
References: <525077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525077/commits/b9f0dd057b98bf1433db3f5d39fb118799fff9f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conspy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conspy/package.nix b/pkgs/by-name/co/conspy/package.nix
index bf0d57b840d9..f9954e9d0f5e 100644
--- a/pkgs/by-name/co/conspy/package.nix
+++ b/pkgs/by-name/co/conspy/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conspy";
-  version = "1.16";
+  version = "1.17";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/conspy/conspy-${finalAttrs.version}-1/conspy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-7l72SOoI0g2QYtsi579ip7cmGvAgU/kWAW0bgKZqVgk=";
+    hash = "sha256-YSMO9sWJjc+zqMtg0hjIRYWI2XNnqQ2VOLZvHZSZC2Q=";
     curlOpts = " -A application/octet-stream ";
   };
 
