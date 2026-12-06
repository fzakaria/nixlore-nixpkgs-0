From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs{,-frontend,collaboration-server,yhub-server}: 6.1.0 -> 6.1.1
Date: Sun, 06 Dec 2026 18:32:14 +0000
Message-ID: <598408.patch.bb7db5b38ecd@nixpkgs.nixlore.dev>
In-Reply-To: <598408@nixpkgs.nixlore.dev>
References: <598408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598408/commits/bb7db5b38ecd5c7a3763b5606f1d4ee8fdbb37ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/suitenumerique/docs/releases/tag/v6.1.1
(cherry picked from commit 80621a758e213286f7fef7b5d64cc515fedc06e6)
---
 .../la/lasuite-docs-collaboration-server/package.nix        | 6 +++---
 pkgs/by-name/la/lasuite-docs-frontend/package.nix           | 6 +++---
 pkgs/by-name/la/lasuite-docs-yhub-server/package.nix        | 6 +++---
 pkgs/by-name/la/lasuite-docs/package.nix                    | 4 ++--
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index b3c1bce5cc9d..fe6d4a6011ec 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -13,20 +13,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-collaboration-server";
-  version = "6.1.0";
+  version = "6.1.1";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
+    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-HFKvnYr74cA0KKlhbRenEIIK7ER+Xrvtr6zBJ7yQ9lc=";
+    hash = "sha256-z7AW5N1Qkz+YU7wawp1C+sAWggVtEDe5LnrN746wKHc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
index 195f59fe0a7d..1d66086322ec 100644
--- a/pkgs/by-name/la/lasuite-docs-frontend/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
@@ -12,20 +12,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-frontend";
-  version = "6.1.0";
+  version = "6.1.1";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
+    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-HFKvnYr74cA0KKlhbRenEIIK7ER+Xrvtr6zBJ7yQ9lc=";
+    hash = "sha256-z7AW5N1Qkz+YU7wawp1C+sAWggVtEDe5LnrN746wKHc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
index 15a24555fb60..2504e4f84751 100644
--- a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-yhub-server";
-  version = "6.1.0";
+  version = "6.1.1";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
+    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
   };
 
   strictDeps = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/yhub-server/yarn.lock";
-    hash = "sha256-OSGTfwVnQ8MVV4GRuj9O5zY1/C8LyMbdybj1SqQB/Qg=";
+    hash = "sha256-UyrS9tenQQWsYXOh9pZS3Oj6zd7jo+mN32ox1H+7Y9I=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 0f322b396e7e..ace3e1e9d3c9 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -11,12 +11,12 @@
   yarnConfigHook,
 }:
 let
-  version = "6.1.0";
+  version = "6.1.1";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
+    hash = "sha256-dWVDTuvg/JRPCCLFJyVFO2997nR2tjPdSoj19qJCGJE=";
   };
 
   mail-templates = stdenv.mkDerivation {
