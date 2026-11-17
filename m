From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.webob: 1.8.10 -> 1.8.11
Date: Tue, 17 Nov 2026 09:42:22 +0000
Message-ID: <589427.patch.ec13d6fbdf68@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/ec13d6fbdf68e6af7ba4ad30f8cac5811553a9a7
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Pylons/webob/compare/1.8.10...1.8.11
---
 pkgs/development/python-modules/webob/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webob/default.nix b/pkgs/development/python-modules/webob/default.nix
index 5a28aec1cd17..225c0a7b211d 100644
--- a/pkgs/development/python-modules/webob/default.nix
+++ b/pkgs/development/python-modules/webob/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "webob";
-  version = "1.8.10";
+  version = "1.8.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Pylons";
     repo = "webob";
     tag = version;
-    hash = "sha256-r3fURb+Je/XevpeMGb/XEF2xjj1q172P4pTAbGkeloY=";
+    hash = "sha256-K/Szik724N7Ok4R1G0CxjVjjCooOcwyo3ONTabW3pA0=";
   };
 
   build-system = [ setuptools ];
