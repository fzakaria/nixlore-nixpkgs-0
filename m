From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] normcap: 0.5.9 -> 0.6.0
Date: Wed, 03 Sep 2025 12:43:46 +0000
Message-ID: <439842.patch.6ee84b9e303f@nixpkgs.nixlore.dev>
In-Reply-To: <439842@nixpkgs.nixlore.dev>
References: <439842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439842/commits/6ee84b9e303ffa3b5a7a9dc0fd1ece218ce05a8f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dynobo/normcap/releases/tag/v0.6.0
---
 pkgs/by-name/no/normcap/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index 2ea6ac1581f9..0a11ff68e06d 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -29,7 +29,7 @@ in
 
 ps.buildPythonApplication rec {
   pname = "normcap";
-  version = "0.5.9";
+  version = "0.6.0";
   format = "pyproject";
 
   disabled = ps.pythonOlder "3.9";
@@ -38,7 +38,7 @@ ps.buildPythonApplication rec {
     owner = "dynobo";
     repo = "normcap";
     tag = "v${version}";
-    hash = "sha256-K8BkPRHmcJSzYPxv49a1whKpe+StK7m0ea7t2YNUESw=";
+    hash = "sha256-jkaXwBpa09J6Q07vlnQW8TsUtpiYrPkfMspZI1TyE1g=";
   };
 
   pythonRemoveDeps = [
@@ -66,6 +66,7 @@ ps.buildPythonApplication rec {
     ps.pyside6
     ps.jeepney
     ps.toml
+    ps.zxing-cpp
   ];
 
   preFixup = ''
