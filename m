From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour: 9.8 -> 9.10
Date: Wed, 11 Nov 2026 06:23:49 +0000
Message-ID: <586576.patch.4c40cb368f54@nixpkgs.nixlore.dev>
In-Reply-To: <586576@nixpkgs.nixlore.dev>
References: <586576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586576/commits/4c40cb368f541571cff6780cf1916c8d66f1bf5e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Ardour/ardour/compare/9.8...9.10

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/ar/ardour/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 45b6f21c1d5e..1035532ce49c 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchgit,
-  fetchpatch,
   fetchzip,
   alsa-lib,
   apple-sdk,
@@ -88,14 +87,14 @@ let
 
   generic = stdenv.mkDerivation (finalAttrs: {
     pname = "ardour";
-    version = "9.8";
+    version = "9.10";
 
     # We can't use `fetchFromGitea` here, as attempting to fetch release archives from git.ardour.org
     # result in an empty archive. See https://tracker.ardour.org/view.php?id=7328 for more info.
     src = fetchgit {
       url = "git://git.ardour.org/ardour/ardour.git";
       tag = finalAttrs.version;
-      hash = "sha256-h+JS3T2pr/VOtR9E2NMY4gd3IxL0leWATUV52u459iM=";
+      hash = "sha256-0325KN8TccXPP9OCyah60zHbsI8WrFNianOf8CvrcUU=";
     };
 
     patches = [
