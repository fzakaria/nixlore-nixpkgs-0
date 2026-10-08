From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.imageio: 2.37.2 -> 2.38.0
Date: Thu, 08 Oct 2026 18:09:31 +0000
Message-ID: <571813.patch.f0502be1d946@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/f0502be1d94670b81aab3fee9d0d4bb935b9a727
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/imageio/imageio/compare/v2.37.2...v2.38.0

Changelog: https://github.com/imageio/imageio/blob/v2.38.0/CHANGELOG.md
---
 pkgs/development/python-modules/imageio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index c1662cfe148f..c36dceec354b 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -21,6 +21,7 @@
   imageio-ffmpeg,
   pillow-heif,
   psutil,
+  pydicom,
   tifffile,
 
   # tests
@@ -43,14 +44,14 @@ in
 
 buildPythonPackage rec {
   pname = "imageio";
-  version = "2.37.2";
+  version = "2.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "imageio";
     repo = "imageio";
     tag = "v${version}";
-    hash = "sha256-8wKTcmnep67zBMYgd6Gpr3wRCIrzYaqfytL1o7iBNAk=";
+    hash = "sha256-gSQLSIDygNUUofKKdrAxIUJr859G1tdPKkMKZGP5wyY=";
   };
 
   postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
@@ -78,6 +79,7 @@ buildPythonPackage rec {
     lytro = [ ];
     numpy = [ ];
     pillow = [ ];
+    pydicom = [ pydicom ];
     simpleitk = [ ];
     spe = [ ];
     swf = [ ];
