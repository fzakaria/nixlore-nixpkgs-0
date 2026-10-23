From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] f3d: 3.5.0 -> 4.0.0
Date: Fri, 23 Oct 2026 07:23:51 +0000
Message-ID: <577695.patch.ba03ae2dd951@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/ba03ae2dd951e51e0ea38577731eb8bef83fce99
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/f3d-app/f3d/compare/v3.5.0...v4.0.0

Changelog: https://github.com/f3d-app/f3d/releases/tag/v4.0.0
---
 pkgs/by-name/f3/f3d/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index b11b24646f65..30fc75864293 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   help2man,
   gzip,
+  libxcb,
   libxt,
   openusd,
   onetbb,
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "f3d";
-  version = "3.5.0";
+  version = "4.0.0";
 
   outputs = [ "out" ] ++ lib.optionals withManual [ "man" ];
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "f3d-app";
     repo = "f3d";
     tag = "v${version}";
-    hash = "sha256-j8OSG3MNWAlCIZcjhWCMeskbcv+4pTn4ktRZXKYmBkc=";
+    hash = "sha256-C58+KnwfWBv+2m6b1f0Sg47kId6OKczRVW3FRUWZlEE=";
     fetchLFS = true;
   };
 
@@ -52,6 +52,7 @@ stdenv.mkDerivation rec {
     opencascade-occt
     assimp
     fontconfig
+    libxcb
   ]
   ++ lib.optionals withPythonBinding [
     python3Packages.python
