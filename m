From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typecode: fix tests
Date: Fri, 23 Oct 2026 10:04:00 +0000
Message-ID: <577741.patch.06a7eed8eefa@nixpkgs.nixlore.dev>
In-Reply-To: <577741@nixpkgs.nixlore.dev>
References: <577741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577741/commits/06a7eed8eefa094875bb9d7ea1fb545ca7ff2de9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
