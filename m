From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/66] ty: 0.0.99 -> 0.0.100
Date: Mon, 30 Nov 2026 12:37:06 +0000
Message-ID: <595541.patch.8f250fe01b83@nixpkgs.nixlore.dev>
In-Reply-To: <595541@nixpkgs.nixlore.dev>
References: <595541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595541/commits/8f250fe01b83656581a5734377b7610ba2758011
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ty/compare/0.0.99...0.0.100

Changelog: https://github.com/astral-sh/ty/blob/0.0.100/CHANGELOG.md
(cherry picked from commit ff84f9cb9c0a610f8910ef98f7f69d46bd2c6857)
---
 pkgs/by-name/ty/ty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index e6028b5cbf66..86baeae2878c 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "0.0.99";
+  version = "0.0.100";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-Xfs82DP1AyAldmmwp5VMrwSXRMQwSfU6ZeWo12A5NEM=";
+    hash = "sha256-yluvKdY42utNPpF0is+t2CbR027i7DwiYc3uRnTzFF4=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=ty" ];
 
-  cargoHash = "sha256-N+xOMGpz1NIS7ZX/YwmJLCeK3/LEhXPGdUN2bZ7ZFR0=";
+  cargoHash = "sha256-BMu3CWvArrBryIJAUlGOnp17b3lBPhkEwiWQ43g4exU=";
 
   nativeBuildInputs = [
     installShellFiles
