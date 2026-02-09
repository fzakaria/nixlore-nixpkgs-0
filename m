From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbc: 2.1 -> 2.2
Date: Mon, 09 Feb 2026 12:16:39 +0000
Message-ID: <488706.patch.53aac841159e@nixpkgs.nixlore.dev>
In-Reply-To: <488706@nixpkgs.nixlore.dev>
References: <488706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488706/commits/53aac841159e452139ec576eeff9a9c2186f308e
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbc/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbc/package.nix b/pkgs/by-name/sb/sbc/package.nix
index 8e03a6ea65ab..adee703fa660 100644
--- a/pkgs/by-name/sb/sbc/package.nix
+++ b/pkgs/by-name/sb/sbc/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbc";
-  version = "2.1";
+  version = "2.2";
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/linux/bluetooth/sbc-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-QmYzyr18eYI2RDUW36gzW0fgBLDvN/8Qfgx+rTKZ/MI=";
+    hash = "sha256-oa2nbvNeWvnC+9BjdU3J43qNmJQXxusezrsImxODrp4=";
   };
 
   outputs = [
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "SubBand Codec Library";
     homepage = "https://www.bluez.org/";
+    changelog = "https://git.kernel.org/pub/scm/bluetooth/sbc.git/tree/ChangeLog?h=${finalAttrs.version}";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
   };
