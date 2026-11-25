From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cython: 3.3.1 -> 3.3.2
Date: Wed, 25 Nov 2026 17:42:24 +0000
Message-ID: <593178.patch.635528e5b6ca@nixpkgs.nixlore.dev>
In-Reply-To: <593178@nixpkgs.nixlore.dev>
References: <593178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593178/commits/635528e5b6caf62eb999d5653f274db85bf5e8c3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cython/cython/compare/3.3.1...3.3.2-1

Changelog: https://github.com/cython/cython/blob/3.3.2-1/CHANGES.rst
---
 pkgs/development/python-modules/cython/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 41e5c0b8606e..500450135316 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cython";
-  version = "3.3.1";
+  version = "3.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cython";
     repo = "cython";
-    tag = finalAttrs.version;
-    hash = "sha256-NuSEJSGfa287DLJZs5wxfe7oh/Pii5rMF1F1wWle0Ck=";
+    tag = "${finalAttrs.version}-1";
+    hash = "sha256-+27CYKdXCg8Jr3isyOV3AQxuiOu1L1/Su1Za5q6TcQw=";
   };
 
   build-system = [
