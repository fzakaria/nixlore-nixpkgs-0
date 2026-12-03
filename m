From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.11.27 -> 2026.12.02
Date: Thu, 03 Dec 2026 08:22:51 +0000
Message-ID: <596980.patch.51089be19402@nixpkgs.nixlore.dev>
In-Reply-To: <596980@nixpkgs.nixlore.dev>
References: <596980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596980/commits/51089be19402c1d544942d8fe5ba2f293d3c3a04
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.11.27...2026.12.02

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.02
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 22ecde13797c..07659ff2e1aa 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.11.27";
+  version = "2026.12.02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-nJ3GCMPpkroGLqthoS5ZiAGHpX8E/RT0uo/Q8HDWS2M=";
+    hash = "sha256-K/5lD1EO3lGqdKleW7J1/dx+c0btl1lhhWcRf6VjNn8=";
   };
 
   build-system = [ hatchling ];
