From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] urjtag: fix homepage
Date: Fri, 25 Sep 2026 22:34:08 +0000
Message-ID: <566993.patch.824f05ac1eee@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/824f05ac1eee3989010fb82b6d6c03023e6bcdd9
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
