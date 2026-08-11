From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioimmich: 0.16.3 -> 0.17.0
Date: Tue, 11 Aug 2026 23:18:24 +0000
Message-ID: <551666.patch.50406d32fa05@nixpkgs.nixlore.dev>
In-Reply-To: <551666@nixpkgs.nixlore.dev>
References: <551666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551666/commits/50406d32fa05313b5084c3817f1e17afcd15edcf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mib1185/aioimmich/compare/v0.16.3...v0.17.0

Changelog: https://github.com/mib1185/aioimmich/releases/tag/v0.17.0
---
 pkgs/development/python-modules/aioimmich/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioimmich/default.nix b/pkgs/development/python-modules/aioimmich/default.nix
index 4c469bd1e42b..9b2563f53fa5 100644
--- a/pkgs/development/python-modules/aioimmich/default.nix
+++ b/pkgs/development/python-modules/aioimmich/default.nix
@@ -14,19 +14,19 @@
 
 buildPythonPackage rec {
   pname = "aioimmich";
-  version = "0.16.3";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "aioimmich";
     tag = "v${version}";
-    hash = "sha256-Q79OpJWxspTjCdeUV8ymsXDfT2+kPiEfcaCGKWquOyY=";
+    hash = "sha256-2T92WPGyeTb0mOzbBnKMhnIbDWRc2ZSVyL3uBdG1Zhw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail setuptools==82.0.1 setuptools
+      --replace-fail setuptools==83.0.0 setuptools
   '';
 
   build-system = [ setuptools ];
