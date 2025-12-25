From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.uiprotect: 7.33.2 -> 7.33.3
Date: Thu, 25 Dec 2025 10:33:00 +0000
Message-ID: <474059.patch.3309d1247d08@nixpkgs.nixlore.dev>
In-Reply-To: <474059@nixpkgs.nixlore.dev>
References: <474059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474059/commits/3309d1247d082c1e4fb0b13c5b34dfb0e0f9633c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uilibs/uiprotect/compare/v7.33.2...v7.33.3

Changelog: https://github.com/uilibs/uiprotect/blob/v7.33.3/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index b4bc2c7045be..bcaf1d417bb7 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "uiprotect";
-  version = "7.33.2";
+  version = "7.33.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${version}";
-    hash = "sha256-zGw77uP9Na+NnSzpxJ0Nf10L+nfbGuodVQNfomtaHhA=";
+    hash = "sha256-sVWgomaCrfZSlJpoLfYLkZXgJE0dw8ki8+VTbhkoDaE=";
   };
 
   build-system = [ poetry-core ];
