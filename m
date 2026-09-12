From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipeweaver: move icon to spec-compliant location
Date: Sat, 12 Sep 2026 20:50:35 +0000
Message-ID: <562689.patch.a4ff40f740ef@nixpkgs.nixlore.dev>
In-Reply-To: <562689@nixpkgs.nixlore.dev>
References: <562689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562689/commits/a4ff40f740efb191a53c294c3cfe3ac6e61738a0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipeweaver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipeweaver/package.nix b/pkgs/by-name/pi/pipeweaver/package.nix
index cd64c4d802d8..0e324b2c340e 100644
--- a/pkgs/by-name/pi/pipeweaver/package.nix
+++ b/pkgs/by-name/pi/pipeweaver/package.nix
@@ -90,7 +90,7 @@ rustPlatform.buildRustPackage (
       install -Dm644 daemon/resources/icons/pipeweaver.svg \
         $out/share/icons/hicolor/scalable/apps/pipeweaver.svg
       install -Dm644 daemon/resources/icons/pipeweaver-large.png \
-        $out/share/pixmaps/pipeweaver.png
+        $out/share/icons/hicolor/128x128/apps/pipeweaver.png
       install -Dm644 daemon/resources/desktop/pipeweaver.desktop \
         $out/share/applications/pipeweaver.desktop
 
