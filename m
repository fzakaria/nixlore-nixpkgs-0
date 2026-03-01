From: "umbrageodotus" <aestolfo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update intel-media-driver version to 25.4.6
Date: Sun, 01 Mar 2026 12:05:58 +0000
Message-ID: <495503.patch.1947b65b8d5b@nixpkgs.nixlore.dev>
In-Reply-To: <495503@nixpkgs.nixlore.dev>
References: <495503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495503/commits/1947b65b8d5b5b60fbd8655534859973961415b6
X-GitHub-Login: umbrageodotus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-media-driver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
index 3a6d74444ec8..05d518b47c82 100644
--- a/pkgs/by-name/in/intel-media-driver/package.nix
+++ b/pkgs/by-name/in/intel-media-driver/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-media-driver";
-  version = "25.3.4";
+  version = "25.4.6";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "intel";
     repo = "media-driver";
     rev = "intel-media-${finalAttrs.version}";
-    hash = "sha256-76FBaeTXSRbUN63AaV0XSj/QFi0UF+K/ig+LFjQQgFQ=";
+    hash = "sha256-/mcd6W85/AlWbGDchQFvTswnpHjizQG44piuFY/0j7E=";
   };
 
   patches = [
