From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] urjtag: fix homepage
Date: Sun, 20 Sep 2026 03:08:21 +0000
Message-ID: <565116.patch.c37d01f7fd86@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/c37d01f7fd86899453cd1793666a4af90ff03f0b
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urjtag/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urjtag/package.nix b/pkgs/by-name/ur/urjtag/package.nix
index 0cb7f63a9e2a..d7fd651cb8a8 100644
--- a/pkgs/by-name/ur/urjtag/package.nix
+++ b/pkgs/by-name/ur/urjtag/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "http://urjtag.org/";
+    homepage = "https://sourceforge.net/projects/urjtag/";
     description = "Universal JTAG library, server and tools";
     license = with lib.licenses; [
       gpl2Plus
