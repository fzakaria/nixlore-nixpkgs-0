From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llvmlite: 0.45.0 -> 0.46.0
Date: Fri, 09 Jan 2026 09:11:20 +0000
Message-ID: <478340.patch.4d10fadf1372@nixpkgs.nixlore.dev>
In-Reply-To: <478340@nixpkgs.nixlore.dev>
References: <478340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478340/commits/4d10fadf1372571963f8eda62fd40fbcec679422
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/llvmlite/compare/v0.45.0...v0.46.0

Changelog: https://github.com/numba/llvmlite/blob/v0.46.0/CHANGE_LOG
(cherry picked from commit 5c031b23fd9524a536a8b3480133f215dde42802)
---
 pkgs/development/python-modules/llvmlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
index 18a36351c067..383346cbf058 100644
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -26,7 +26,7 @@ in
 
 buildPythonPackage rec {
   pname = "llvmlite";
-  version = "0.45.0";
+  version = "0.46.0";
   pyproject = true;
 
   disabled = isPyPy || pythonAtLeast "3.14";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "numba";
     repo = "llvmlite";
     tag = "v${version}";
-    hash = "sha256-xONYpDGsx6lhbAjAqwFx5Vo3PxeFsblhZxkxTSjMWOE=";
+    hash = "sha256-mQFNfcOLmFYvYQGcgLi7G6iJDoTCm7hJfPh5hH9jPGc=";
   };
 
   build-system = [ setuptools ];
