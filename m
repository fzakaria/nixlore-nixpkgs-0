From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyprecice: fix versioning
Date: Tue, 01 Sep 2026 05:02:16 +0000
Message-ID: <558673.patch.8ff4d69dc3e6@nixpkgs.nixlore.dev>
In-Reply-To: <558673@nixpkgs.nixlore.dev>
References: <558673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558673/commits/8ff4d69dc3e6f41e050619c705791d3567a43307
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprecice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
index 135af007cd07..20c1c59aaf1a 100644
--- a/pkgs/development/python-modules/pyprecice/default.nix
+++ b/pkgs/development/python-modules/pyprecice/default.nix
@@ -6,6 +6,7 @@
   # build-system
   cython,
   pkgconfig,
+  pyprojectVersionPatchHook,
   setuptools,
   setuptools-git-versioning,
 
@@ -30,6 +31,7 @@ buildPythonPackage rec {
   build-system = [
     cython
     pkgconfig
+    pyprojectVersionPatchHook
     setuptools
     setuptools-git-versioning
   ];
