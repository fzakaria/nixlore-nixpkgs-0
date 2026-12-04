From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ty: 0.0.99 -> 0.0.100
Date: Fri, 04 Dec 2026 12:26:20 +0000
Message-ID: <597478.patch.98643fabb51d@nixpkgs.nixlore.dev>
In-Reply-To: <597478@nixpkgs.nixlore.dev>
References: <597478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597478/commits/98643fabb51ddd7a60081cee4c2ac43ad13e5510
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ty/compare/0.0.99...0.0.100

Changelog: https://github.com/astral-sh/ty/blob/0.0.100/CHANGELOG.md
(cherry picked from commit 8f250fe01b83656581a5734377b7610ba2758011)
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
