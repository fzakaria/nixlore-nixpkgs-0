From: =?utf-8?q?Roberto_Di_Remigio_Eik=C3=A5s?= <roberto@totaltrash.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nanobind: 2.13.0 -> 3.0.1
Date: Mon, 31 Aug 2026 12:52:32 +0000
Message-ID: <558385.patch.b4e27e50f5be@nixpkgs.nixlore.dev>
In-Reply-To: <558385@nixpkgs.nixlore.dev>
References: <558385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558385/commits/b4e27e50f5befe468ed84ab0adaab6e0c3a4b5a8
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wjakob/nanobind/blob/v3.0.1/docs/changelog.rst

Assisted-by: Pi:gpt-5.6-sol
---
 pkgs/development/python-modules/nanobind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index d584c34bd957..6b9688734001 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "nanobind";
-  version = "2.13.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     repo = "nanobind";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-YAqjcVBkuNsXvrAaVmDRLQ1F38UBqdnIf8+OseNBzG4=";
+    hash = "sha256-VjH2cxjWctd99puD4U1ebnkQZaXF/t3ydtIHroV3BAI=";
   };
 
   build-system = [
