From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.datatypes: 1.5.0 -> 1.6.0
Date: Wed, 28 Oct 2026 10:49:53 +0000
Message-ID: <580000.patch.6a3b26212123@nixpkgs.nixlore.dev>
In-Reply-To: <580000@nixpkgs.nixlore.dev>
References: <580000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580000/commits/6a3b2621212391a72ea19e73d08234db75bda32b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/datatypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/datatypes/default.nix b/pkgs/development/octave-modules/datatypes/default.nix
index 230840c48013..0c55d0a09dbb 100644
--- a/pkgs/development/octave-modules/datatypes/default.nix
+++ b/pkgs/development/octave-modules/datatypes/default.nix
@@ -10,13 +10,13 @@
 
 buildOctavePackage rec {
   pname = "datatypes";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "pr0m1th3as";
     repo = "datatypes";
     tag = "release-${version}";
-    hash = "sha256-pjGJkcZg3m3UzoAexw4yw7ztZR/shT/W2Q1zfj+le0E=";
+    hash = "sha256-TqGn8fOS/n3/MyusX6N7zU3R9GkPocf3IJs7yzCjFok=";
   };
 
   nativeOctavePkgTestInputs = [
