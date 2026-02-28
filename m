From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bumble: 0.0.223 -> 0.0.225
Date: Sat, 28 Feb 2026 16:05:11 +0000
Message-ID: <495247.patch.63d7acae26a5@nixpkgs.nixlore.dev>
In-Reply-To: <495247@nixpkgs.nixlore.dev>
References: <495247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495247/commits/63d7acae26a5dc24f67b7d4489ceaa00fb8ea0ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/bumble/compare/v0.0.223...v0.0.225

Changelog: https://github.com/google/bumble/releases/tag/v0.0.225
---
 pkgs/development/python-modules/bumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bumble/default.nix b/pkgs/development/python-modules/bumble/default.nix
index 8235e54a6541..a9672871b7f3 100644
--- a/pkgs/development/python-modules/bumble/default.nix
+++ b/pkgs/development/python-modules/bumble/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "bumble";
-  version = "0.0.223";
+  version = "0.0.225";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "bumble";
     tag = "v${version}";
-    hash = "sha256-Iei2RBk7Tpb8yeTKdtftJfbG3DwuGjvBZuhhs+nMKcU=";
+    hash = "sha256-LI5Z/lt2s7cBmETOUAWG9lXdEixxJKzbBSj8/rV4CrQ=";
   };
 
   build-system = [
