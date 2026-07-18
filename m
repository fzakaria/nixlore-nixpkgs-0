From: "Fadosue" <fadouse@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egl-wayland, egl-wayland2: update to latest upstream commits
Date: Sat, 18 Jul 2026 09:03:55 +0000
Message-ID: <543165.patch.744df31486df@nixpkgs.nixlore.dev>
In-Reply-To: <543165@nixpkgs.nixlore.dev>
References: <543165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543165/commits/744df31486df7d835fc8efd74b08e0f335e5ff1c
X-GitHub-Login: Fadouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent (OpenAI GPT-5.2)
---
 pkgs/by-name/eg/egl-wayland/package.nix  | 6 +++---
 pkgs/by-name/eg/egl-wayland2/package.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/eg/egl-wayland/package.nix b/pkgs/by-name/eg/egl-wayland/package.nix
index 0b22acd905c8..c76c166a71fb 100644
--- a/pkgs/by-name/eg/egl-wayland/package.nix
+++ b/pkgs/by-name/eg/egl-wayland/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "egl-wayland";
-  version = "1.1.21";
+  version = "1.1.21-unstable-2026-01-06";
 
   outputs = [
     "out"
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "egl-wayland";
-    tag = finalAttrs.version;
-    hash = "sha256-a98DzmzCG6DlLJ1HCl/LeD21Q7yyNbTce1poOoAnTjA=";
+    rev = "a557bed172dcd7ba379095f784d047202281c0de";
+    hash = "sha256-zRL2hzh2ZRE4ZhvG3+OvreRhwY7JEwOrisFVK38Uu4w=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/eg/egl-wayland2/package.nix b/pkgs/by-name/eg/egl-wayland2/package.nix
index 5af0b014e10a..bec7246be940 100644
--- a/pkgs/by-name/eg/egl-wayland2/package.nix
+++ b/pkgs/by-name/eg/egl-wayland2/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "egl-wayland2";
-  version = "1.0.1";
+  version = "1.0.1-unstable-2026-07-07";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "egl-wayland2";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Udr+tihx/Si2ynFyM1FW2CIUgTg9SQn7AgrOPpGTxpY=";
+    rev = "b2834a6c05ea0892edf1aaf15f0f0d72418a2a0f";
+    hash = "sha256-sYknMcjFLFHFb3lw5XgTLWBWPXawn5mjpyZTf7ZxLlk=";
   };
 
   depsBuildBuild = [
