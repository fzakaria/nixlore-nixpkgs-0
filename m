From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-jsonpath: 2.2.2 -> 2.3.0
Date: Mon, 23 Nov 2026 01:38:57 +0000
Message-ID: <591932.patch.b1ad2545a71d@nixpkgs.nixlore.dev>
In-Reply-To: <591932@nixpkgs.nixlore.dev>
References: <591932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591932/commits/b1ad2545a71d9bed1a0c3e9d907c10c82b26fd59
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jg-rp/python-jsonpath/compare/v2.2.2...v2.3.0

Changelog: https://github.com/jg-rp/python-jsonpath/blob/v2.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-jsonpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jsonpath/default.nix b/pkgs/development/python-modules/python-jsonpath/default.nix
index 5a0a45eb0137..701763fb8433 100644
--- a/pkgs/development/python-modules/python-jsonpath/default.nix
+++ b/pkgs/development/python-modules/python-jsonpath/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-jsonpath";
-  version = "2.2.2";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     repo = "python-jsonpath";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-SZsjWZwtxsbtL9uXF0Gqz11rvXliv5j7AstvktCta6I=";
+    hash = "sha256-cKSd+Brz2DjyB6jI65Fn6qt+2EFQG0oCn4YQ/JYmaws=";
   };
 
   build-system = [ hatchling ];
