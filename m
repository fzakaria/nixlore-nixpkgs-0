From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plyfile: set license
Date: Mon, 04 May 2026 11:34:12 +0000
Message-ID: <516468.patch.151df82a08a6@nixpkgs.nixlore.dev>
In-Reply-To: <516468@nixpkgs.nixlore.dev>
References: <516468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516468/commits/151df82a08a6fcd83da609e648c62e2880b02f95
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/dranjan/python-plyfile/blob/master/COPYING
---
 pkgs/development/python-modules/plyfile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/plyfile/default.nix b/pkgs/development/python-modules/plyfile/default.nix
index bbb85a47c044..37dc6e1ced94 100644
--- a/pkgs/development/python-modules/plyfile/default.nix
+++ b/pkgs/development/python-modules/plyfile/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchFromGitHub,
   buildPythonPackage,
 
@@ -36,5 +37,6 @@ buildPythonPackage (finalAttrs: {
     description = "NumPy-based text/binary PLY file reader/writer for Python";
     homepage = "https://github.com/dranjan/python-plyfile";
     maintainers = [ ];
+    license = lib.licenses.gpl3Only;
   };
 })
