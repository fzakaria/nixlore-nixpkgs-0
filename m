From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioruckus: 0.46.3 -> 0.47.0
Date: Sat, 15 Aug 2026 09:40:17 +0000
Message-ID: <552927.patch.20831760fadb@nixpkgs.nixlore.dev>
In-Reply-To: <552927@nixpkgs.nixlore.dev>
References: <552927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552927/commits/20831760fadb98e2b710fb2ab1361e1dac3e87d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ms264556/aioruckus/compare/v0.46.3...v0.47.0
---
 pkgs/development/python-modules/aioruckus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioruckus/default.nix b/pkgs/development/python-modules/aioruckus/default.nix
index 47b80bfbd148..d04872b80b6f 100644
--- a/pkgs/development/python-modules/aioruckus/default.nix
+++ b/pkgs/development/python-modules/aioruckus/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "aioruckus";
-  version = "0.46.3";
+  version = "0.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ms264556";
     repo = "aioruckus";
     tag = "v${version}";
-    hash = "sha256-17vcYdggtoeAtGShshseBMB4PSiIOf00nRNIHOAP9Jw=";
+    hash = "sha256-tfoMjZbQ/8uzTHka//LAwUZZuPuqSmPyuYqFr2TVPxY=";
   };
 
   build-system = [
