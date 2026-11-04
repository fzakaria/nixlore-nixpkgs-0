From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.findpython: 0.8.0 -> 0.9.0
Date: Wed, 04 Nov 2026 01:31:53 +0000
Message-ID: <582946.patch.3c8ff2991672@nixpkgs.nixlore.dev>
In-Reply-To: <582946@nixpkgs.nixlore.dev>
References: <582946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582946/commits/3c8ff299167207bada5e58b96846ded962d9e81a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/findpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/findpython/default.nix b/pkgs/development/python-modules/findpython/default.nix
index 3f34cda59a54..884bec121bdd 100644
--- a/pkgs/development/python-modules/findpython/default.nix
+++ b/pkgs/development/python-modules/findpython/default.nix
@@ -16,7 +16,7 @@
 
 let
   pname = "findpython";
-  version = "0.8.0";
+  version = "0.9.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -24,7 +24,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-U7MiZIdN+lmQvQnXF4GThtjbMUnYn+IPiP4QeN4oa64=";
+    hash = "sha256-SXxrXrE3NL4lQt+2qTJnlGM5YBy8LxE4yM1NQDEf7+U=";
   };
 
   build-system = [ pdm-backend ];
