From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.icalendar-searcher: 1.0.4 -> 1.0.5
Date: Sat, 28 Feb 2026 04:49:44 +0000
Message-ID: <495092.patch.f369af29293c@nixpkgs.nixlore.dev>
In-Reply-To: <495092@nixpkgs.nixlore.dev>
References: <495092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495092/commits/f369af29293cd1de237d1ba068f3747e46fa518b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/icalendar-searcher/compare/v1.0.4...v1.0.5

Changelog: https://github.com/python-caldav/icalendar-searcher/blob/v1.0.5/CHANGELOG.md
---
 .../python-modules/icalendar-searcher/default.nix    | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/icalendar-searcher/default.nix b/pkgs/development/python-modules/icalendar-searcher/default.nix
index 10925aecbec3..7745937d5720 100644
--- a/pkgs/development/python-modules/icalendar-searcher/default.nix
+++ b/pkgs/development/python-modules/icalendar-searcher/default.nix
@@ -1,10 +1,10 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   icalendar,
   lib,
-  poetry-core,
-  poetry-dynamic-versioning,
   pyicu,
   pytestCheckHook,
   recurring-ical-events,
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "icalendar-searcher";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "icalendar-searcher";
     tag = "v${version}";
-    hash = "sha256-CHW1++VHoTfNw5GkRfDDTERZGA/RJxc8iME8OPx1q/o=";
+    hash = "sha256-x11gdW6FuSCktMGtPxTg39C98J0/0C7F07jIHN0ewbY=";
   };
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
