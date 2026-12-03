From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.aioaquarite: 0.13.1 -> 0.13.2
Date: Thu, 03 Dec 2026 01:24:26 +0000
Message-ID: <596878.patch.dcc9bf1d0901@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/dcc9bf1d0901a01efd1a43cd8922a020a3ff9111
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fdebrus/aioaquarite/compare/v0.13.1...v0.13.2

Changelog: https://github.com/fdebrus/aioaquarite/releases/tag/v0.13.2
---
 pkgs/development/python-modules/aioaquarite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioaquarite/default.nix b/pkgs/development/python-modules/aioaquarite/default.nix
index c64a43b69dab..f1b28d71c548 100644
--- a/pkgs/development/python-modules/aioaquarite/default.nix
+++ b/pkgs/development/python-modules/aioaquarite/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioaquarite";
-  version = "0.13.1";
+  version = "0.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdebrus";
     repo = "aioaquarite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CxbBErzTN3+CnCgHRgoc9SufhyUg+bUPJA9o4e+e2+A=";
+    hash = "sha256-LwSmbjUG8ubJwkjAmbsgj7tH9bSZ2KFuazifUtP6bo8=";
   };
 
   build-system = [ setuptools ];
