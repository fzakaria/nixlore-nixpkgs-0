From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.manim: 0.22.0 -> 0.22.1
Date: Wed, 28 Oct 2026 19:06:55 +0000
Message-ID: <580193.patch.4057715508c7@nixpkgs.nixlore.dev>
In-Reply-To: <580193@nixpkgs.nixlore.dev>
References: <580193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580193/commits/4057715508c7ef98a15d3c3ba5b0cbc910f7ec86
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manim/default.nix       | 4 ++--
 pkgs/development/python-modules/manim/failing_tests.nix | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index 2cc8290f6810..73bbde536b6a 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -189,7 +189,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "manim";
-  version = "0.22.0";
+  version = "0.22.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -197,7 +197,7 @@ buildPythonPackage (finalAttrs: {
     owner = "ManimCommunity";
     repo = "manim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/CGwhRef6e+BRcodoXd95GwjaPtfC4nM1xvhiz95fNc=";
+    hash = "sha256-qeI2lUsRQ8Fzfa1q4qAfOynUC5vPMcr0U9txJicqsnY=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/manim/failing_tests.nix b/pkgs/development/python-modules/manim/failing_tests.nix
index ee8006c9f4d9..57007fa4aad9 100644
--- a/pkgs/development/python-modules/manim/failing_tests.nix
+++ b/pkgs/development/python-modules/manim/failing_tests.nix
@@ -60,6 +60,8 @@
   "test_opengl_png_sequence_images_are_zero_padded"
   "test_images_are_created_when_png_sequence_format_set_for_opengl"
   "test_explicit_video_output_for_static_scene_fails"
+  "test_opengl_image_mobject_from_file"
+  "test_opengl_image_mobject_from_array"
 
   # reason for failure: tests try to reach network
   "test_logging_to_file"
