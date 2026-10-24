From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywaze: 1.2.4 -> 1.2.5
Date: Sat, 24 Oct 2026 19:38:20 +0000
Message-ID: <578460.patch.6604aac763ba@nixpkgs.nixlore.dev>
In-Reply-To: <578460@nixpkgs.nixlore.dev>
References: <578460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578460/commits/6604aac763bac92e2f84731d9fa6fc91c866d1a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eifinger/pywaze/compare/v1.2.4...v1.2.5

Changelog: https://github.com/eifinger/pywaze/releases/tag/v1.2.5
---
 pkgs/development/python-modules/pywaze/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywaze/default.nix b/pkgs/development/python-modules/pywaze/default.nix
index 5eb6fc0b8eb4..e713379befe5 100644
--- a/pkgs/development/python-modules/pywaze/default.nix
+++ b/pkgs/development/python-modules/pywaze/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywaze";
-  version = "1.2.4";
+  version = "1.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eifinger";
     repo = "pywaze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ciSbI/giSqfdCbLaaRhFi3iNy3jbxhzOSpxXZmcPLjY=";
+    hash = "sha256-fr8hDYpFoCZkYFG89u15qLWGz/4doL7BNrqTzn4cTqw=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
