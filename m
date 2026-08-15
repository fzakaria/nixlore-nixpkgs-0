From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 4.22.0 -> 4.22.5
Date: Sat, 15 Aug 2026 19:54:34 +0000
Message-ID: <553087.patch.12f20a141edf@nixpkgs.nixlore.dev>
In-Reply-To: <553087@nixpkgs.nixlore.dev>
References: <553087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553087/commits/12f20a141edf6d6287edf69da7446b3135a7dbfc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v4.22.0...v4.22.5

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v4.22.5
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index b4235a2d240a..194ab97cd429 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.22.0";
+  version = "4.22.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FETG1YIkIzbtxZ1J4VADT/FR1YmRrT3THhTnCbQW6TI=";
+    hash = "sha256-Jjhlo8QWettZMvgHzY/QP6Q74IBSqdCqZWK6lYlYUng=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
