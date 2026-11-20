From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] bazarr: 1.6.0 -> 1.6.1
Date: Fri, 20 Nov 2026 17:47:30 +0000
Message-ID: <590938.patch.68f6da4c3773@nixpkgs.nixlore.dev>
In-Reply-To: <590938@nixpkgs.nixlore.dev>
References: <590938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590938/commits/68f6da4c377365133b635714838c8128508fe9ba
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99b212d6c7fe7c484515a5579a1a7fb3652bb20b)
---
 pkgs/by-name/ba/bazarr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index b984bf389e43..2ef6fec81732 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -6,19 +6,19 @@
   lib,
   nix-update-script,
   nixosTests,
-  nodejs_22,
+  nodejs_24,
   python313Packages,
   unar,
 }:
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "bazarr";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "morpheus65535";
     repo = "bazarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r3H0JEcGYzQOTHVR/zONmtOIF+LnJd+qn2pcAj8vdOA=";
+    hash = "sha256-m9429gSt9xrA3N9w6eIBtHmQWOZDiRKIsu52fusQutU=";
   };
 
   dependencies = with python313Packages; [
@@ -74,9 +74,9 @@ python313Packages.buildPythonApplication (finalAttrs: {
 
       sourceRoot = "${finalAttrs.src.name}/frontend";
 
-      nodejs = nodejs_22;
+      nodejs = nodejs_24;
 
-      npmDepsHash = "sha256-cb++eqVtKZer9B1rwJ9WR4mZImnASeFU2MojgXAPWf4=";
+      npmDepsHash = "sha256-82hLGQBuymU7DhDn+aYQIay1cVR+d4E3nU+ZNhJ8xJ0=";
 
       nativeBuildInputs = [ dart-sass ];
 
