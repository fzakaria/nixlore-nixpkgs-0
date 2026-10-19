From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-izone: 1.3.10 -> 1.3.11
Date: Mon, 19 Oct 2026 01:44:27 +0000
Message-ID: <575817.patch.64eaa1fe6264@nixpkgs.nixlore.dev>
In-Reply-To: <575817@nixpkgs.nixlore.dev>
References: <575817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575817/commits/64eaa1fe62643f1a2317ebf7f25cc8ed0416c1a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-izone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-izone/default.nix b/pkgs/development/python-modules/python-izone/default.nix
index 02b1ea48a590..61e364d95f08 100644
--- a/pkgs/development/python-modules/python-izone/default.nix
+++ b/pkgs/development/python-modules/python-izone/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "python-izone";
-  version = "1.3.10";
+  version = "1.3.11";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "Swamp-Ig";
     repo = "pizone";
     tag = "v${version}";
-    hash = "sha256-X5yH3mzevCq4hO1IikfcvXmk9rTfL3jiMaf7mACZ+k0=";
+    hash = "sha256-I6lenTAcGWwE6CJ7vCfEL5VdIa1VMwIYOSoe5K9vtAg=";
   };
 
   build-system = [
