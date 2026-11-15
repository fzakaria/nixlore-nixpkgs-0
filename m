From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.securesystemslib: 1.4.0 -> 1.6.0
Date: Sun, 15 Nov 2026 11:27:57 +0000
Message-ID: <588557.patch.71baca4397ce@nixpkgs.nixlore.dev>
In-Reply-To: <588557@nixpkgs.nixlore.dev>
References: <588557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588557/commits/71baca4397cebe8b0bdc97152bab48db558768cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/secure-systems-lab/securesystemslib/blob/v1.6.0/CHANGELOG.md
---
 .../development/python-modules/securesystemslib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/securesystemslib/default.nix b/pkgs/development/python-modules/securesystemslib/default.nix
index 6991bc3b5dfb..0c6dbd7fd5e9 100644
--- a/pkgs/development/python-modules/securesystemslib/default.nix
+++ b/pkgs/development/python-modules/securesystemslib/default.nix
@@ -30,19 +30,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "securesystemslib";
-  version = "1.4.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "secure-systems-lab";
     repo = "securesystemslib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XOE690DKeAMP2KycW+fdYs/KGWqwZCZz/9PiAa6tJbw=";
+    hash = "sha256-F4Knhj5yaXqxhObyNqTKxTwCeFDMBLrVTciGedXCXio=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail '"hatchling==1.29.0"' '"hatchling"'
+      --replace-fail '"hatchling==1.32.4"' '"hatchling"'
   '';
 
   build-system = [ hatchling ];
