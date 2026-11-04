From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amiberry: add changelog and samirbgno as maintainer
Date: Wed, 04 Nov 2026 09:04:42 +0000
Message-ID: <583112.patch.e33b36af86f8@nixpkgs.nixlore.dev>
In-Reply-To: <583112@nixpkgs.nixlore.dev>
References: <583112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583112/commits/e33b36af86f89554f44335aea814983855d50408
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amiberry/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index 6b712a853918..f69dda8a63ac 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -55,10 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/BlitterStudio/amiberry";
+    changelog = "https://github.com/BlitterStudio/amiberry/releases/tag/v${finalAttrs.version}";
     description = "Optimized Amiga emulator for Linux/macOS";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ samirbgno ];
     mainProgram = "amiberry";
   };
 })
