From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] stuntrally: update homepage
Date: Sun, 21 Sep 2025 20:38:51 +0000
Message-ID: <445054.patch.46ac4772f684@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054/commits/46ac4772f684d251da70ee8b6b0ff3107b48b2f2
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/st/stuntrally/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
index 4ab171a6d40f..fe8068848608 100644
--- a/pkgs/by-name/st/stuntrally/package.nix
+++ b/pkgs/by-name/st/stuntrally/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Stunt Rally game with Track Editor, based on VDrift and OGRE";
-    homepage = "http://stuntrally.tuxfamily.org/";
+    homepage = "https://cryham.org/stuntrally/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ pSub ];
     platforms = lib.platforms.linux;
