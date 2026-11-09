From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flatpak-builder: add kamadorueda to maintainers
Date: Mon, 09 Nov 2026 06:01:32 +0000
Message-ID: <585274.patch.2d4a722cba45@nixpkgs.nixlore.dev>
In-Reply-To: <585274@nixpkgs.nixlore.dev>
References: <585274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585274/commits/2d4a722cba454352bc46eda234c8e897fe04af4a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/fl/flatpak-builder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak-builder/package.nix b/pkgs/by-name/fl/flatpak-builder/package.nix
index eeb6272b642f..42f695c732f1 100644
--- a/pkgs/by-name/fl/flatpak-builder/package.nix
+++ b/pkgs/by-name/fl/flatpak-builder/package.nix
@@ -168,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "flatpak-builder";
     homepage = "https://github.com/flatpak/flatpak-builder";
     license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.linux;
   };
 })
