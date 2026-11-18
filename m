From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zamg: 0.5.0 -> 0.5.1
Date: Wed, 18 Nov 2026 09:22:56 +0000
Message-ID: <589837.patch.6335db059207@nixpkgs.nixlore.dev>
In-Reply-To: <589837@nixpkgs.nixlore.dev>
References: <589837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589837/commits/6335db05920763b32fa7ba49f225ed5fed872a5a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/killer0071234/python-zamg/compare/v0.5.0...v0.5.1

Changelog: https://github.com/killer0071234/python-zamg/releases/tag/v0.5.1
---
 pkgs/development/python-modules/zamg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index fcbe203e7b3a..8173b49857d2 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "zamg";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "killer0071234";
     repo = "python-zamg";
     tag = "v${version}";
-    hash = "sha256-2GbsmUJXw1gnRK/KehJAGz0zPDy575AN9G0lNk67fYo=";
+    hash = "sha256-CbneCtCPUjIkVbkQbaEOw2A51uAIzYELt6MrbnUNvqI=";
   };
 
   pythonRelaxDeps = [ "async-timeout" ];
