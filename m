From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librecad: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 11:27:38 +0000
Message-ID: <495800.patch.86ccf05e1b31@nixpkgs.nixlore.dev>
In-Reply-To: <495800@nixpkgs.nixlore.dev>
References: <495800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495800/commits/86ccf05e1b316551f08b9c9a02ca8c3f361a31aa
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librecad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librecad/package.nix b/pkgs/by-name/li/librecad/package.nix
index 8ca3008eddf8..eb39505995df 100644
--- a/pkgs/by-name/li/librecad/package.nix
+++ b/pkgs/by-name/li/librecad/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     ${lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       install -Dm555 -t $out/bin                unix/{librecad,ttf2lff}
       install -Dm444 -t $out/share/applications desktop/librecad.desktop
-      install -Dm644 -t $out/share/pixmaps      librecad/res/main/librecad.png
+      install -Dm644 -t $out/share/icons/hicolor/128x128/apps librecad/res/main/librecad.png
       install -Dm444 desktop/librecad.sharedmimeinfo $out/share/mime/packages/librecad.xml
       install -Dm444 desktop/graphics_icons_and_splash/Icon\ LibreCAD/Icon_Librecad.svg \
         $out/share/icons/hicolor/scalable/apps/librecad.svg
