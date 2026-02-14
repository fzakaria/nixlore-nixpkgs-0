From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.sse-starlette: 3.0.3 -> 3.2.0
Date: Sat, 14 Feb 2026 19:07:43 +0000
Message-ID: <490477.patch.5648e693beeb@nixpkgs.nixlore.dev>
In-Reply-To: <490477@nixpkgs.nixlore.dev>
References: <490477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490477/commits/5648e693beeb047806728384a5a4f2f734d91ceb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sysid/sse-starlette/blob/v3.2.0/CHANGELOG.md

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/sse-starlette/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sse-starlette/default.nix b/pkgs/development/python-modules/sse-starlette/default.nix
index 8a2882414cae..745ec3a2ce79 100644
--- a/pkgs/development/python-modules/sse-starlette/default.nix
+++ b/pkgs/development/python-modules/sse-starlette/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "sse-starlette";
-  version = "3.0.3";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sysid";
     repo = "sse-starlette";
     tag = "v${version}";
-    hash = "sha256-2QCagK4OIVJJ54uedJFVjcGyRo2j1415iNjDIa67/mo=";
+    hash = "sha256-SqYLwbl+AyeqgYIwAd/Z39BSPXaYSXMnM6DAGUv3vQ8=";
   };
 
   build-system = [ setuptools ];
