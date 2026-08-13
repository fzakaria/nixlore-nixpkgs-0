From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mat2: pin ffmpeg_8
Date: Thu, 13 Aug 2026 13:05:32 +0000
Message-ID: <552289.patch.30b532cfc967@nixpkgs.nixlore.dev>
In-Reply-To: <552289@nixpkgs.nixlore.dev>
References: <552289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552289/commits/30b532cfc96764ca701b63deda0e4081b667362f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mat2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 7ec07a3defbd..7b5e6bddacba 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   replaceVars,
   exiftool,
-  ffmpeg,
+  ffmpeg_8,
   setuptools,
   wrapGAppsHook3,
   gdk-pixbuf,
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     # hardcode paths to some binaries
     (replaceVars ./paths.patch {
       exiftool = lib.getExe exiftool;
-      ffmpeg = lib.getExe ffmpeg;
+      ffmpeg = lib.getExe ffmpeg_8;
       kdialog = if dolphinIntegration then lib.getExe kdePackages.kdialog else null;
       # replaced in postPatch
       mat2 = null;
