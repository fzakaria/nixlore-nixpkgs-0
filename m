From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] timbreid: fix homepage
Date: Sun, 20 Sep 2026 03:08:23 +0000
Message-ID: <565116.patch.e25d05622044@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/e25d056220442e087a9bb7d558da16e6d64722cc
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timbreid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/timbreid/package.nix b/pkgs/by-name/ti/timbreid/package.nix
index d75c31eac9a9..6d570aec500e 100644
--- a/pkgs/by-name/ti/timbreid/package.nix
+++ b/pkgs/by-name/ti/timbreid/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Collection of audio feature analysis externals for puredata";
-    homepage = "http://williambrent.conflations.com/pages/research.html";
+    homepage = "https://github.com/wbrent/timbreIDLib";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.linux;
