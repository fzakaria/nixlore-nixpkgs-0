From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.pandas: 3.0.3 -> 3.0.4
Date: Sun, 28 Jun 2026 12:23:08 +0000
Message-ID: <536281.patch.b9ec3822af77@nixpkgs.nixlore.dev>
In-Reply-To: <536281@nixpkgs.nixlore.dev>
References: <536281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536281/commits/b9ec3822af779f9bb6df21b40fe7d12ca8e5bd64
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes crash
---
 pkgs/development/python-modules/pandas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index e4b838dba6ba..a0519d35c2ab 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -63,7 +63,7 @@
 let
   pandas = buildPythonPackage rec {
     pname = "pandas";
-    version = "3.0.3";
+    version = "3.0.4";
     pyproject = true;
 
     src = fetchFromGitHub {
@@ -73,7 +73,7 @@ let
       postFetch = ''
         sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${src.tag})"/' $out/pandas/_version.py
       '';
-      hash = "sha256-G+pWdmft/kcxv97ySa+0ZFEgvMKuNaK33DseZQ8R1z8=";
+      hash = "sha256-cPnvBVs5xXjbRoj6KU/KeNn+To9oue7H0OBaJ2JdJG4=";
     };
 
     # A NOTE regarding the Numpy version relaxing: Both Numpy versions 1.x &
