From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xapp: 3.0.3 -> 3.0.4
Date: Mon, 09 Nov 2026 18:35:44 +0000
Message-ID: <585620.patch.b3ef32b8d3f0@nixpkgs.nixlore.dev>
In-Reply-To: <585620@nixpkgs.nixlore.dev>
References: <585620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585620/commits/b3ef32b8d3f04e12ebaf99addc2f3e826ce5261f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
index fdd0418f8c58..44b8a00cf14f 100644
--- a/pkgs/development/python-modules/python-xapp/default.nix
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-xapp";
-  version = "3.0.3";
+  version = "3.0.4";
 
   pyproject = false;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "linuxmint";
     repo = "python-xapp";
     rev = version;
-    hash = "sha256-KJ5mzilUg//FvwyhTHjzaUI3661RhN74r5qDIzdDOl8=";
+    hash = "sha256-sDK2ytQfJA3fCBrmf/WNI3jJqg1n0+EeQEJ7YEumf8Q=";
   };
 
   nativeBuildInputs = [
