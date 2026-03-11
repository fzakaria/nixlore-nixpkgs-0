From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.4.0 -> 2.4.1
Date: Wed, 11 Mar 2026 00:14:22 +0000
Message-ID: <498677.patch.ad8af67dd01c@nixpkgs.nixlore.dev>
In-Reply-To: <498677@nixpkgs.nixlore.dev>
References: <498677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498677/commits/ad8af67dd01c12cf22d0f1b65a5bf1f0abe550c8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v2.4.0...v2.4.1

Changelog: https://github.com/mistralai/mistral-vibe/blob/v2.4.1/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 82d106e5cb0e..8a3b179de1f1 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.4.0";
+  version = "2.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e5F4NZUQCgEYonQqC62+kWkHRWCJmMv+F2WOu9BRIFk=";
+    hash = "sha256-iAW+ndHgODTrDOuF5DByiVvk+sHDRj7QTm1gOTSqc2I=";
   };
 
   build-system = with python3Packages; [
