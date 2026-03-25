From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ida-free: 9.2 -> 9.3
Date: Wed, 25 Mar 2026 08:28:59 +0000
Message-ID: <503287.patch.abacfb285e39@nixpkgs.nixlore.dev>
In-Reply-To: <503287@nixpkgs.nixlore.dev>
References: <503287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503287/commits/abacfb285e39d0b11865960f84c7206f9b360517
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ida-free/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index d5a6d0f3aebb..d0d65d92672f 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -34,12 +34,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ida-free";
-  version = "9.2";
+  version = "9.3";
 
   src = requireFile {
     name = "ida-free-pc_${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}_x64linux.run";
     url = "https://my.hex-rays.com/dashboard/download-center/installers/release/${finalAttrs.version}/ida-free";
-    hash = "sha256-CQm9phkqLXhht4UQxooKmhmiGuW3lV8RIJuDrm52aNw=";
+    hash = "sha256-eSX6/nT9joEMs48qFq92qT8Qr25B38xy4FxxaPIOwLw=";
   };
 
   nativeBuildInputs = [
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     "libQt6Network.so.6"
     "libQt6EglFSDeviceIntegration.so.6"
     "libQt6WaylandEglClientHwIntegration.so.6"
+    "libQt6WaylandCompositor.so.6"
     "libQt6WlShellIntegration.so.6"
   ];
 
