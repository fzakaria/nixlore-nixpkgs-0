From: "Jade Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mlxtend: enable upstream fixed tests
Date: Sun, 27 Sep 2026 20:02:51 +0000
Message-ID: <567618.patch.2315203be465@nixpkgs.nixlore.dev>
In-Reply-To: <567618@nixpkgs.nixlore.dev>
References: <567618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567618/commits/2315203be4657c135a6b423e46d742b0746b409c
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlxtend/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
index 358d3598d20e..0096b7df67dd 100644
--- a/pkgs/development/python-modules/mlxtend/default.nix
+++ b/pkgs/development/python-modules/mlxtend/default.nix
@@ -44,14 +44,6 @@ buildPythonPackage rec {
     "test_invalid_labels_1"
     "test_default"
     "test_nullability"
-    # see upstream issue https://github.com/rasbt/mlxtend/issues/1161
-    # skip the "TypeError: only 0-dimensional arrays can be converted to Python scalars" failures in test_perceptron
-    "test_standardized_iris_data"
-    "test_progress_1"
-    "test_progress_2"
-    "test_progress_3"
-    "test_score_function"
-    "test_nonstandardized_iris_data"
   ];
 
   disabledTestPaths = [
