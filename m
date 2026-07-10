From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ical: 13.3.0 -> 14.0.1
Date: Fri, 10 Jul 2026 00:30:33 +0000
Message-ID: <540153.patch.081a12ac18b0@nixpkgs.nixlore.dev>
In-Reply-To: <540153@nixpkgs.nixlore.dev>
References: <540153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540153/commits/081a12ac18b09678b8bfc3572276e9ed1e4972d0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/ical/compare/13.3.0...14.0.1

Changelog: https://github.com/allenporter/ical/releases/tag/14.0.0
           https://github.com/allenporter/ical/releases/tag/14.0.1
---
 pkgs/development/python-modules/ical/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 248514e869e9..584a9235ae6f 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   freezegun,
   tzdata,
+  pdoc,
   pydantic,
   pytest-benchmark,
   pytestCheckHook,
@@ -15,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ical";
-  version = "13.3.0";
+  version = "14.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "ical";
     tag = finalAttrs.version;
-    hash = "sha256-tyPD0z2wWND6b6TKe/uXH2N5HcaJifhV4gQS9GEAQxs=";
+    hash = "sha256-y+YKHSVPd1Lkkjty2xA1O4YKmXvE4c0yIASEhjV82xo=";
   };
 
   build-system = [ setuptools ];
@@ -36,6 +37,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     emoji
     freezegun
+    pdoc
     pytest-benchmark
     pytestCheckHook
     syrupy
