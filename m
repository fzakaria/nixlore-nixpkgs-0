From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpiozero: 2.0.1 -> 2.0.1.post2
Date: Sat, 25 Jul 2026 21:19:37 +0000
Message-ID: <545761.patch.02723ee2126d@nixpkgs.nixlore.dev>
In-Reply-To: <545761@nixpkgs.nixlore.dev>
References: <545761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545761/commits/02723ee2126d861efbb4e82b1210e19fe3f1c14d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gpiozero/gpiozero/blob/v2.0.1.post2/docs/changelog.rst
---
 pkgs/development/python-modules/gpiozero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gpiozero/default.nix b/pkgs/development/python-modules/gpiozero/default.nix
index 9005f3b1a784..e267399e9441 100644
--- a/pkgs/development/python-modules/gpiozero/default.nix
+++ b/pkgs/development/python-modules/gpiozero/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "gpiozero";
-  version = "2.0.1";
+  version = "2.0.1.post2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gpiozero";
     repo = "gpiozero";
     tag = "v${version}";
-    hash = "sha256-ifdCFcMH6SrhKQK/TJJ5lJafSfAUzd6ZT5ANUzJGwxI=";
+    hash = "sha256-wrAT3jr+oKBGYSOvqtOKCIGElD8PF+i8LdJh4e60k8o=";
   };
 
   outputs = [
