From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cs50: 9.4.0 -> 9.5.0
Date: Thu, 22 Jan 2026 14:42:56 +0000
Message-ID: <482701.patch.f45f484d5786@nixpkgs.nixlore.dev>
In-Reply-To: <482701@nixpkgs.nixlore.dev>
References: <482701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482701/commits/f45f484d578636a5a4ec3860368f053f281829e4
X-GitHub-Login: r-ryantm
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
