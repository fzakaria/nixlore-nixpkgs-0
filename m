From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/42] python3Packages.distutils_80: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:40 +0000
Message-ID: <597288.patch.68bbf9c83ad9@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/68bbf9c83ad96a727c2195adfb1d9b778e2db6c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48c9604681bff5b77665a5bbc37310d37ad76efe)
---
 pkgs/development/python-modules/distutils/80.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distutils/80.nix b/pkgs/development/python-modules/distutils/80.nix
index 8d9c304afded..d97cf9f977c5 100644
--- a/pkgs/development/python-modules/distutils/80.nix
+++ b/pkgs/development/python-modules/distutils/80.nix
@@ -12,7 +12,7 @@
   jaraco-envs,
   jaraco-path,
   jaraco-text,
-  libz,
+  zlib,
   more-itertools,
   packaging,
   path,
@@ -66,7 +66,7 @@ buildPythonPackage {
 
   checkInputs = [
     # https://github.com/pypa/distutils/blob/5ad8291ff2ad3e43583bc72a4c09299ca6134f09/distutils/tests/test_build_ext.py#L107
-    libz
+    zlib
   ];
 
   # jaraco-path depends ob pyobjc
