From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluebubbles: move icon to spec-compliant location
Date: Mon, 16 Feb 2026 22:25:26 +0000
Message-ID: <491189.patch.73edaf8f34b8@nixpkgs.nixlore.dev>
In-Reply-To: <491189@nixpkgs.nixlore.dev>
References: <491189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491189/commits/73edaf8f34b80402a8b27d0263e4b367bd204bda
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluebubbles/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index 4f7d48334438..777f06610383 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -54,7 +54,7 @@ flutter329.buildFlutterApplication rec {
   postInstall = ''
     sed -i 's#Icon=.*/bluebubbles.png#Icon=bluebubbles#g' snap/gui/bluebubbles.desktop
     install -Dm0644 snap/gui/bluebubbles.desktop $out/share/applications/bluebubbles.desktop
-    install -Dm0644 snap/gui/bluebubbles.png $out/share/pixmaps/bluebubbles.png
+    install -Dm0644 snap/gui/bluebubbles.png -t $out/share/icons/hicolor/1024x1024/apps
   '';
 
   extraWrapProgramArgs = ''
