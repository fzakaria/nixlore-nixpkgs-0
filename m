From: "Richard J. Acton" <richardjacton@richardjacton.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.globus-sdk: 3.62.0 -> 3.63.0
Date: Fri, 19 Sep 2025 07:08:26 +0000
Message-ID: <444243.patch.2a5bd6c3b8bc@nixpkgs.nixlore.dev>
In-Reply-To: <444243@nixpkgs.nixlore.dev>
References: <444243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444243/commits/2a5bd6c3b8bc5dea7006f694c2380da49469dd13
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/globus-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/globus-sdk/default.nix b/pkgs/development/python-modules/globus-sdk/default.nix
index f63db1ad80ce..0693b3cab7bf 100644
--- a/pkgs/development/python-modules/globus-sdk/default.nix
+++ b/pkgs/development/python-modules/globus-sdk/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "globus-sdk";
-  version = "3.62.0";
+  version = "3.63.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "globus";
     repo = "globus-sdk-python";
     tag = version;
-    hash = "sha256-uvvv96ztvzCmXx63brvnoKcfXUsDgZA9cNeCB7jdawQ=";
+    hash = "sha256-ucVDjOV1NmHguwXSWbomNz9gjrxpeGmoZqF/Je6BL/4=";
   };
 
   build-system = [ setuptools ];
