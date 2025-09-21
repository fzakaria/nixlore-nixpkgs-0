From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] stuntrally: update meta.description
Date: Sun, 21 Sep 2025 20:38:54 +0000
Message-ID: <445054.patch.f87cab852c70@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054/commits/f87cab852c70a72e3650c18d4a42a01ff37b0bff
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/st/stuntrally/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
index 006391a14f03..5215b97cbaf7 100644
--- a/pkgs/by-name/st/stuntrally/package.nix
+++ b/pkgs/by-name/st/stuntrally/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Stunt Rally game with Track Editor, based on VDrift and OGRE";
+    description = "3D racing game with Sci-Fi elements and own Track Editor";
     homepage = "https://cryham.org/stuntrally/";
     mainProgram = "stuntrally3";
     license = lib.licenses.gpl3Plus;
