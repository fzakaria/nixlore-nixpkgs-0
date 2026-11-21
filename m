From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tensorflow-datasets: enable checks that require pretty-midi
Date: Sat, 21 Nov 2026 12:43:14 +0000
Message-ID: <591270.patch.aefa7bf24cd5@nixpkgs.nixlore.dev>
In-Reply-To: <591270@nixpkgs.nixlore.dev>
References: <591270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591270/commits/aefa7bf24cd5c041b41178b59d81aed8c8a97065
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-datasets/default.nix          | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index 26080a762b8f..b356f384c431 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -50,6 +50,7 @@
   opencv4,
   pandas,
   pillow,
+  pretty-midi,
   pycocotools,
   pydub,
   pytest-xdist,
@@ -140,6 +141,7 @@ buildPythonPackage (finalAttrs: {
     opencv4
     pandas
     pillow
+    pretty-midi
     pycocotools
     pydub
     pytest-xdist
@@ -172,10 +174,6 @@ buildPythonPackage (finalAttrs: {
     "tensorflow_datasets/scripts/cli/build_test.py"
     "tensorflow_datasets/datasets/imagenet2012_corrupted/imagenet2012_corrupted_dataset_builder_test.py"
 
-    # Requires `pretty_midi` which is not packaged in `nixpkgs`.
-    "tensorflow_datasets/audio/groove.py"
-    "tensorflow_datasets/datasets/groove/groove_dataset_builder_test.py"
-
     # Requires `crepe` which is not packaged in `nixpkgs`.
     "tensorflow_datasets/audio/nsynth.py"
     "tensorflow_datasets/datasets/nsynth/nsynth_dataset_builder_test.py"
