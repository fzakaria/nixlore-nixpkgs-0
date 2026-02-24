From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.caldav: 2.2.3 -> 2.2.6
Date: Tue, 24 Feb 2026 21:23:59 +0000
Message-ID: <493794.patch.18d644413bb9@nixpkgs.nixlore.dev>
In-Reply-To: <493794@nixpkgs.nixlore.dev>
References: <493794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493794/commits/18d644413bb955909fcea3a2e34ece8623cab845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/v2.2.3...v2.2.6

Changelog: https://github.com/python-caldav/caldav/blob/v2.2.6/CHANGELOG.md
---
 pkgs/development/python-modules/caldav/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 48fe9f81e0ba..4403aff4125f 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -16,6 +16,8 @@
   hatch-vcs,
   proxy-py,
   pyfakefs,
+  python-dateutil,
+  pyyaml,
   toPythonModule,
   tzlocal,
   vobject,
@@ -25,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "2.2.3";
+  version = "2.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "caldav";
     tag = "v${version}";
-    hash = "sha256-v+r52YBrtE/FgUxOQoN0uLDmDOjJM7OvKQE1vZ49F+A=";
+    hash = "sha256-xtxWDlYESIwkow/YdjaUAkJ/x2jdUyhqfSRycJVLncY=";
   };
 
   build-system = [
@@ -47,6 +49,8 @@ buildPythonPackage rec {
     icalendar
     icalendar-searcher
     recurring-ical-events
+    python-dateutil
+    pyyaml
   ];
 
   nativeCheckInputs = [
