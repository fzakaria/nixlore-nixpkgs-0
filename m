From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mizani: 0.14.4 -> 0.14.5
Date: Sat, 05 Sep 2026 20:29:47 +0000
Message-ID: <560319.patch.caeba43dafee@nixpkgs.nixlore.dev>
In-Reply-To: <560319@nixpkgs.nixlore.dev>
References: <560319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560319/commits/caeba43dafeee8c3c0e7cb6958498b44e832e3a1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/has2k1/mizani/compare/v0.14.4...v0.14.5

Changelog: https://github.com/has2k1/mizani/releases/tag/v0.14.5
---
 pkgs/development/python-modules/mizani/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index d7f0c24b64b3..797697dbd2f4 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -19,14 +19,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mizani";
-  version = "0.14.4";
+  version = "0.14.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = "mizani";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aBBT0zrBFi2LW1pU83sxeRJh0B2IXa/0UNyXMfWSyAI=";
+    hash = "sha256-dKBj8hAYg+2CKYa2f0YRbbllrSacwFcejwnxvcw7F2k=";
   };
 
   build-system = [ setuptools-scm ];
