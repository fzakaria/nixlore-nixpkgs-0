From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cyclopts: 4.20.0 -> 4.21.0
Date: Mon, 20 Jul 2026 07:24:59 +0000
Message-ID: <543732.patch.15d5b9327afe@nixpkgs.nixlore.dev>
In-Reply-To: <543732@nixpkgs.nixlore.dev>
References: <543732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543732/commits/15d5b9327afe839b6d8621544668a3a78b0f16e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v4.20.0...v4.21.0

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v4.21.0
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 6b634027e6cf..f0cddebf7d79 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.20.0";
+  version = "4.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zmvqpRJGZnfmhOiHwYogMbqLaAkfIG34CFbRXUUEr0E=";
+    hash = "sha256-I9CaGG58VaznGsUBfIrTYsBr7SZP93ZzNnCfIP4lo/s=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
