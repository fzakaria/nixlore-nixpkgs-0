From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.odoc:_3.1.0_=E2=86=92_3.2.1?=
Date: Thu, 28 May 2026 06:45:38 +0000
Message-ID: <525120.patch.3300636ab312@nixpkgs.nixlore.dev>
In-Reply-To: <525120@nixpkgs.nixlore.dev>
References: <525120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525120/commits/3300636ab312ef7b939bd3b5647ad01a001d4466
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odoc-parser/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/odoc-parser/default.nix b/pkgs/development/ocaml-modules/odoc-parser/default.nix
index 1e23649ac3b2..cac3a548369f 100644
--- a/pkgs/development/ocaml-modules/odoc-parser/default.nix
+++ b/pkgs/development/ocaml-modules/odoc-parser/default.nix
@@ -6,12 +6,15 @@
   astring,
   result,
   camlp-streams,
-  version ? if lib.versionAtLeast ocaml.version "4.08" then "3.1.0" else "2.4.4",
+  version ? "3.2.1",
 }:
 
 let
   param =
     {
+      "3.2.1" = {
+        sha256 = "sha256-1F6xJVFIOf2awncCu0k40bTztpeOmxarlnPqBnJFr/w=";
+      };
       "3.1.0" = {
         sha256 = "sha256-NVs8//STSQPLrti1HONeMz6GCZMtIwKUIAqfLUL/qRQ=";
       };
