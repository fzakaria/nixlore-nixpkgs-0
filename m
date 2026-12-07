From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.panel: 1.10.0 -> 1.11.2
Date: Mon, 07 Dec 2026 23:34:50 +0000
Message-ID: <599003.patch.924d2bd9b498@nixpkgs.nixlore.dev>
In-Reply-To: <599003@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003/commits/924d2bd9b498f09d252cad0263d9463fb53ed8d1
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panel/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index f5c53cf3b6d6..617878556bb5 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -12,7 +12,6 @@
   narwhals,
   nh3,
   packaging,
-  pandas,
   panel-material-ui,
   param,
   pyviz-comms,
@@ -25,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "panel";
-  version = "1.10.0";
+  version = "1.11.2";
   format = "wheel";
 
   # We fetch a wheel because it contains ~75 pre-built javascript dependencies
@@ -33,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     format = "wheel";
-    hash = "sha256-Fcnyu1hWep42oiOWyzh3bfd+sMxSzZqZzrt4QksDY8A=";
+    hash = "sha256-cPhdh6mZJ76reoRJR0Ys4C2+ZBzA6vrO1o5Qbla0K/U=";
     dist = "py3";
     python = "py3";
   };
@@ -51,7 +50,6 @@ buildPythonPackage (finalAttrs: {
     narwhals
     nh3
     packaging
-    pandas
     param
     pyviz-comms
     requests
