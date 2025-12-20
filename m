From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] xfce4-dockbarx-plugin: 0.7.2 -> 0.7.3
Date: Sat, 20 Dec 2025 03:02:27 +0000
Message-ID: <472595.patch.d38508bc5b1f@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/d38508bc5b1f1b45a289933ec1cb725d2855668b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xuzhen/xfce4-dockbarx-plugin/compare/v0.7.2...v0.7.3
---
 pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix b/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
index 5915158761a2..a20c8f3a9e60 100644
--- a/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
@@ -16,17 +16,15 @@
 
 stdenv.mkDerivation rec {
   pname = "xfce4-dockbarx-plugin";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "xuzhen";
     repo = "xfce4-dockbarx-plugin";
-    rev = "v${version}";
-    sha256 = "sha256-ZxaWORqA8LiM4CzakxClg5C6AsyHrzCGydgboCrC45g=";
+    tag = "v${version}";
+    hash = "sha256-pgWKHKJGeiMPryoEC3zt6DnzadzoHvS4mVeWkVxiMVQ=";
   };
 
-  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
-
   pythonPath = [
     dockbarx
     python3Packages.pygobject3
