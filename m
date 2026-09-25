From: "LCS-Dev" <xtremexspc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbqn: 0.11.0 -> 0.12.0
Date: Fri, 25 Sep 2026 21:14:10 +0000
Message-ID: <566959.patch.95cf472d5bef@nixpkgs.nixlore.dev>
In-Reply-To: <566959@nixpkgs.nixlore.dev>
References: <566959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566959/commits/95cf472d5bef2e3c6ec16b198884c2c740170078
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Singeli moves to 5187ed3, the commit that CBQN v0.12.0 pins as its
build/singeliSubmodule. The bytecode and replxx pins are unchanged
upstream, so those sources stay as they are.

Changes: https://github.com/dzaima/CBQN/compare/v0.11.0...v0.12.0

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/interpreters/bqn/cbqn/sources.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/sources.nix b/pkgs/development/interpreters/bqn/cbqn/sources.nix
index 605837c4d735..2ef5a4078683 100644
--- a/pkgs/development/interpreters/bqn/cbqn/sources.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/sources.nix
@@ -11,13 +11,13 @@
     let
       self = {
         pname = "cbqn";
-        version = "0.11.0";
+        version = "0.12.0";
 
         src = fetchFromGitHub {
           owner = "dzaima";
           repo = "CBQN";
           rev = "v${self.version}";
-          hash = "sha256-ZXhCFLLUVJTgpJqMd97EMSoE4fwuqBJ742kzV662bnY=";
+          hash = "sha256-QQuquhkD6engjcYG4HZwrJ0MVevwdOB2DM7uVn+r++U=";
         };
       };
     in
@@ -49,13 +49,13 @@
 
   singeli = {
     pname = "singeli";
-    version = "0-unstable-2025-11-19";
+    version = "0-unstable-2026-03-12";
 
     src = fetchFromGitHub {
       owner = "mlochbaum";
       repo = "Singeli";
-      rev = "2936c66b061b9df61cafc1f8d07a7ed53bf10bee";
-      hash = "sha256-vxxGmc0eQxKZN7G0GCGx7xjOWgB1a1jJIcbfbaQd2do=";
+      rev = "5187ed3aa22a2257b63c04a5498ec756fa6263cb";
+      hash = "sha256-7tCXKW/xEbZxlqG2GjqA2oVNel2EWb7I04aMyrZHVOE=";
     };
   };
 }
