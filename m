From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sat: 1.9.dev7 -> 1.9.dev15
Date: Fri, 14 Aug 2026 11:46:15 +0000
Message-ID: <552630.patch.1af3c0f85faa@nixpkgs.nixlore.dev>
In-Reply-To: <552630@nixpkgs.nixlore.dev>
References: <552630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552630/commits/1af3c0f85faa5122ceadf9ca5652c57bfec50d2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index cbe768f894ab..f1aeef43c62c 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -20,7 +20,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "python-sat";
-  version = "1.9.dev7";
+  version = "1.9.dev15";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "python_sat";
-    hash = "sha256-UG+o4M/6j8AIMSjVeR9rjruaOkK7+Te6oMgKvVwaPDA=";
+    hash = "sha256-WipYAiJIziz5OVtWBoUYXkdzxFKinrCuhmLWdhEzbNM=";
   };
 
   # The kissat source archive is not included in the repo and pysat attempts to
