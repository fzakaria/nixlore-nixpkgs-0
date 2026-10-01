From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.phonors: 0.3.0 -> 0.5.0
Date: Thu, 01 Oct 2026 21:49:41 +0000
Message-ID: <569197.patch.c562b9bd991c@nixpkgs.nixlore.dev>
In-Reply-To: <569197@nixpkgs.nixlore.dev>
References: <569197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569197/commits/c562b9bd991c38d8e3a7339ce20fe8a2cc2ce153
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/phonopy/phonors/compare/v0.3.0...v0.5.0

Changelog: https://github.com/phonopy/phonors/blob/refs/tags/v0.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/phonors/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/phonors/default.nix b/pkgs/development/python-modules/phonors/default.nix
index a620117a0c08..877be56eb28a 100644
--- a/pkgs/development/python-modules/phonors/default.nix
+++ b/pkgs/development/python-modules/phonors/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phonors";
-  version = "0.3.0";
+  version = "0.5.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,12 +19,12 @@ buildPythonPackage (finalAttrs: {
     owner = "phonopy";
     repo = "phonors";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQxOEjEJPSQcQsvjUrUnnsY7otW9VdkVe2RA/3H+K0g=";
+    hash = "sha256-XEQcvmZ/eA7k4fBkDz9DleC7mpwQAmaG5WysDRugSlc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-XscNamcwVXauJo2KKde68bDyo2NTiO6wECTMreHk5aY=";
+    hash = "sha256-TjbJpIut6Ag2PI17dgsn4Hc/7xYj8xYj4kNXSV8Akg8=";
   };
 
   build-system = [
