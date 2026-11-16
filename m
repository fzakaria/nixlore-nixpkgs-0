From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] angr-management: 10.0.5 -> 10.0.7
Date: Mon, 16 Nov 2026 22:48:08 +0000
Message-ID: <589217.patch.58b18cd191c5@nixpkgs.nixlore.dev>
In-Reply-To: <589217@nixpkgs.nixlore.dev>
References: <589217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589217/commits/58b18cd191c5d5256f40e4535958a46918e9d9a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr-management/compare/v10.0.5...v10.0.7

Changelog: https://github.com/angr/angr-management/releases/tag/v10.0.7
---
 pkgs/by-name/an/angr-management/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index 5a54a7bb477f..1beb4651cc3b 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -12,14 +12,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "angr-management";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.5";
+  version = "10.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ST9vkSM8I3TbnmVpC1naB9S+5jZSxkU7GCKoVdKaPgM=";
+    hash = "sha256-A+JIIF6Gvhx1PqF2mmwDZT6L0UpRcvggsjz0k51y1R0=";
   };
 
   pythonRelaxDeps = [
