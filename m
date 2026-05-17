From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.cu2qu: pin to setuptools_80
Date: Sun, 17 May 2026 21:11:37 +0000
Message-ID: <521373.patch.b9c3d1c0ffa8@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/b9c3d1c0ffa85fcaa1b757685771d92f8ba6425e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cu2qu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cu2qu/default.nix b/pkgs/development/python-modules/cu2qu/default.nix
index 1e913c4f4aca..aa76138d3e46 100644
--- a/pkgs/development/python-modules/cu2qu/default.nix
+++ b/pkgs/development/python-modules/cu2qu/default.nix
@@ -6,7 +6,7 @@
   # build
   cython,
   setuptools-scm,
-  setuptools,
+  setuptools_80,
 
   # propagates
   defcon,
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cython
-    setuptools
+    setuptools_80
     setuptools-scm
   ];
 
