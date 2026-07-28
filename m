From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpiozero: 2.0.1.post2 -> 2.0.1.post3
Date: Tue, 28 Jul 2026 09:39:50 +0000
Message-ID: <546605.patch.ef501c1fd777@nixpkgs.nixlore.dev>
In-Reply-To: <546605@nixpkgs.nixlore.dev>
References: <546605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546605/commits/ef501c1fd7779ff080f8bb97b7d285159588511b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpiozero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gpiozero/default.nix b/pkgs/development/python-modules/gpiozero/default.nix
index e267399e9441..4e4b798deef9 100644
--- a/pkgs/development/python-modules/gpiozero/default.nix
+++ b/pkgs/development/python-modules/gpiozero/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "gpiozero";
-  version = "2.0.1.post2";
+  version = "2.0.1.post3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gpiozero";
     repo = "gpiozero";
     tag = "v${version}";
-    hash = "sha256-wrAT3jr+oKBGYSOvqtOKCIGElD8PF+i8LdJh4e60k8o=";
+    hash = "sha256-8NSGR+GLnf+7F9iu0XVK/yVYVw8L9b73FIs07OSvMj4=";
   };
 
   outputs = [
