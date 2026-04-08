From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] route-graph: update URLs
Date: Wed, 08 Apr 2026 20:19:11 +0000
Message-ID: <508060.patch.d3198170244f@nixpkgs.nixlore.dev>
In-Reply-To: <508060@nixpkgs.nixlore.dev>
References: <508060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508060/commits/d3198170244fee953e4fe65999921b801e929f71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/route-graph/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ro/route-graph/package.nix b/pkgs/by-name/ro/route-graph/package.nix
index 8402524ec9c0..91fd936626d0 100644
--- a/pkgs/by-name/ro/route-graph/package.nix
+++ b/pkgs/by-name/ro/route-graph/package.nix
@@ -11,7 +11,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "audiusGmbH";
+    owner = "audius";
     repo = "route-graph";
     tag = finalAttrs.version;
     hash = "sha256-NxATrPx1JzEripu4x2UkFSAgrJUYQ7P7U2C6EmNuY5g=";
@@ -22,9 +22,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "typing-extensions"
   ];
 
-  build-system = with python3.pkgs; [
-    poetry-core
-  ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
   propagatedBuildInputs = [
     graphviz
@@ -38,14 +36,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "route_graph"
-  ];
+  pythonImportsCheck = [ "route_graph" ];
 
   meta = {
     description = "CLI tool for creating graphs of routes";
-    homepage = "https://github.com/audiusGmbH/route-graph";
-    changelog = "https://github.com/audiusGmbH/route-graph/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/audius/route-graph";
+    changelog = "https://github.com/audius/route-graph/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "route-graph";
