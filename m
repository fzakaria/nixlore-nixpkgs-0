From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] patool: refactor
Date: Tue, 14 Jul 2026 13:04:53 +0000
Message-ID: <541791.patch.e3eda6eed60c@nixpkgs.nixlore.dev>
In-Reply-To: <541791@nixpkgs.nixlore.dev>
References: <541791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541791/commits/e3eda6eed60c8aaaa92fba6d690bbc5dcfa67f0d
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
 
