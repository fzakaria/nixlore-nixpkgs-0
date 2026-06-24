From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.melange:_6.0.1_=E2=86=92_7.0.0?=
Date: Wed, 24 Jun 2026 14:16:18 +0000
Message-ID: <534964.patch.349aac2878df@nixpkgs.nixlore.dev>
In-Reply-To: <534964@nixpkgs.nixlore.dev>
References: <534964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534964/commits/349aac2878df1969caa7aadd6ab055188f535560
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ce1578804eecf27a1492edad47cd0e7a17cede3)
---
 pkgs/development/tools/ocaml/melange/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
index 6e0139729635..ded48ecac77b 100644
--- a/pkgs/development/tools/ocaml/melange/default.nix
+++ b/pkgs/development/tools/ocaml/melange/default.nix
@@ -21,15 +21,20 @@
 let
   pname = "melange";
   versionHash =
-    if lib.versionAtLeast ocaml.version "5.4" then
+    if lib.versionAtLeast ocaml.version "5.5" then
       {
-        version = "6.0.1-54";
-        hash = "sha256-bV5TD8qlLt7wQdm9W0TyhDDBFFo/PdJXGgiscnsBFmc=";
+        version = "7.0.0-55";
+        hash = "sha256:f71d2910599c230506efe01f43e02d16d4468fdaea34b537e9e3dfd7383cdf56";
+      }
+    else if lib.versionAtLeast ocaml.version "5.4" then
+      {
+        version = "7.0.0-54";
+        hash = "sha256:cb78172b329c1a0a1c120801d2b915c03c83d2027014ba88416e7cafc1251a7c";
       }
     else if lib.versionAtLeast ocaml.version "5.3" then
       {
-        version = "6.0.1-53";
-        hash = "sha256-e1/RIsFsKeAbc2wgQf1Hhta+nyAXIuEP7uatXrU9cLs=";
+        version = "7.0.0-53";
+        hash = "sha256:2b3d94a770d1ce7d9cf43a83c1e61e176b0a13b7472c166bb6856121b5bd6e64";
       }
     else if lib.versionAtLeast ocaml.version "5.2" then
       {
