From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-image: 3.4.8 -> 3.4.10
Date: Wed, 02 Dec 2026 18:48:29 +0000
Message-ID: <596756.patch.a17b7db13c81@nixpkgs.nixlore.dev>
In-Reply-To: <596756@nixpkgs.nixlore.dev>
References: <596756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596756/commits/a17b7db13c81be3707f35ff5bf4c22cbdf4d8a33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d471cc25d7a1b5dfd5e520eb6461a4c08923cf21)
---
 pkgs/by-name/sd/sdl3-image/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index b8b6658943e3..cbbbec63f7b5 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-image";
-  version = "3.4.8";
+  version = "3.4.10";
 
   outputs = [
     "lib"
@@ -33,17 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libsdl-org";
     repo = "SDL_image";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-knu9AXyCrO9WDcJwu3+1MmkJDYkli5bbwnqpMErIIzs=";
+    hash = "sha256-u2lZMulVK5Lc5j0f6nEbMGLY7g4PrT5sIMdfmX+n/qU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-117557.patch";
-      url = "https://github.com/libsdl-org/SDL_image/commit/5cfbe85f3a783417eec4d5aa0660b40c2cff5292.patch";
-      hash = "sha256-mcwXphjE5haGrWmH0oQBUY3TigJas4dRRD2Rd7PJ1vI=";
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
   doCheck = true;
