From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.dirigera: 1.2.5 -> 1.2.6
Date: Mon, 26 Jan 2026 11:45:19 +0000
Message-ID: <483959.patch.9b1eb197e8ff@nixpkgs.nixlore.dev>
In-Reply-To: <483959@nixpkgs.nixlore.dev>
References: <483959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483959/commits/9b1eb197e8ff98d4c03ba711272ca9a029a40c7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Leggin/dirigera/compare/v1.2.5...v1.2.6

Changelog: https://github.com/Leggin/dirigera/releases/tag/v1.2.6
---
 pkgs/development/python-modules/dirigera/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dirigera/default.nix b/pkgs/development/python-modules/dirigera/default.nix
index dc6af39b87a1..193d17c69ea1 100644
--- a/pkgs/development/python-modules/dirigera/default.nix
+++ b/pkgs/development/python-modules/dirigera/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "dirigera";
-  version = "1.2.5";
+  version = "1.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Leggin";
     repo = "dirigera";
-    tag = version;
-    hash = "sha256-xFiAhlNbl20MPFNkl8J4vx+KgvINYS3P5EAQxc620/k=";
+    tag = "v${version}";
+    hash = "sha256-5pfzmaIkIEtxDtkhG1lOLSTjWahEDgQKLJKbAG5rBjE=";
   };
 
   build-system = [ setuptools ];
