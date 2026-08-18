From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds: 0.4.5009 -> 0.4.5027
Date: Tue, 18 Aug 2026 18:24:27 +0000
Message-ID: <554008.patch.7fd1845566cf@nixpkgs.nixlore.dev>
In-Reply-To: <554008@nixpkgs.nixlore.dev>
References: <554008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554008/commits/7fd1845566cffdb9421877d4679402e2bfedc985
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluesky-social/pds/compare/v0.4.5009...v0.4.5027
(cherry picked from commit 3e2abb1c6243f1ee90f582e33bb80e54763e6599)
---
 pkgs/by-name/bl/bluesky-pds/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index c9db0432d2d5..9850aa42dfed 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -28,25 +28,17 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pds";
-  version = "0.4.5009";
+  version = "0.4.5027";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "pds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3IEbVn7ThiVL7E2fXMHzsRSLT7Tm1eiX8bPQ88rJCvs=";
+    hash = "sha256-XHHVeowq0SYLyhascy0380swKBvfX5vJDvwR2BJGnnY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/service";
 
-  patchFlags = [ "-p2" ];
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/bluesky-social/pds/commit/f8de5f08900c42023b01a4d10995556f16d05145.patch?full_index=1";
-      hash = "sha256-E0mWvLWQ4lFjkFgqtmMIESpNH7PSAB/QpSqxIwsj6Q8=";
-    })
-  ];
-
   nativeBuildInputs = [
     makeBinaryWrapper
     nodejs
@@ -69,12 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       sourceRoot
-      patchFlags
-      patches
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-BTSMmGhLpQ6KrI7/XfinRwe8ap7btIrPa55f6HB63M8=";
+    hash = "sha256-T0yqfY6b+Kfti5cIWH++QFh3cII9znBcf6kkZCwLSZg=";
   };
 
   buildPhase = ''
