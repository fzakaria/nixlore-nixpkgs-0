From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greenback: 1.2.1 -> 1.3.0
Date: Sat, 21 Feb 2026 01:52:29 +0000
Message-ID: <492639.patch.a9dbd3c80d22@nixpkgs.nixlore.dev>
In-Reply-To: <492639@nixpkgs.nixlore.dev>
References: <492639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492639/commits/a9dbd3c80d22a5110b1d5cd724202e427a39137b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greenback/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greenback/default.nix b/pkgs/development/python-modules/greenback/default.nix
index fcf90d4ce115..3cbf47a7a5a1 100644
--- a/pkgs/development/python-modules/greenback/default.nix
+++ b/pkgs/development/python-modules/greenback/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "greenback";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oremanj";
     repo = "greenback";
     tag = "v${version}";
-    hash = "sha256-u7kihdE5EH3Xbq4dQGY4ojiootjw3muYnoI7d2MrMkE=";
+    hash = "sha256-YAQEG3Lnyy9O+d58zZatDOeF+rxk34VqJ09XikqTyQk=";
   };
 
   build-system = [
