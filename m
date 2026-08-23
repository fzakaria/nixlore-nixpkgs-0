From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.asteval: 1.0.9 -> 1.0.10
Date: Sun, 23 Aug 2026 23:52:04 +0000
Message-ID: <555900.patch.26f6991cfcd1@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/26f6991cfcd1bad6a8496e8272dcece36b9b2b9e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmfit/asteval/compare/1.0.9...1.0.10

Changelog: https://github.com/lmfit/asteval/releases/tag/1.0.10
---
 pkgs/development/python-modules/asteval/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asteval/default.nix b/pkgs/development/python-modules/asteval/default.nix
index b967b7cb6c47..2831343f9378 100644
--- a/pkgs/development/python-modules/asteval/default.nix
+++ b/pkgs/development/python-modules/asteval/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "asteval";
-  version = "1.0.9";
+  version = "1.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmfit";
     repo = "asteval";
     tag = version;
-    hash = "sha256-TJGKQA4jI6aRcwUbFH2t1pFs0XdN3MVSEfGovnzI2/Q=";
+    hash = "sha256-Z30H1bSud/VbYnHqRYzyJnDufFM4uBhPcMtVmZ1Sl94=";
   };
 
   build-system = [ setuptools-scm ];
