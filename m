From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] gentium-plus: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:17 +0000
Message-ID: <498095.patch.5f34b0e352bc@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/5f34b0e352bc1094c5fc19edb5033d23c694479c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gentium-plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gentium-plus/package.nix b/pkgs/by-name/ge/gentium-plus/package.nix
index 2328eea00232..ff66a8fa2b5a 100644
--- a/pkgs/by-name/ge/gentium-plus/package.nix
+++ b/pkgs/by-name/ge/gentium-plus/package.nix
@@ -17,8 +17,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
-    cp -r documentation $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
+    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/gentium-plus-${finalAttrs.version}
+    cp -r documentation $out/share/doc/gentium-plus-${finalAttrs.version}
 
     runHook postInstall
   '';
