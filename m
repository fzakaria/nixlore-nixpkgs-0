From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.17.4 -> 7.18.0
Date: Tue, 01 Dec 2026 20:26:15 +0000
Message-ID: <596246.patch.00ac83f1b0ca@nixpkgs.nixlore.dev>
In-Reply-To: <596246@nixpkgs.nixlore.dev>
References: <596246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596246/commits/00ac83f1b0caa77c8123eb7520360ef7b5d0d9de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.17.4...7.18.0

Changelog: https://github.com/coveragepy/coveragepy/blob/7.18.0/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index be65a95f2169..90aa8e9616dc 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coverage";
-  version = "7.17.4";
+  version = "7.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = finalAttrs.version;
-    hash = "sha256-oFZ88sq0A1bCbum4OG54NUxv7xC6tg482jIsrvPh5zY=";
+    hash = "sha256-EIHwsySBhTKpapRZPSdXaKbu/xtUlOSKVwqLhHRSoxg=";
   };
 
   build-system = [ setuptools ];
