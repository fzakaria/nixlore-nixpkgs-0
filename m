From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] gentium-book: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:16 +0000
Message-ID: <498095.patch.ae4af7662a27@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/ae4af7662a2741e83b37d94dc86d307c50c8e4f9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gentium-book/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gentium-book/package.nix b/pkgs/by-name/ge/gentium-book/package.nix
index 1eeaed998dfe..71d686c68fca 100644
--- a/pkgs/by-name/ge/gentium-book/package.nix
+++ b/pkgs/by-name/ge/gentium-book/package.nix
@@ -17,8 +17,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
-    cp -r documentation $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
+    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/gentium-book-${finalAttrs.version}
+    cp -r documentation $out/share/doc/gentium-book-${finalAttrs.version}
 
     runHook postInstall
   '';
