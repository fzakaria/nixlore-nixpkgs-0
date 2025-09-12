From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python313Packages.psygnal: 0.14.0 -> 0.15.0
Date: Fri, 12 Sep 2025 18:10:15 +0000
Message-ID: <442433.patch.7fe9c8f8e6ef@nixpkgs.nixlore.dev>
In-Reply-To: <442433@nixpkgs.nixlore.dev>
References: <442433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442433/commits/7fe9c8f8e6efd6e61acd87191c8babaee44c9554
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyapp-kit/psygnal/compare/v0.14.0...v0.15.0

Changelog: https://github.com/pyapp-kit/psygnal/blob/v0.15.0/CHANGELOG.md
---
 pkgs/development/python-modules/psygnal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psygnal/default.nix b/pkgs/development/python-modules/psygnal/default.nix
index 40191587278b..4ffc8b1f0d90 100644
--- a/pkgs/development/python-modules/psygnal/default.nix
+++ b/pkgs/development/python-modules/psygnal/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "psygnal";
-  version = "0.14.0";
+  version = "0.15.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "pyapp-kit";
     repo = "psygnal";
     tag = "v${version}";
-    hash = "sha256-RQ53elonwvna5UDVell3JI1dcZSMHREyB51r+ddsW2M=";
+    hash = "sha256-v7TbsTss4E0JVH0C5YTfbon9GMixEVnkXMxxN1iUYi0=";
   };
 
   build-system = [
