From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.av: use default cython
Date: Sun, 11 Oct 2026 19:39:51 +0000
Message-ID: <572930.patch.c8d68ef2c7f6@nixpkgs.nixlore.dev>
In-Reply-To: <572930@nixpkgs.nixlore.dev>
References: <572930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572930/commits/c8d68ef2c7f608b06bce8dfe7b5060b8cfd86110
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/av/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index 55da8d035731..ed146e326bd8 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  cython_3_3,
+  cython,
   setuptools,
 
   # nativeBuildInputs
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   build-system = [
-    cython_3_3
+    cython
     setuptools
   ];
 
