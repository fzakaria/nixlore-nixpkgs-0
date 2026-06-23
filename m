From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marimo: 0.23.6 -> 0.23.10
Date: Tue, 23 Jun 2026 19:39:40 +0000
Message-ID: <534717.patch.1dbeae0ebc7f@nixpkgs.nixlore.dev>
In-Reply-To: <534717@nixpkgs.nixlore.dev>
References: <534717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534717/commits/1dbeae0ebc7f4ab77f48bfd6893e257b45b063b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/marimo-team/marimo/releases/tag/0.23.10
(cherry picked from commit 5400fcaa10750b0e97dded6561ee926542fca6de)
---
 pkgs/development/python-modules/marimo/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 19d474d37815..735bc28a10ce 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -19,9 +19,9 @@
   psutil,
   pygments,
   pymdown-extensions,
+  python-multipart,
   pyyaml,
   pyzmq,
-  ruff,
   starlette,
   tomlkit,
   uvicorn,
@@ -32,13 +32,13 @@
 }:
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.23.6";
+  version = "0.23.10";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-1jru7h6ep8rHm/JTDaupFRmRU9zk0Vb63nVGR0Z508o=";
+    hash = "sha256-7XQ0NGLIhDbugeSM97f1zA8FyrJ/1lAnl8Zb1DtTvEA=";
   };
 
   build-system = [ uv-build ];
@@ -58,9 +58,9 @@ buildPythonPackage rec {
     psutil
     pygments
     pymdown-extensions
+    python-multipart
     pyyaml
     pyzmq
-    ruff
     starlette
     tomlkit
     uvicorn
