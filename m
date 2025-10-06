From: "albertvala" <hater@hater.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvdpau-va-gl: update to a845e87
Date: Mon, 06 Oct 2025 19:33:12 +0000
Message-ID: <449230.patch.e48bcdfd3f07@nixpkgs.nixlore.dev>
In-Reply-To: <449230@nixpkgs.nixlore.dev>
References: <449230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449230/commits/e48bcdfd3f07342f068597fe8c9dd2ff3f8cd947
X-GitHub-Login: haterdotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest commit. Fixes CMake incompatibility.
---
 pkgs/by-name/li/libvdpau-va-gl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index 7741308d9dc1..3701ebfe05bd 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -15,15 +15,15 @@
   libGLU,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libvdpau-va-gl";
-  version = "0.4.2";
+  version = "0.4.2-unstable-2025-5-18";
 
   src = fetchFromGitHub {
     owner = "i-rinat";
     repo = "libvdpau-va-gl";
-    rev = "v${version}";
-    sha256 = "0asndybfv8xb0fx73sjjw5kydqrahqkm6n04lh589pbf18s5qlld";
+    rev = "a845e8720d900e4bcc89e7ee16106ce63b44af0d";
+    hash = "sha256-CtpyWod+blqC3u12MaQyqFOXurCP5Rb2PYq7PoaoASA=";
   };
 
   nativeBuildInputs = [
