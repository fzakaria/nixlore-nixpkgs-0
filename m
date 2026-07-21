From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patool: refactor
Date: Tue, 21 Jul 2026 01:35:05 +0000
Message-ID: <544037.patch.bd8965bbb2f9@nixpkgs.nixlore.dev>
In-Reply-To: <544037@nixpkgs.nixlore.dev>
References: <544037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544037/commits/bd8965bbb2f9ff92fa6077f2a8c78498e1936d10
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patool/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
index 72015ea22c5d..530bcae60427 100644
--- a/pkgs/development/python-modules/patool/default.nix
+++ b/pkgs/development/python-modules/patool/default.nix
@@ -77,6 +77,18 @@ buildPythonPackage rec {
     "test_7z_file"
     "test_7za_file"
     "test_p7azip"
+    "test_py_tarfile_bz2"
+    "test_py_tarfile_bz2_file"
+    "test_tar_bz2"
+    "test_tar_bz2_file"
+    "test_tar_lzip"
+    "test_tar_lzma"
+    "test_tar_xz"
+    "test_tar_xz_file"
+    "test_tar_lzma"
+    "test_tar_xz"
+    "test_mime_file"
+    "test_mime_file_bzip"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ "test_ar" ];
 
