From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boschshcpy: 0.6.20 -> 0.6.23
Date: Fri, 23 Oct 2026 23:54:09 +0000
Message-ID: <578095.patch.e572f0d0d09d@nixpkgs.nixlore.dev>
In-Reply-To: <578095@nixpkgs.nixlore.dev>
References: <578095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578095/commits/e572f0d0d09d1ac3d5c4b82b4c5f8bb512e2e76e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tschamm/boschshcpy/compare/v0.6.20...v0.6.23

Changelog: https://github.com/tschamm/boschshcpy/releases/tag/v0.6.23
---
 pkgs/development/python-modules/boschshcpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boschshcpy/default.nix b/pkgs/development/python-modules/boschshcpy/default.nix
index 45b0ab233f5f..e042838a9d59 100644
--- a/pkgs/development/python-modules/boschshcpy/default.nix
+++ b/pkgs/development/python-modules/boschshcpy/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boschshcpy";
-  version = "0.6.20";
+  version = "0.6.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tschamm";
     repo = "boschshcpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6hhJQJOUUjXRv6qJjHQWATfbtQ6AMPBPXMtVSuL4sKk=";
+    hash = "sha256-90yxDOJ5yXOVIF+hjNm8v+uQTTLqwq8ep1e86SO6N3s=";
   };
 
   build-system = [ setuptools ];
