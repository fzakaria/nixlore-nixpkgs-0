From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ty: 0.0.100 -> 0.0.107
Date: Fri, 04 Dec 2026 12:26:21 +0000
Message-ID: <597478.patch.528b75f27f54@nixpkgs.nixlore.dev>
In-Reply-To: <597478@nixpkgs.nixlore.dev>
References: <597478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597478/commits/528b75f27f54298027d3367b4d64f0c7d9bbf94b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ty/compare/0.0.100...0.0.107

Changelog: https://github.com/astral-sh/ty/blob/0.0.107/CHANGELOG.md
(cherry picked from commit 5ac381ec36ad43c2cde332a5481e5341cac9f3f0)
---
 pkgs/by-name/ty/ty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 86baeae2878c..5b3f0ee92823 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "0.0.100";
+  version = "0.0.107";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-yluvKdY42utNPpF0is+t2CbR027i7DwiYc3uRnTzFF4=";
+    hash = "sha256-mh1USHmGUnN08IK30lyrDizCX+rYtCm9yrg2+8rVmaQ=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=ty" ];
 
-  cargoHash = "sha256-BMu3CWvArrBryIJAUlGOnp17b3lBPhkEwiWQ43g4exU=";
+  cargoHash = "sha256-lm/RKP0vi7H4aAAugUbc0toQ+2EIpzUj+tCJkavLDTs=";
 
   nativeBuildInputs = [
     installShellFiles
