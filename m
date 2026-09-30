From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.extension-helpers: 1.4.0 -> 1.5.0
Date: Wed, 30 Sep 2026 11:17:18 +0000
Message-ID: <568600.patch.4e8d3e733bb1@nixpkgs.nixlore.dev>
In-Reply-To: <568600@nixpkgs.nixlore.dev>
References: <568600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568600/commits/4e8d3e733bb17a547584094f0b7c86057fcb1447
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astropy/extension-helpers/compare/v1.4.0...v1.5.0

Changelog: https://github.com/astropy/extension-helpers/blob/v1.5.0/CHANGES.md
---
 pkgs/development/python-modules/extension-helpers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extension-helpers/default.nix b/pkgs/development/python-modules/extension-helpers/default.nix
index fdca32ec44fe..ef452a2ab3eb 100644
--- a/pkgs/development/python-modules/extension-helpers/default.nix
+++ b/pkgs/development/python-modules/extension-helpers/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "extension-helpers";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "extension-helpers";
     tag = "v${version}";
-    hash = "sha256-coSgaPoz93CqJRb65xYs1sNOwoGhcxWGJF7Jc9N2W1I=";
+    hash = "sha256-HHFz4GYWVgnIHx8hXIWHY1sKEfF6UhTK4sJJ3YfKB4A=";
   };
 
   build-system = [
