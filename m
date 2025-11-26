From: "theunpleasantowl" <theunpleasantowl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch: add wrapGAppsHook3
Date: Wed, 26 Nov 2025 02:33:43 +0000
Message-ID: <465127.patch.77d4a8c5beb2@nixpkgs.nixlore.dev>
In-Reply-To: <465127@nixpkgs.nixlore.dev>
References: <465127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465127/commits/77d4a8c5beb288040110b5aed574be3bd46384c2
X-GitHub-Login: theunpleasantowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index acd248241388..c694bc431aa2 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -36,6 +36,7 @@
   vulkan-loader,
   wayland,
   wayland-scanner,
+  wrapGAppsHook3,
   zlib,
   # wrapper deps
   libretro,
@@ -70,6 +71,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     qt6.wrapQtAppsHook
+    wrapGAppsHook3
   ]
   ++ lib.optional withWayland wayland
   ++ lib.optional (runtimeLibs != [ ]) makeBinaryWrapper;
