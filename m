From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holidays: 0.108 -> 0.109
Date: Fri, 20 Nov 2026 20:44:00 +0000
Message-ID: <590990.patch.871949ce670f@nixpkgs.nixlore.dev>
In-Reply-To: <590990@nixpkgs.nixlore.dev>
References: <590990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590990/commits/871949ce670f601d59835d135190bdfd5057aafc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vacanza/holidays/compare/v0.108...v0.109

Changelog: https://github.com/vacanza/holidays/blob/v0.109/CHANGES.md
---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 70691ba1982a..a181f902f0a8 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "holidays";
-  version = "0.108";
+  version = "0.109";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "holidays";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wyI7pO6L99goad1z8CBqC5LTrY/GXQndj2SHUQHkDWc=";
+    hash = "sha256-MN7K2vvq4cuE04XVVwCJ0evQhlQFOdaephboKzFSmVI=";
   };
 
   build-system = [
