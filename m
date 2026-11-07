From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3: 3.4.18 -> 3.4.20
Date: Sat, 07 Nov 2026 21:53:35 +0000
Message-ID: <584709.patch.124ed9487f3f@nixpkgs.nixlore.dev>
In-Reply-To: <584709@nixpkgs.nixlore.dev>
References: <584709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584709/commits/124ed9487f3fb0f877ebe83c265e61abcf5f0065
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/libsdl-org/SDL/releases/tag/release-3.4.20
---
 pkgs/by-name/sd/sdl3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index e0731835266a..be96ce27d666 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -68,7 +68,7 @@ assert lib.assertMsg (ibusSupport -> dbusSupport) "SDL3 requires dbus support to
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3";
-  version = "3.4.18";
+  version = "3.4.20";
 
   outputs = [
     "lib"
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libsdl-org";
     repo = "SDL";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-3dP4FJ5OvZI6UPykJpE3hTH6kdW+Nn7gUSf3yiPCobo=";
+    hash = "sha256-4BzkSQg2LkfMw0+Q66sKncA1vF7td7ulYN8MExWPfls=";
   };
 
   postPatch =
