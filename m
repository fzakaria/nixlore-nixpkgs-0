From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-cpp-python: 0.3.37 -> 0.3.38
Date: Thu, 03 Dec 2026 02:36:02 +0000
Message-ID: <596891.patch.9336208711e4@nixpkgs.nixlore.dev>
In-Reply-To: <596891@nixpkgs.nixlore.dev>
References: <596891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596891/commits/9336208711e48a33813689e6ab4c400bdd591c33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f703b80aafcd8a228270be99e0006dffe8cb3d59)
---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index f9acaba16d0c..2a7cebc568c8 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -36,14 +36,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "llama-cpp-python";
-  version = "0.3.37";
+  version = "0.3.38";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abetlen";
     repo = "llama-cpp-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bc86MT/5fwpX/sSVyZ0oA0SMDEikvTCgacnj0Bm+UAE=";
+    hash = "sha256-XjJ+loqUxYi+v+TSKVA9s98wF8wiNWbJmGodzVMgLCo=";
     fetchSubmodules = true;
   };
 
