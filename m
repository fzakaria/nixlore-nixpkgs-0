From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pytensor: 3.3.4 -> 3.3.6
Date: Fri, 30 Oct 2026 10:09:45 +0000
Message-ID: <580906.patch.f8808b7087db@nixpkgs.nixlore.dev>
In-Reply-To: <580906@nixpkgs.nixlore.dev>
References: <580906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580906/commits/f8808b7087db5eb7d9c407604959b10628afe837
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pytensor/compare/rel-3.3.4...rel-3.3.6

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.3.6

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/pytensor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 7f4744ec38d2..42ff14ca849f 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytensor";
-  version = "3.3.4";
+  version = "3.3.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-b2CYHqjWtbugKotEfSjnU21m+P8RhoH+nelbc0whfqI=";
+    hash = "sha256-PqyEjcY8uuD+L/QgjJ5x/6umwBcZ7i+Zl7PCaBOcx3I=";
   };
 
   build-system = [
