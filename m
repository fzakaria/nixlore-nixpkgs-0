From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.ical: 13.3.0 -> 14.0.1
Date: Wed, 05 Aug 2026 17:37:26 +0000
Message-ID: <549606.patch.7c0677472dda@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/7c0677472dda81f165cefd02510f09054870cd4f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
