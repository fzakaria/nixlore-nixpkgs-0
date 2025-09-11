From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.smart-open: 7.3.0.post1 -> 7.3.1
Date: Thu, 11 Sep 2025 19:59:20 +0000
Message-ID: <442172.patch.6a31fd68d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <442172@nixpkgs.nixlore.dev>
References: <442172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442172/commits/6a31fd68d2ffe8d15cf2aec11dcbabe55722b62b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RaRe-Technologies/smart_open/compare/v7.3.0.post1...v7.3.1

Changelog: https://github.com/piskvorky/smart_open/releases/tag/v7.3.1
---
 pkgs/development/python-modules/smart-open/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 4c25a8091069..4a3e57accea5 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "smart-open";
-  version = "7.3.0.post1";
+  version = "7.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "RaRe-Technologies";
     repo = "smart_open";
     tag = "v${version}";
-    hash = "sha256-79q1uQML7WMHsaKQ7+4JA6LpeysJRA4fFxYVqQFntag=";
+    hash = "sha256-yrJmcwCVjPnkP8931xdb5fsOteBd+d/xEkg1/xahio8=";
   };
 
   build-system = [
