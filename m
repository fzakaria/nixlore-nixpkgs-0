From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.miniaudio: 1.71 -> 1.73
Date: Wed, 11 Nov 2026 18:07:24 +0000
Message-ID: <586832.patch.8d6be97dc512@nixpkgs.nixlore.dev>
In-Reply-To: <586832@nixpkgs.nixlore.dev>
References: <586832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586832/commits/8d6be97dc512d929265d97acadc8041a5a2d628a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irmen/pyminiaudio/compare/v1.71...v1.73

Changelog: https://github.com/irmen/pyminiaudio/releases/tag/v1.73
---
 pkgs/development/python-modules/miniaudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index 10df66a9d826..cc30ac021b4a 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "miniaudio";
-  version = "1.71";
+  version = "1.73";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irmen";
     repo = "pyminiaudio";
     tag = "v${version}";
-    hash = "sha256-fBdRricV0eqQknOQInB3cj8reZGKS9hrJTMF1ILASpY=";
+    hash = "sha256-hev6EUpW2rKHCxl0cYEpWqTjDVPsFN+fCYRgWLPGoxM=";
   };
 
   # TODO: Properly unvendor miniaudio c library
