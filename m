From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.imgborders: 1.0.2-unstable-2026-05-17 -> 2.0.0-unstable-2026-08-16
Date: Sun, 18 Oct 2026 17:35:14 +0000
Message-ID: <575677.patch.fe9238492d2d@nixpkgs.nixlore.dev>
In-Reply-To: <575677@nixpkgs.nixlore.dev>
References: <575677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575677/commits/fe9238492d2d11b04dfc841196741d0f600d10e9
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build with Hyprland 0.56, where the texture wrap mode is no
longer a GLenum (narrowing conversion of GL_REPEAT to uint8_t).

Assisted-by: claude-opus-5-5
---
 .../window-managers/hyprwm/hyprland-plugins/imgborders.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
index ff1811eb2b09..03dc95006e0f 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
@@ -7,13 +7,13 @@
 }:
 mkHyprlandPlugin {
   pluginName = "imgborders";
-  version = "1.0.2-unstable-2026-05-17";
+  version = "2.0.0-unstable-2026-08-16";
 
   src = fetchFromCodeberg {
     owner = "zacoons";
     repo = "imgborders";
-    rev = "a20b4d36d01f82823ba3749db95c91743d26f656";
-    hash = "sha256-e3PiaR7G6l/lMJ41xtSPcfMKhZcx8UHj13lr0u+8JAk=";
+    rev = "08be22236144d3c91607bcfa955ed0d457f4f50b";
+    hash = "sha256-O+896T2qrisxiWTotB5HlzKw8XEJqPDTgSUHAAVUD18=";
   };
 
   nativeBuildInputs = [
