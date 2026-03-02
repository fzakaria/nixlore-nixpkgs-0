From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iaito: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 20:54:53 +0000
Message-ID: <495957.patch.325c8b3dbd0f@nixpkgs.nixlore.dev>
In-Reply-To: <495957@nixpkgs.nixlore.dev>
References: <495957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495957/commits/325c8b3dbd0fcc2da63b090aeb88319b0967dccb
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iaito/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ia/iaito/package.nix b/pkgs/by-name/ia/iaito/package.nix
index 4edb3551cf30..41d223e0844a 100644
--- a/pkgs/by-name/ia/iaito/package.nix
+++ b/pkgs/by-name/ia/iaito/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -m755 -Dt $out/bin iaito
     install -m644 -Dt $out/share/metainfo ../org.radare.iaito.appdata.xml
     install -m644 -Dt $out/share/applications ../org.radare.iaito.desktop
-    install -m644 -Dt $out/share/pixmaps ../img/org.radare.iaito.svg
+    install -m644 -Dt $out/share/icons/hicolor/scalable/apps ../img/org.radare.iaito.svg
 
     pushd ../../../translations
     make install -j$NIX_BUILD_CORES PREFIX=$out
