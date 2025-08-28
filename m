From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dicom2nifti: 2.5.1 -> 2.6.2
Date: Thu, 28 Aug 2025 19:25:21 +0000
Message-ID: <437999.patch.a0da759b00dd@nixpkgs.nixlore.dev>
In-Reply-To: <437999@nixpkgs.nixlore.dev>
References: <437999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437999/commits/a0da759b00dde25a6bfb17d2cb7568dac963da91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dicom2nifti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
index 7d73fbebd6cf..034aed37401c 100644
--- a/pkgs/development/python-modules/dicom2nifti/default.nix
+++ b/pkgs/development/python-modules/dicom2nifti/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "dicom2nifti";
-  version = "2.5.1";
+  version = "2.6.2";
   pyproject = true;
 
   # no tests in PyPI dist
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "icometrix";
     repo = "dicom2nifti";
     tag = version;
-    hash = "sha256-lPaBKqYO8B138fCgeKH6vpwGQhN3JCOnDj5PgaYfRPA=";
+    hash = "sha256-VS1ad7sAgVWkFkTPLxzloj0dvweW5wqBlQpFqD9uZLs=";
   };
 
   postPatch = ''
