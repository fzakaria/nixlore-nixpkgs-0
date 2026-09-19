From: "taylorstools" <116524019+taylorstools@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dms-shell: install icon to share/icons/hicolor
Date: Sat, 19 Sep 2026 04:03:17 +0000
Message-ID: <564778.patch.95ffd65e9b34@nixpkgs.nixlore.dev>
In-Reply-To: <564778@nixpkgs.nixlore.dev>
References: <564778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564778/commits/95ffd65e9b34b90426166d1cd8e97223b0954fc7
X-GitHub-Login: taylorstools
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/dm/dms-shell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
index 1132c9257267..f586b991ee98 100644
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ b/pkgs/by-name/dm/dms-shell/package.nix
@@ -85,7 +85,7 @@ buildGoModule (
       install -D ${finalAttrs.src}/assets/com.danklinux.dms.notepad.desktop \
         $out/share/applications/com.danklinux.dms.notepad.desktop
       install -D ${finalAttrs.src}/core/assets/danklogo.svg \
-        $out/share/hicolor/scalable/apps/danklogo.svg
+        $out/share/icons/hicolor/scalable/apps/danklogo.svg
 
       wrapProgram $out/bin/dms \
         --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
