From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.islpy: 2025.2.5 -> 2026.1
Date: Wed, 28 Jan 2026 13:12:39 +0000
Message-ID: <484728.patch.040acd8bd9b6@nixpkgs.nixlore.dev>
In-Reply-To: <484728@nixpkgs.nixlore.dev>
References: <484728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484728/commits/040acd8bd9b6a378d459f62a4783c4536fe90258
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inducer/islpy/compare/v2025.2.5...v2026.1

Changelog: https://github.com/inducer/islpy/releases/tag/v2026.1
---
 pkgs/development/python-modules/islpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index 2ab11955dceb..7f53c3e36a00 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "islpy";
-  version = "2025.2.5";
+  version = "2026.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "islpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E3DRj1WpMr79BVFUeJftp1JZafP2+Zn6yyf9ClfdWqI=";
+    hash = "sha256-WZl9ix9ZwJsoUCJ23bYcuYGiJzcOMh7I38PHVxWrPBo=";
   };
 
   build-system = [
