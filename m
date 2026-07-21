From: "Jb" <42501418+MachXNU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pico-sdk: from 2.2.0 to 2.3.0
Date: Tue, 21 Jul 2026 08:51:40 +0000
Message-ID: <544104.patch.15ccfae2b6a8@nixpkgs.nixlore.dev>
In-Reply-To: <544104@nixpkgs.nixlore.dev>
References: <544104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544104/commits/15ccfae2b6a8dcfccdaa9d1167ed56ffd65fb665
X-GitHub-Login: MachXNU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pico-sdk/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pico-sdk/package.nix b/pkgs/by-name/pi/pico-sdk/package.nix
index b478f4914c2a..0782ed223a18 100644
--- a/pkgs/by-name/pi/pico-sdk/package.nix
+++ b/pkgs/by-name/pi/pico-sdk/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pico-sdk";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
       if withSubmodules then
         "sha256-8ubZW6yQnUTYxQqYI6hi7s3kFVQhe5EaxVvHmo93vgk="
       else
-        "sha256-hQdEZD84/cnLSzP5Xr9vbOGROQz4BjeVOnvbyhe6rfM=";
+        "sha256-QFKeOSYDuoSuVQsZ68fyQgVnGxZdBl8sehbQf665suM=";
   };
 
   cmakeFlags = [
@@ -61,7 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/raspberrypi/pico-sdk";
     changelog = "https://github.com/raspberrypi/pico-sdk/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ muscaln ];
+    maintainers = with lib.maintainers; [
+      muscaln
+      mach
+    ];
     platforms = lib.platforms.unix;
   };
 })
