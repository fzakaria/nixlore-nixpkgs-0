From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] hyprland: use hyprland-guiutils instead of hyprland-qtutils
Date: Wed, 28 Oct 2026 11:13:03 +0000
Message-ID: <580006.patch.909897fdf4f4@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006/commits/909897fdf4f4ab0e5584943b904dbeb05998c82e
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 058333ffe9c9..f39d4913be26 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -14,8 +14,8 @@
   glslang,
   hyprcursor,
   hyprgraphics,
+  hyprland-guiutils,
   hyprland-protocols,
-  hyprland-qtutils,
   hyprlang,
   hyprutils,
   hyprwire,
@@ -226,7 +226,7 @@ customStdenv.mkDerivation (finalAttrs: {
         --suffix PATH : ${
           makeBinPath [
             binutils
-            hyprland-qtutils
+            hyprland-guiutils
             pciutils
             pkgconf
           ]
