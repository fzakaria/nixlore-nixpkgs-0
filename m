From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] python3Packages.aioswitcher: 6.7.0 -> 6.8.0
Date: Tue, 08 Dec 2026 00:27:01 +0000
Message-ID: <599026.patch.a65b11cc5525@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/a65b11cc552562c98c1a43227ae75aa0abdc0bea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TomerFi/aioswitcher/compare/6.7.0...6.8.0

Changelog: https://github.com/TomerFi/aioswitcher/releases/tag/6.8.0
---
 pkgs/development/python-modules/aioswitcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index db9736f757e8..62f63ccd0d39 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioswitcher";
-  version = "6.7.0";
+  version = "6.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = "aioswitcher";
     tag = finalAttrs.version;
-    hash = "sha256-4bKqqR/6qcSNz3LvowteUr/5ns1hb5Nm1/1VEF59gis=";
+    hash = "sha256-zt2Re0+5beD9PYHhPKgREWlPX97amhenhuIsNRO4WU0=";
   };
 
   __darwinAllowLocalNetworking = true;
