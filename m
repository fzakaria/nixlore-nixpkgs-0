From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labymod-launcher: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 11:06:57 +0000
Message-ID: <495792.patch.c58ce5306d9f@nixpkgs.nixlore.dev>
In-Reply-To: <495792@nixpkgs.nixlore.dev>
References: <495792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495792/commits/c58ce5306d9f0fa472f1bf6caad645bdb288501c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labymod-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index 04de4423d6d8..391a77ef9351 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -21,7 +21,7 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     install -Dm444 ${appimageContents}/labymodlauncher.desktop $out/share/applications/labymod-launcher.desktop
-    install -Dm444 ${appimageContents}/resources/icons/icon.png $out/share/pixmaps/labymod-launcher.png
+    install -Dm444 ${appimageContents}/resources/icons/icon.png $out/share/icons/hicolor/512x512/apps/labymod-launcher.png
     substituteInPlace $out/share/applications/labymod-launcher.desktop \
       --replace-fail 'Exec=labymodlauncher' 'Exec=labymod-launcher' \
       --replace-fail 'Icon=labymodlauncher' 'Icon=labymod-launcher'
