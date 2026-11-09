From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.zamg: 0.4.2 -> 0.5.0
Date: Mon, 09 Nov 2026 09:28:21 +0000
Message-ID: <585332.patch.da45db48196c@nixpkgs.nixlore.dev>
In-Reply-To: <585332@nixpkgs.nixlore.dev>
References: <585332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585332/commits/da45db48196cb5ae8160495a4681724e56956b53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/killer0071234/python-zamg/compare/v0.4.2...v0.5.0

Changelog: https://github.com/killer0071234/python-zamg/releases/tag/v0.5.0
---
 pkgs/development/python-modules/zamg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index 76fb5c8ad3a4..fcbe203e7b3a 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "zamg";
-  version = "0.4.2";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "killer0071234";
     repo = "python-zamg";
     tag = "v${version}";
-    hash = "sha256-H5YG4Qg72c/wLFErWdC6xpPNnOIuye+4CimOItSFVZU=";
+    hash = "sha256-2GbsmUJXw1gnRK/KehJAGz0zPDy575AN9G0lNk67fYo=";
   };
 
   pythonRelaxDeps = [ "async-timeout" ];
