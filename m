From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-screen-recorder: 6.1.6 -> 6.1.7
Date: Tue, 10 Nov 2026 17:53:12 +0000
Message-ID: <586290.patch.dffdb753cff6@nixpkgs.nixlore.dev>
In-Reply-To: <586290@nixpkgs.nixlore.dev>
References: <586290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586290/commits/dffdb753cff6f0330c96de09a78fa17fee48df10
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.dec05eba.com/gpu-screen-recorder/log/?h=6.1.7&qt=range&q=6.1.6..6.1.7
---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 019172488ff6..5137e01b44e8 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
-  version = "6.1.6";
+  version = "6.1.7";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder";
     tag = finalAttrs.version;
-    hash = "sha256-Y2u+C0ioSORKkEiKRLAABGzTSAnoFU3J7OIlNOC4MAQ=";
+    hash = "sha256-mSOMCzEiD0Ha18gxEZHdQgBb63ptT1pdflSXroGOdhM=";
   };
 
   postPatch = ''
