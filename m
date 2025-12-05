From: "theunpleasantowl" <theunpleasantowl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch: add wrapGAppsHook3
Date: Fri, 05 Dec 2025 13:56:49 +0000
Message-ID: <468109.patch.5aa0bd07e2b5@nixpkgs.nixlore.dev>
In-Reply-To: <468109@nixpkgs.nixlore.dev>
References: <468109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468109/commits/5aa0bd07e2b5a187802e13431a9940e5df4fc8b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77d4a8c5beb288040110b5aed574be3bd46384c2)
---
 pkgs/by-name/re/retroarch-bare/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 266ac84cbdf9..1209e04aaf7d 100644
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
