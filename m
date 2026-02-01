From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.lm-eval: use setuptools instead of -scm
Date: Sun, 01 Feb 2026 01:50:03 +0000
Message-ID: <485805.patch.cc2e4e15b694@nixpkgs.nixlore.dev>
In-Reply-To: <485805@nixpkgs.nixlore.dev>
References: <485805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485805/commits/cc2e4e15b69422b527693d9d3f4becdcd98477b2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lm-eval/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
index 872148fed82e..c1befc184c8d 100644
--- a/pkgs/development/python-modules/lm-eval/default.nix
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools-scm,
+  setuptools,
 
   # dependencies
   accelerate,
@@ -65,7 +65,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   build-system = [
-    setuptools-scm
+    setuptools
   ];
 
   dependencies = [
