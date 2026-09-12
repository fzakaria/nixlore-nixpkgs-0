From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.torch: remove buildDocs
Date: Sat, 12 Sep 2026 22:41:45 +0000
Message-ID: <562708.patch.a21016434280@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/a21016434280296aebfe2fae925b770509726640
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been removed from upstream.
---
 pkgs/development/python-modules/torch/source/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 13a39f523951..ed5f458634f7 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -29,7 +29,6 @@
   withTensorboard ? false,
   MPISupport ? false,
   mpi,
-  buildDocs ? false,
   targetPackages,
 
   # tests.cudaAvailable:
@@ -445,7 +444,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   env = {
     BUILD_NAMEDTENSOR = setBool true;
-    BUILD_DOCS = setBool buildDocs;
 
     # We only do an imports check, so do not build tests either.
     BUILD_TEST = setBool false;
