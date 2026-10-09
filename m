From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peazip: fix license
Date: Fri, 09 Oct 2026 17:17:29 +0000
Message-ID: <572190.patch.6e516258a57e@nixpkgs.nixlore.dev>
In-Reply-To: <572190@nixpkgs.nixlore.dev>
References: <572190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572190/commits/6e516258a57e87641d9770543fab0b94c410660b
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/pe/peazip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index db1114ec613e..7a3b72f888e0 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       Supports 7Z, 7-Zip sfx, ACE, ARJ, Brotli, BZ2, CAB, CHM, CPIO, DEB, GZ, ISO, JAR, LHA/LZH, NSIS, OOo, PEA, RAR, RPM, split, TAR, Z, ZIP, ZIPX, Zstandard.
     '';
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.lgpl3Plus;
     homepage = "https://peazip.github.io";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
