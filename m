From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] timbreid: specify gpl3Plus license
Date: Sat, 11 Jul 2026 21:55:23 +0000
Message-ID: <540871.patch.cc4f407d133e@nixpkgs.nixlore.dev>
In-Reply-To: <540871@nixpkgs.nixlore.dev>
References: <540871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540871/commits/cc4f407d133ef4d5cc28acce791a1bba35f24cb2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timbreid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/timbreid/package.nix b/pkgs/by-name/ti/timbreid/package.nix
index 31dca749e93f..d75c31eac9a9 100644
--- a/pkgs/by-name/ti/timbreid/package.nix
+++ b/pkgs/by-name/ti/timbreid/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Collection of audio feature analysis externals for puredata";
     homepage = "http://williambrent.conflations.com/pages/research.html";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.linux;
   };
