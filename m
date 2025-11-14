From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pylamarzocco: 2.1.2 -> 2.1.3
Date: Fri, 14 Nov 2025 21:46:51 +0000
Message-ID: <461714.patch.784eca6f7f79@nixpkgs.nixlore.dev>
In-Reply-To: <461714@nixpkgs.nixlore.dev>
References: <461714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461714/commits/784eca6f7f79c5227bf88663b74fdc2c47ec11c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/pylamarzocco/compare/v2.1.2...v2.1.3

Changelog: https://github.com/zweckj/pylamarzocco/releases/tag/v2.1.3
---
 pkgs/development/python-modules/pylamarzocco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index b8580c8e7ca6..a4ba9dad56cb 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pylamarzocco";
-  version = "2.1.2";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "pylamarzocco";
     tag = "v${version}";
-    hash = "sha256-gDIp7QcjXqJUlsr0xEIJEDQnmuOkD/BxATfv0fiGGpI=";
+    hash = "sha256-+GNuo6i8Jc01vxiFuhTXrER1xstPVe8LucfGtyfnkQQ=";
   };
 
   build-system = [ setuptools ];
