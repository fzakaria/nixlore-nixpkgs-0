From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor4: move icon to spec-compliant location
Date: Sat, 31 Jan 2026 22:55:20 +0000
Message-ID: <485763.patch.63598dd181fb@nixpkgs.nixlore.dev>
In-Reply-To: <485763@nixpkgs.nixlore.dev>
References: <485763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485763/commits/63598dd181fba64a39607921b9f58800d1fe2d49
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/masterpdfeditor4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/masterpdfeditor4/default.nix b/pkgs/applications/misc/masterpdfeditor4/default.nix
index 8dffa5b9a8ee..ea54e30ebecd 100644
--- a/pkgs/applications/misc/masterpdfeditor4/default.nix
+++ b/pkgs/applications/misc/masterpdfeditor4/default.nix
@@ -39,9 +39,9 @@ stdenv.mkDerivation rec {
     substituteInPlace masterpdfeditor4.desktop \
       --replace 'Exec=/opt/master-pdf-editor-4' "Exec=$out/bin" \
       --replace 'Path=/opt/master-pdf-editor-4' "Path=$out/bin" \
-      --replace 'Icon=/opt/master-pdf-editor-4' "Icon=$out/share/pixmaps"
+      --replace 'Icon=/opt/master-pdf-editor-4' "Icon=masterpdfeditor4"
 
-    install -Dm644 -t $out/share/pixmaps      masterpdfeditor4.png
+    install -Dm644 -t $out/share/icons/hicolor/128x128/apps masterpdfeditor4.png
     install -Dm644 -t $out/share/applications masterpdfeditor4.desktop
     install -Dm755 -t $app_dir                masterpdfeditor4
     install -Dm644 license.txt $out/share/$name/LICENSE
