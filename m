From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.libpyfoscamcgi: 0.0.8 -> 0.0.9
Date: Wed, 05 Nov 2025 21:35:12 +0000
Message-ID: <458949.patch.fe53fbab4c80@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/fe53fbab4c809de15b7801c9f74a6f2b135b45db
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Foscam-wangzhengyu/libfoscamcgi/compare/v0.0.8...v0.0.9

Changelog: https://github.com/Foscam-wangzhengyu/libfoscamcgi/releases/tag/v0.0.9
---
 pkgs/development/python-modules/libpyfoscamcgi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libpyfoscamcgi/default.nix b/pkgs/development/python-modules/libpyfoscamcgi/default.nix
index 83c137ad2471..b82df45abe45 100644
--- a/pkgs/development/python-modules/libpyfoscamcgi/default.nix
+++ b/pkgs/development/python-modules/libpyfoscamcgi/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "libpyfoscamcgi";
-  version = "0.0.8";
+  version = "0.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Foscam-wangzhengyu";
     repo = "libfoscamcgi";
     tag = "v${version}";
-    hash = "sha256-5sgCKlgtS3PWh9osY1X9UzG1DAi3/ipIf+5gf5jF0vQ=";
+    hash = "sha256-tKA2UnVHAUjDfvm+t/aCk+3YfWfwjfEWPRgieDAcr7k=";
   };
 
   build-system = [ setuptools ];
