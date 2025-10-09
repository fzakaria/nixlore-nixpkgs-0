From: "ZeStig" <69384921+zstg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] vicinae: Bump package from 0.14.3 to 0.14.5
Date: Thu, 09 Oct 2025 02:13:58 +0000
Message-ID: <450147.patch.9a474cf27e95@nixpkgs.nixlore.dev>
In-Reply-To: <450147@nixpkgs.nixlore.dev>
References: <450147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450147/commits/9a474cf27e957775362f29e766c705034cddef67
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 6e60f70ca37a..d60c48afdbce 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -28,8 +28,8 @@ let
   _src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
-    tag = "v0.14.3";
-    hash = "sha256-cVzfx3S/no3Wdp7fnjiOuqEJ2p3rXcBIxHjOalZkK08=";
+    tag = "v0.14.5";
+    hash = "sha256-yO2gMpx1mnSJrGooXWpVcSlK3XVL9Empr4uaR6OnlSI=";
   };
   apiDeps = fetchNpmDeps {
     src = "${_src}/typescript/api";
@@ -40,12 +40,12 @@ let
   '';
   extensionManagerDeps = fetchNpmDeps {
     src = "${_src}/typescript/extension-manager";
-    hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";
+    hash = "sha256-TCT7uZRZn4rsLA/z2yLeK5Bt4DJPmdSC4zkmuCxTtc8=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.14.3";
+  version = "0.14.5";
 
   src = _src;
 
