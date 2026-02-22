From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcast-receiver: move icon to spec-compliant location
Date: Sun, 22 Feb 2026 00:41:37 +0000
Message-ID: <492902.patch.14c488b801fd@nixpkgs.nixlore.dev>
In-Reply-To: <492902@nixpkgs.nixlore.dev>
References: <492902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492902/commits/14c488b801fdadd2e0b0700fec0dd3dffe2af28a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcast-receiver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcast-receiver/package.nix b/pkgs/by-name/fc/fcast-receiver/package.nix
index 49fcdd4c522d..5052598e32c7 100644
--- a/pkgs/by-name/fc/fcast-receiver/package.nix
+++ b/pkgs/by-name/fc/fcast-receiver/package.nix
@@ -47,7 +47,7 @@ buildNpmPackage rec {
   ];
 
   postInstall = ''
-    install -Dm644 assets/icons/app/icon.png $out/share/pixmaps/fcast-receiver.png
+    install -Dm644 assets/icons/app/icon.png $out/share/icons/hicolor/512x512/apps/fcast-receiver.png
     ln -s $out/lib/node_modules/fcast-receiver/package.json $out/lib/node_modules/fcast-receiver/dist/package.json
 
     makeWrapper ${electron}/bin/electron $out/bin/fcast-receiver \
