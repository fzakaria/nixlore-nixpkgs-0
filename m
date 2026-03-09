From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] gentium: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:18 +0000
Message-ID: <498095.patch.b94656f98560@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/b94656f98560d38b055f8afe7439189a9c1cf707
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gentium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gentium/package.nix b/pkgs/by-name/ge/gentium/package.nix
index 3d495be9854a..405785feb9b9 100644
--- a/pkgs/by-name/ge/gentium/package.nix
+++ b/pkgs/by-name/ge/gentium/package.nix
@@ -17,8 +17,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
-    cp -r documentation $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
+    install -Dm644 FONTLOG.txt README.txt -t $out/share/doc/gentium-${finalAttrs.version}
+    cp -r documentation $out/share/doc/gentium-${finalAttrs.version}
 
     runHook postInstall
   '';
