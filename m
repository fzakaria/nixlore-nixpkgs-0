From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyais: 3.3.0 -> 3.3.1
Date: Thu, 15 Oct 2026 08:10:36 +0000
Message-ID: <574350.patch.2740b3a33986@nixpkgs.nixlore.dev>
In-Reply-To: <574350@nixpkgs.nixlore.dev>
References: <574350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574350/commits/2740b3a33986fea532f865a76739d8d9ac2e3d32
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/M0r13n/pyais/compare/v3.3.0...v3.3.1

Changelog: https://github.com/M0r13n/pyais/blob/v3.3.1/CHANGELOG.txt
---
 pkgs/development/python-modules/pyais/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyais/default.nix b/pkgs/development/python-modules/pyais/default.nix
index 0530df34a485..fba5cf6dd708 100644
--- a/pkgs/development/python-modules/pyais/default.nix
+++ b/pkgs/development/python-modules/pyais/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyais";
-  version = "3.3.0";
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "M0r13n";
     repo = "pyais";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BO8ovPSmzJjLBhUAT+K6ETTihsPQg+x083TjpDInb2s=";
+    hash = "sha256-OOORKLFRgmCuRGAquSeQ/X+jNRdhQ30vnSu6QhjlDBk=";
   };
 
   __darwinAllowLocalNetworking = true;
