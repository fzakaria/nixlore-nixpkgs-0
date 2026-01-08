From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flit-gettext: 1.0.1 -> 1.0.2
Date: Thu, 08 Jan 2026 01:31:19 +0000
Message-ID: <477927.patch.830548f4c3e2@nixpkgs.nixlore.dev>
In-Reply-To: <477927@nixpkgs.nixlore.dev>
References: <477927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477927/commits/830548f4c3e2cc379fbab1b3fa72f441e099989c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/codingjoe/flit-gettext/compare/1.0.1...1.0.2
---
 pkgs/development/python-modules/flit-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flit-gettext/default.nix b/pkgs/development/python-modules/flit-gettext/default.nix
index 819cefbe437c..f3d7d110623e 100644
--- a/pkgs/development/python-modules/flit-gettext/default.nix
+++ b/pkgs/development/python-modules/flit-gettext/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "flit-gettext";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "flit-gettext";
     rev = version;
-    hash = "sha256-rrGRkZ7GeFdDZ7m1oLq/7nEjx6NY2+YWvLrtfRr4+Jw=";
+    hash = "sha256-rCIMwAiXXCJ+PH26/hoPWsuKd68crWStBErAOh9wzUg=";
   };
 
   patches = [
