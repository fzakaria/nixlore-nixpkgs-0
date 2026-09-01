From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] gnome-weather: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:17 +0000
Message-ID: <558890.patch.a7b611a5b3c8@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/a7b611a5b3c85eed3a10dd67372abe157251d6a2
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-weather/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
index 9c50e95c9577..8c53958f3e36 100644
--- a/pkgs/by-name/gn/gnome-weather/package.nix
+++ b/pkgs/by-name/gn/gnome-weather/package.nix
@@ -17,7 +17,7 @@
   geoclue2,
   python3,
   gsettings-desktop-schemas,
-  typescript,
+  typescript_5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     gobject-introspection
     gjs
-    typescript
+    typescript_5
   ];
 
   buildInputs = [
