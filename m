From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djangosaml2: 1.11.1-1 -> 1.11.1
Date: Mon, 25 Aug 2025 03:45:50 +0000
Message-ID: <436665.patch.4a63c98a5f8d@nixpkgs.nixlore.dev>
In-Reply-To: <436665@nixpkgs.nixlore.dev>
References: <436665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436665/commits/4a63c98a5f8d02e82f028d97a26bfaf8d81cd88f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djangosaml2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangosaml2/default.nix b/pkgs/development/python-modules/djangosaml2/default.nix
index 7d1c6d09e5f1..7d57295492a8 100644
--- a/pkgs/development/python-modules/djangosaml2/default.nix
+++ b/pkgs/development/python-modules/djangosaml2/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "djangosaml2";
-  version = "1.11.1-1";
+  version = "1.11.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "IdentityPython";
     repo = "djangosaml2";
     tag = "v${version}";
-    hash = "sha256-f7VgysfGpwt4opmXXaigRsOBS506XB/jZV1zRiYwZig=";
+    hash = "sha256-jsRP4kVpIyfdDLaQNJNou7e2bFhqIUlE/RzWWy7GmEc=";
   };
 
   build-system = [ setuptools ];
