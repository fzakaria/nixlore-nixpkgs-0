From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djoser: 2.3.1 -> 2.3.3
Date: Mon, 14 Jul 2025 17:12:53 +0000
Message-ID: <425145.patch.d33f086ed170@nixpkgs.nixlore.dev>
In-Reply-To: <425145@nixpkgs.nixlore.dev>
References: <425145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425145/commits/d33f086ed1707dd228402cb0eaa8938c1049cf8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djoser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/djoser/default.nix b/pkgs/development/python-modules/djoser/default.nix
index cffcd3376600..cad26f0dc57c 100644
--- a/pkgs/development/python-modules/djoser/default.nix
+++ b/pkgs/development/python-modules/djoser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "djoser";
-  version = "2.3.1";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sunscrapers";
     repo = "djoser";
     tag = version;
-    hash = "sha256-xPhf7FiJSq5bHfAU5RKbobgnsRh/6cLcXP6vfrLdzJA=";
+    hash = "sha256-RFOKEjAh5k/Bx7cj6ty2vQsW61lsXfJIJDOZeqL6iCE=";
   };
 
   build-system = [ poetry-core ];
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "djoser" ];
 
   meta = {
-    changelog = "https://github.com/sunscrapers/djoser/releases/tag/${version}";
+    changelog = "https://github.com/sunscrapers/djoser/releases/tag/${src.tag}";
     description = "REST implementation of Django authentication system";
     homepage = "https://github.com/sunscrapers/djoser";
     maintainers = with lib.maintainers; [ MostafaKhaled ];
