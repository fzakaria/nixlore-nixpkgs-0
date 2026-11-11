From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.uncalled-for: 0.4.0 -> 0.6.1
Date: Wed, 11 Nov 2026 00:19:36 +0000
Message-ID: <586494.patch.f4f7a3602f11@nixpkgs.nixlore.dev>
In-Reply-To: <586494@nixpkgs.nixlore.dev>
References: <586494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586494/commits/f4f7a3602f112a6d2f7a87700a39c5fea594aff4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chrisguidry/uncalled-for/compare/0.4.0...0.6.1

Changelog: https://github.com/chrisguidry/uncalled-for/releases/tag/0.6.1
---
 pkgs/development/python-modules/uncalled-for/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uncalled-for/default.nix b/pkgs/development/python-modules/uncalled-for/default.nix
index 10d40a83efc5..403b7dd03dd0 100644
--- a/pkgs/development/python-modules/uncalled-for/default.nix
+++ b/pkgs/development/python-modules/uncalled-for/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uncalled-for";
-  version = "0.4.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "uncalled-for";
     tag = finalAttrs.version;
-    hash = "sha256-owpWPOV70z1NCpfVOGlyczfqrPR8Yyd7SUzY9wWZiXU=";
+    hash = "sha256-Gb7WN5uWqMpIE8CRMf1eJWxrr9Mjue1iN63xHKLW/q4=";
   };
 
   build-system = [
