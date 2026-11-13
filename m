From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lasuite-docs{,-frontend,-collaboration-server,-yhub-server}: 6.0.4 -> 6.1.0
Date: Fri, 13 Nov 2026 23:18:13 +0000
Message-ID: <587885.patch.555420f368aa@nixpkgs.nixlore.dev>
In-Reply-To: <587885@nixpkgs.nixlore.dev>
References: <587885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587885/commits/555420f368aa615c67211d1a58047216cbfd86b1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/suitenumerique/docs/releases/tag/v6.1.0
---
 .../la/lasuite-docs-collaboration-server/package.nix        | 6 +++---
 pkgs/by-name/la/lasuite-docs-frontend/package.nix           | 6 +++---
 pkgs/by-name/la/lasuite-docs-yhub-server/package.nix        | 6 +++---
 pkgs/by-name/la/lasuite-docs/package.nix                    | 6 +++---
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
index 44a4e6f23985..b3c1bce5cc9d 100644
--- a/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-collaboration-server/package.nix
@@ -13,20 +13,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-collaboration-server";
-  version = "6.0.4";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
+    hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-eCXK2M5Hrubpg23zJ/t25MuN+Q9LRchum4zFlMyLE80=";
+    hash = "sha256-HFKvnYr74cA0KKlhbRenEIIK7ER+Xrvtr6zBJ7yQ9lc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs-frontend/package.nix b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
index 36f3749e533b..195f59fe0a7d 100644
--- a/pkgs/by-name/la/lasuite-docs-frontend/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-frontend/package.nix
@@ -12,20 +12,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-frontend";
-  version = "6.0.4";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
+    hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-eCXK2M5Hrubpg23zJ/t25MuN+Q9LRchum4zFlMyLE80=";
+    hash = "sha256-HFKvnYr74cA0KKlhbRenEIIK7ER+Xrvtr6zBJ7yQ9lc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
index 330ed034e224..e983158f9b0d 100644
--- a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lasuite-docs-yhub-server";
-  version = "6.0.4";
+  version = "6.1.0";
 
   src = applyPatches {
     src = fetchFromGitHub {
       owner = "suitenumerique";
       repo = "docs";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
+      hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
     };
 
     patches = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/yhub-server/yarn.lock";
-    hash = "sha256-luqVKWLcWJ9IZC4V+dAgx8BhW4EFEWEYyXCH0x4w+FM=";
+    hash = "sha256-eoQ6LO+vqKd0HZGkI5Q0GU8CHLH+LN3yy2vM3bM4iPI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index e5d1184d14d3..0f322b396e7e 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -11,12 +11,12 @@
   yarnConfigHook,
 }:
 let
-  version = "6.0.4";
+  version = "6.1.0";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
+    hash = "sha256-H43DGVYqUnhi3K7hKZhJBZ5Lfx2RczB7S9yO8Oe19ZQ=";
   };
 
   mail-templates = stdenv.mkDerivation {
@@ -29,7 +29,7 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/src/mail/yarn.lock";
-      hash = "sha256-I0Cr+VIjGmvKcFSM5GJ1je0djXXf1qG58UmwXyUkMjA=";
+      hash = "sha256-cTlRkj5hplrYi+qzldd3JCdj6cZm41LrICAcmhla+Ms=";
     };
 
     nativeBuildInputs = [
