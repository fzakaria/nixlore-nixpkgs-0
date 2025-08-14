From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.walrus: 0.9.4 -> 0.9.5
Date: Thu, 14 Aug 2025 10:09:20 +0000
Message-ID: <433618.patch.cfd7a039edc7@nixpkgs.nixlore.dev>
In-Reply-To: <433618@nixpkgs.nixlore.dev>
References: <433618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433618/commits/cfd7a039edc79c43892c928cbeb1516d1dbf862d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coleifer/walrus/compare/refs/tags/0.9.4...refs/tags/0.9.5

Changelog: https://github.com/coleifer/walrus/blob/0.9.5/CHANGELOG.md
---
 pkgs/development/python-modules/walrus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
index 3a4c5691f53f..ce8f5d26afa4 100644
--- a/pkgs/development/python-modules/walrus/default.nix
+++ b/pkgs/development/python-modules/walrus/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "walrus";
-  version = "0.9.4";
+  version = "0.9.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "coleifer";
     repo = "walrus";
     tag = version;
-    hash = "sha256-cvoRiaGGTpZWfSE6DDT6GwDmc/TC/Z/E76Qy9Zzkpsw=";
+    hash = "sha256-iZe0jqIzbGKjkhlVwJQXPz9UTBzLcnnO2IuKa3sHaMw=";
   };
 
   build-system = [ setuptools ];
