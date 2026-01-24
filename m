From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.cs50: 9.4.0 -> 9.5.0
Date: Sat, 24 Jan 2026 03:50:14 +0000
Message-ID: <483261.patch.f45f484d5786@nixpkgs.nixlore.dev>
In-Reply-To: <483261@nixpkgs.nixlore.dev>
References: <483261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483261/commits/f45f484d578636a5a4ec3860368f053f281829e4
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cs50/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cs50/default.nix b/pkgs/development/python-modules/cs50/default.nix
index 9159e9707599..449526b9b4a5 100644
--- a/pkgs/development/python-modules/cs50/default.nix
+++ b/pkgs/development/python-modules/cs50/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "cs50";
-  version = "9.4.0";
+  version = "9.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "python-cs50";
     tag = "v${version}";
-    hash = "sha256-g7ws5ikzLt2ciS0QTPTJDRAqePyYPDCYIpJuwnWHJNQ=";
+    hash = "sha256-jJji5EyvKfJ9vkzETsh0CJ9WIi7hWF2amHrOvf4/JbI=";
   };
 
   build-system = [
