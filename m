From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librealsense-gui: 2.56.3 -> 2.57.7
Date: Tue, 22 Jul 2025 03:40:26 +0000
Message-ID: <427314.patch.0c7cc1e38ca3@nixpkgs.nixlore.dev>
In-Reply-To: <427314@nixpkgs.nixlore.dev>
References: <427314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427314/commits/0c7cc1e38ca340aacfa73db88a6bb17b13481cae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librealsense/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index 1dd9672f5bf4..da82e87e9610 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -36,7 +36,7 @@ in
 
 stdenv'.mkDerivation rec {
   pname = "librealsense";
-  version = "2.56.3";
+  version = "2.57.7";
 
   outputs = [
     "out"
@@ -47,7 +47,7 @@ stdenv'.mkDerivation rec {
     owner = "IntelRealSense";
     repo = "librealsense";
     rev = "v${version}";
-    sha256 = "sha256-Stx337mGcpMCg9DlZmvX4LPQmCSzLRFcUQPxaD/Y0Ds=";
+    sha256 = "sha256-d/FkvnUa7CqW25ZG8PY9+cd7uRL4zC1Md/JT8B/qAKU=";
   };
 
   buildInputs = [
