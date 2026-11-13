From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinsteon: 1.7.0 -> 1.8.1
Date: Fri, 13 Nov 2026 20:47:28 +0000
Message-ID: <587833.patch.207c9325c0e1@nixpkgs.nixlore.dev>
In-Reply-To: <587833@nixpkgs.nixlore.dev>
References: <587833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587833/commits/207c9325c0e1835333d7d17d7aed3345670deaef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyinsteon/pyinsteon/compare/1.7.0...1.8.1

Changelog: https://github.com/pyinsteon/pyinsteon/releases/tag/1.8.1
---
 pkgs/development/python-modules/pyinsteon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinsteon/default.nix b/pkgs/development/python-modules/pyinsteon/default.nix
index b0fbf15ef477..1eb94ca583fe 100644
--- a/pkgs/development/python-modules/pyinsteon/default.nix
+++ b/pkgs/development/python-modules/pyinsteon/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pyinsteon";
-  version = "1.7.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyinsteon";
     repo = "pyinsteon";
     tag = version;
-    hash = "sha256-jzFZpoKd4QAnLZ2p/oy0qZvQtI/2D+rkfoVOWGDo0Fg=";
+    hash = "sha256-76FpayQryjN3vgbmuh87srAgbK3g+ltvP+NbnSNtcb4=";
   };
 
   build-system = [ setuptools ];
