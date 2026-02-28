From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.manim: 0.20.0 -> 0.20.1
Date: Sat, 28 Feb 2026 09:12:31 +0000
Message-ID: <495139.patch.a0f131cc385e@nixpkgs.nixlore.dev>
In-Reply-To: <495139@nixpkgs.nixlore.dev>
References: <495139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495139/commits/a0f131cc385ea408ad179b27098e988e9000044e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ManimCommunity/manim/compare/v0.20.0...v0.20.1

Changelog: https://github.com/ManimCommunity/manim/releases/tag/v0.20.1
---
 pkgs/development/python-modules/manim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index be20a1abbe51..c30af66c430e 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -188,13 +188,13 @@ in
 buildPythonPackage (finalAttrs: {
   pname = "manim";
   pyproject = true;
-  version = "0.20.0";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "ManimCommunity";
     repo = "manim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sn33kI0AswuvE653hWmke+7+qdJo5COzPaL8Y2aGbsU=";
+    hash = "sha256-rfPqKPbxT8UsxSin4DquDjPMAUEYmKixx2fBlr5mz8U=";
   };
 
   build-system = [
