From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildComposerProject: Drop moreutils dependency
Date: Wed, 16 Jul 2025 15:29:41 +0000
Message-ID: <425818.patch.3b64f1c2850c@nixpkgs.nixlore.dev>
In-Reply-To: <425818@nixpkgs.nixlore.dev>
References: <425818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425818/commits/3b64f1c2850cf32328fd2a36340a0af331f4e5fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2de11e1e9620fb7695abc3d8f40ae0b0f3dea444)
---
 pkgs/build-support/php/builders/v1/hooks/default.nix | 4 ----
 pkgs/build-support/php/builders/v2/hooks/default.nix | 3 ---
 2 files changed, 7 deletions(-)

diff --git a/pkgs/build-support/php/builders/v1/hooks/default.nix b/pkgs/build-support/php/builders/v1/hooks/default.nix
index d10ff7806727..d04d57725dc8 100644
--- a/pkgs/build-support/php/builders/v1/hooks/default.nix
+++ b/pkgs/build-support/php/builders/v1/hooks/default.nix
@@ -3,7 +3,6 @@
   makeSetupHook,
   jq,
   writeShellApplication,
-  moreutils,
   cacert,
   buildPackages,
 }:
@@ -20,7 +19,6 @@ in
     name = "composer-repository-hook.sh";
     propagatedBuildInputs = [
       jq
-      moreutils
       cacert
     ];
     substitutions = {
@@ -32,7 +30,6 @@ in
     name = "composer-install-hook.sh";
     propagatedBuildInputs = [
       jq
-      moreutils
       cacert
     ];
     substitutions = {
@@ -47,7 +44,6 @@ in
     name = "composer-with-plugin-vendor-hook.sh";
     propagatedBuildInputs = [
       jq
-      moreutils
       cacert
     ];
     substitutions = {
diff --git a/pkgs/build-support/php/builders/v2/hooks/default.nix b/pkgs/build-support/php/builders/v2/hooks/default.nix
index e4d6dcd8ffc7..fad926efcf5f 100644
--- a/pkgs/build-support/php/builders/v2/hooks/default.nix
+++ b/pkgs/build-support/php/builders/v2/hooks/default.nix
@@ -3,7 +3,6 @@
   makeSetupHook,
   jq,
   writeShellApplication,
-  moreutils,
   cacert,
   buildPackages,
 }:
@@ -20,7 +19,6 @@ in
     name = "composer-vendor-hook.sh";
     propagatedBuildInputs = [
       jq
-      moreutils
       cacert
     ];
     substitutions = {
@@ -32,7 +30,6 @@ in
     name = "composer-install-hook.sh";
     propagatedBuildInputs = [
       jq
-      moreutils
       cacert
     ];
     substitutions = {
