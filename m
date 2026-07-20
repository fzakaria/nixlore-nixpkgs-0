From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cyclopts: 4.21.0 -> 4.22.0
Date: Mon, 20 Jul 2026 07:25:00 +0000
Message-ID: <543732.patch.6db7bf1d6e10@nixpkgs.nixlore.dev>
In-Reply-To: <543732@nixpkgs.nixlore.dev>
References: <543732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543732/commits/6db7bf1d6e10126b85dd941b9f8a3700d82eede9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v4.21.0...v4.22.0

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v4.22.0
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index f0cddebf7d79..b4235a2d240a 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.21.0";
+  version = "4.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I9CaGG58VaznGsUBfIrTYsBr7SZP93ZzNnCfIP4lo/s=";
+    hash = "sha256-FETG1YIkIzbtxZ1J4VADT/FR1YmRrT3THhTnCbQW6TI=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
