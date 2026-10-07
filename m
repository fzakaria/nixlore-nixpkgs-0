From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.typepy: 1.3.4 -> 2.0.0
Date: Wed, 07 Oct 2026 18:13:04 +0000
Message-ID: <571450.patch.574d116fec90@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/574d116fec903b4a498e8a9e70b01b93a4de86f7
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thombashi/typepy/compare/v1.3.4...v2.0.0

Changelog: https://github.com/thombashi/typepy/releases/tag/v2.0.0
---
 pkgs/development/python-modules/typepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typepy/default.nix b/pkgs/development/python-modules/typepy/default.nix
index 740e6c19d4a5..76eb69da483a 100644
--- a/pkgs/development/python-modules/typepy/default.nix
+++ b/pkgs/development/python-modules/typepy/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "typepy";
-  version = "1.3.4";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = "typepy";
     tag = "v${version}";
-    hash = "sha256-lgwXoEtv2nBRKiWQH5bDrAIfikKN3cOqcHLEdnSAMpc=";
+    hash = "sha256-QzfzAWQjKQBIVkgH+dPVVhlk717R71DiOhXZyfooJus=";
   };
 
   build-system = [ setuptools-scm ];
