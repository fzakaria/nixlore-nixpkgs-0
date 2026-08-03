From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.plyfile: add missing meta attributes
Date: Mon, 03 Aug 2026 14:17:31 +0000
Message-ID: <548835.patch.5290ec24e36b@nixpkgs.nixlore.dev>
In-Reply-To: <548835@nixpkgs.nixlore.dev>
References: <548835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548835/commits/5290ec24e36b6b0f7a46e95057350858b912c20d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plyfile/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/plyfile/default.nix b/pkgs/development/python-modules/plyfile/default.nix
index a648e5bdc793..bd8505eeddfd 100644
--- a/pkgs/development/python-modules/plyfile/default.nix
+++ b/pkgs/development/python-modules/plyfile/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchFromGitHub,
   buildPythonPackage,
 
@@ -35,6 +36,8 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "NumPy-based text/binary PLY file reader/writer for Python";
     homepage = "https://github.com/dranjan/python-plyfile";
+    changelog = "https://github.com/dranjan/python-plyfile/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
 })
