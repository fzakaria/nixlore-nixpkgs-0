From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.debtcollector: 3.0.0 -> 3.1.0
Date: Fri, 28 Aug 2026 20:40:33 +0000
Message-ID: <557502.patch.4eef7f3b5725@nixpkgs.nixlore.dev>
In-Reply-To: <557502@nixpkgs.nixlore.dev>
References: <557502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557502/commits/4eef7f3b5725c4c74cc65af401a586a3b1f829ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debtcollector/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
index 250805c7bfbe..bdf9049c95e3 100644
--- a/pkgs/development/python-modules/debtcollector/default.nix
+++ b/pkgs/development/python-modules/debtcollector/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   openstackdocstheme,
   pbr,
-  six,
   setuptools,
   sphinxHook,
   wrapt,
@@ -13,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "debtcollector";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KokX0lsOHx0NNl08HG7Px6UiselxbooaSpFRJvfM6m8=";
+    hash = "sha256-J4pFYIzxbnnArhCFHYaRhca3j4ZhDfjyekUaGMH+xzI=";
   };
 
   build-system = [
@@ -31,7 +30,6 @@ buildPythonPackage rec {
   sphinxBuilders = [ "man" ];
 
   dependencies = [
-    six
     wrapt
   ];
 
