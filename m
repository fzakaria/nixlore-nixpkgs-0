From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611231 -> 0.1.202611241
Date: Tue, 24 Nov 2026 09:23:20 +0000
Message-ID: <592497.patch.02e911197487@nixpkgs.nixlore.dev>
In-Reply-To: <592497@nixpkgs.nixlore.dev>
References: <592497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592497/commits/02e911197487faf23f6bc60af39b666f98da9731
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611231...v0.1.202611241

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611241
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 823faa9c1cab..b67badf3ed6e 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611231";
+  version = "0.1.202611241";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/XXMvdNzhvFmUcKNrZrXpHKd0WSYSVCQwu9bUDvgwhY=";
+    hash = "sha256-2Cdtd+JpiuXGBrD1IuXRdid3fJgxqyn1JCDLIB7vW5M=";
   };
 
   __darwinAllowLocalNetworking = true;
