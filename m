From: "Boris GIARD" <boris.giard@mediakeys.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onnxruntime: 1.23.2 -> 1.24.3
Date: Thu, 12 Mar 2026 22:28:50 +0000
Message-ID: <499389.patch.94a7f88502b0@nixpkgs.nixlore.dev>
In-Reply-To: <499389@nixpkgs.nixlore.dev>
References: <499389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499389/commits/94a7f88502b03635ca73646768bc1135f01f1480
X-GitHub-Login: giardb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 8765308a9ce3..8ecc436c6961 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -3,8 +3,6 @@
   config,
   stdenv,
   fetchFromGitHub,
-  applyPatches,
-  fetchpatch,
   fetchurl,
   abseil-cpp_202508,
   cmake,
@@ -87,14 +85,14 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "onnxruntime";
-  version = "1.24.1";
+  version = "1.24.3";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "onnxruntime";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Hsv5spRI6LwaDxANdveAuM7gb59F40TGGq0p7FsWeM8=";
+    hash = "sha256-1Vr0b38lHLYU4rlwDuZtyHUuKxcG6+cC5M1BiiDII/A=";
   };
 
   patches = [
