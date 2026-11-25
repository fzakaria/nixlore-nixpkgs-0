From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nbdev: 3.3.28 -> 3.3.31
Date: Wed, 25 Nov 2026 14:41:10 +0000
Message-ID: <593106.patch.dd1a667afbd9@nixpkgs.nixlore.dev>
In-Reply-To: <593106@nixpkgs.nixlore.dev>
References: <593106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593106/commits/dd1a667afbd9fc8cd8082cfce8189d87cf33899c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbdev/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbdev/default.nix b/pkgs/development/python-modules/nbdev/default.nix
index 7868d2de298f..5a4844596bc2 100644
--- a/pkgs/development/python-modules/nbdev/default.nix
+++ b/pkgs/development/python-modules/nbdev/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nbdev";
-  version = "3.3.28";
+  version = "3.3.31";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-IH/PHOQxymnSiphHOt9ZPuAyotqiH40HULmvU/Gk7AQ=";
+    hash = "sha256-4VJoP9RJHZ5IFmbxUEACJba4Gv8suNybRnNLOXvqFwU=";
   };
 
   pythonRelaxDeps = [
