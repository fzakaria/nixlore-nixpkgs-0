From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.typecode: fix tests
Date: Thu, 05 Nov 2026 14:02:08 +0000
Message-ID: <583622.patch.23e7ae308cc7@nixpkgs.nixlore.dev>
In-Reply-To: <583622@nixpkgs.nixlore.dev>
References: <583622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583622/commits/23e7ae308cc78d22c40cdb9858ad276b40a9b19a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 06a7eed8eefa094875bb9d7ea1fb545ca7ff2de9)
---
 pkgs/development/python-modules/typecode/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/typecode/default.nix b/pkgs/development/python-modules/typecode/default.nix
index e0d3b1e0f85e..bb5cd4e63a90 100644
--- a/pkgs/development/python-modules/typecode/default.nix
+++ b/pkgs/development/python-modules/typecode/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage (finalAttrs: {
 
     # fails due to change in file (libmagic) 5.45
     "test_media_image_img"
+    # fails due to change in file (libmagic) 5.48
+    "test_archive_squashfs_lzo"
+    "test_archive_squashfs_xz"
   ];
 
   pythonImportsCheck = [ "typecode" ];
