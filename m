From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oci: 2.165.1 -> 2.168.1
Date: Sat, 11 Oct 2025 20:56:32 +0000
Message-ID: <451122.patch.cd143cffa9a0@nixpkgs.nixlore.dev>
In-Reply-To: <451122@nixpkgs.nixlore.dev>
References: <451122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451122/commits/cd143cffa9a004321a881f4a4175c37a56f3d305
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 9b06a7f458b0..76ed4bd580d7 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.165.1";
+  version = "2.168.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-python-sdk";
     tag = "v${version}";
-    hash = "sha256-pF3+0Hogk4FmPOp20ROVb3304+mGs0iUYeiNkszCGPY=";
+    hash = "sha256-pPklkIw+hXElFZ8xvyo3j0gqZmLny0eMq0r5f3uufoY=";
   };
 
   pythonRelaxDeps = [
