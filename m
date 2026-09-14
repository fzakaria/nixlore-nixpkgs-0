From: "rem719" <christianonicolas746@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wmclock: use lowercase X11 dependencies
Date: Mon, 14 Sep 2026 17:36:52 +0000
Message-ID: <563278.patch.7ad2db84f0f6@nixpkgs.nixlore.dev>
In-Reply-To: <563278@nixpkgs.nixlore.dev>
References: <563278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563278/commits/7ad2db84f0f6637566c6b68e3ba3b17bb6640534
X-GitHub-Login: rem719
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmclock/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wm/wmclock/package.nix b/pkgs/by-name/wm/wmclock/package.nix
index 4b2f57caf52c..3a6f08d491d5 100644
--- a/pkgs/by-name/wm/wmclock/package.nix
+++ b/pkgs/by-name/wm/wmclock/package.nix
@@ -4,9 +4,9 @@
   fetchurl,
   autoreconfHook,
   pkg-config,
-  libX11,
-  libXext,
-  libXpm,
+  libx11,
+  libxext,
+  libxpm,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,9 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libX11
-    libXext
-    libXpm
+    libx11
+    libxext
+    libxpm
   ];
 
   meta = {
