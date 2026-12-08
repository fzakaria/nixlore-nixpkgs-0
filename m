From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humanbound: 2.15.0 -> 2.16.0
Date: Tue, 08 Dec 2026 08:14:03 +0000
Message-ID: <599113.patch.1a336a47cfac@nixpkgs.nixlore.dev>
In-Reply-To: <599113@nixpkgs.nixlore.dev>
References: <599113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599113/commits/1a336a47cfac4854f39b47616658539e34ad25ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humanbound/humanbound/compare/v2.15.0...v2.16.0

Changelog: https://github.com/humanbound/humanbound/blob/refs/tags/v2.16.0/CHANGELOG.md
---
 pkgs/development/python-modules/humanbound/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanbound/default.nix b/pkgs/development/python-modules/humanbound/default.nix
index fbd32206d3f2..d79c19addfac 100644
--- a/pkgs/development/python-modules/humanbound/default.nix
+++ b/pkgs/development/python-modules/humanbound/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "humanbound";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humanbound";
     repo = "humanbound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EqoZfxHhIUFQcDGlA4rSx3vsChBZ8q09FgSHSdso0Vw=";
+    hash = "sha256-mBqkuXRw9eS4+tB4KUd+OazaE/9OTV4xydfiWUWOZAg=";
   };
 
   build-system = [ setuptools ];
