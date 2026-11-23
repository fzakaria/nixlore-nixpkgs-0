From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino-intel-npu-compiler: 2026.38-rc1 -> 2026.44-rc1
Date: Mon, 23 Nov 2026 19:21:40 +0000
Message-ID: <592226.patch.3cb6ebccea89@nixpkgs.nixlore.dev>
In-Reply-To: <592226@nixpkgs.nixlore.dev>
References: <592226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592226/commits/3cb6ebccea89691b63f6aff55dd0aa0ae1f3ac1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino-intel-npu-compiler/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
index a3313dfc1503..a9cb408d10ad 100644
--- a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
+++ b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-intel-npu-compiler";
-  version = "2026.38-rc1";
+  version = "2026.44-rc1";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "npu_ud_" + lib.replaceStrings [ "." "-" ] [ "_" "_" ] finalAttrs.version;
     fetchLFS = true;
     fetchSubmodules = true;
-    hash = "sha256-rXUysfCLKc3VKavc3lG8BZtWLgvQVPTI/QP11Xk8F/Y=";
+    hash = "sha256-Qfkl7q14tuuMQOABsbGXUdIuA3lG1gpqRGN2ZA29FjA=";
   };
 
   # Must be the revision from validation/openvino_config.json: building against
@@ -30,9 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
   openvinoSrc = fetchFromGitHub {
     owner = "openvinotoolkit";
     repo = "openvino";
-    rev = "d8047fb380b27a9d5827cb3f22aec7781ae5ac82";
+    rev = "88f8c6bf7c46bb2e3b3fc6c6c357a030a43c780c";
     fetchSubmodules = true;
-    hash = "sha256-djEof2C5T5EyKz5hy4TQdW0Q1WHZYVHYFLujox90r/I=";
+    hash = "sha256-i5b9zG8GcirbXlcvupPdK7m3dbd55jhn9ONgus0gWmM=";
   };
 
   nativeBuildInputs = [
