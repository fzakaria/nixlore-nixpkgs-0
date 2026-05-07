From: "Noodlez1232" <ghacc@nathanielbarragan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyglot: update meta.changelog
Date: Thu, 07 May 2026 17:37:05 +0000
Message-ID: <517766.patch.7deeeec53ed4@nixpkgs.nixlore.dev>
In-Reply-To: <517766@nixpkgs.nixlore.dev>
References: <517766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517766/commits/7deeeec53ed4128e3117fc2a273d4053f92efef3
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relates-to: NixOS/nixpkgs#514132
---
 pkgs/by-name/po/polyglot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
index 9b4c5afa479f..a5ac46703c0a 100644
--- a/pkgs/by-name/po/polyglot/package.nix
+++ b/pkgs/by-name/po/polyglot/package.nix
@@ -70,7 +70,7 @@ maven.buildMavenPackage rec {
   meta = {
     description = "Conlang construction toolkit";
     homepage = "https://draquet.github.io/PolyGlot/readme.html";
-    changelog = "https://github.com/DraqueT/PolyGlot/releases/tag/${version}";
+    changelog = "https://github.com/DraqueT/PolyGlot/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ noodlez1232 ];
     platforms = lib.platforms.linux;
