From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.torch: remove BUILD_NAMEDTENSOR
Date: Sat, 12 Sep 2026 22:41:46 +0000
Message-ID: <562708.patch.99147e4116b8@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/99147e4116b8b51b3d9eafb6ecf0acd869508549
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been removed upstream.
---
 pkgs/development/python-modules/torch/source/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index ed5f458634f7..583b2050def8 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -443,8 +443,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   hardeningDisable = [ "fortify3" ];
 
   env = {
-    BUILD_NAMEDTENSOR = setBool true;
-
     # We only do an imports check, so do not build tests either.
     BUILD_TEST = setBool false;
 
