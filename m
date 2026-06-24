From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-eval-jobs: 2.34.1 -> 2.34.3
Date: Wed, 24 Jun 2026 01:47:18 +0000
Message-ID: <534791.patch.d0ccb46760f7@nixpkgs.nixlore.dev>
In-Reply-To: <534791@nixpkgs.nixlore.dev>
References: <534791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534791/commits/d0ccb46760f7ddaa247f1d1c7fda58367341e632
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/nix-eval-jobs/compare/v2.34.1...v2.34.3
(cherry picked from commit 5d753747eb251d4c6417b2019aa183f718383be2)
---
 pkgs/tools/package-management/nix-eval-jobs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
index d0ab7306c6aa..8acb3bc46666 100644
--- a/pkgs/tools/package-management/nix-eval-jobs/default.nix
+++ b/pkgs/tools/package-management/nix-eval-jobs/default.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "nix-eval-jobs";
-  version = "2.34.1";
+  version = "2.34.3";
 
   src = fetchFromGitHub {
-    owner = "nix-community";
+    owner = "NixOS";
     repo = "nix-eval-jobs";
     tag = "v${version}";
-    hash = "sha256-OFGRoJOYhvZ3Enk5a8vMy0QNcG5ZxyzFhyHMrwKXde8=";
+    hash = "sha256-YaVQAgBxWbUBFHXLBLzdUyVvuA/DDw80SEnn9iq0Veo=";
   };
 
   buildInputs = [
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Hydra's builtin hydra-eval-jobs as a standalone";
-    homepage = "https://github.com/nix-community/nix-eval-jobs";
+    homepage = "https://github.com/NixOS/nix-eval-jobs";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       adisbladis
