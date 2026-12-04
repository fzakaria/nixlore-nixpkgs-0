From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/42] git-absorb: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:21 +0000
Message-ID: <597288.patch.b25413b2b8d1@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/b25413b2b8d16d8f7d18f0c560c9c46ba57a3afd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c1896068366fd5098df9db3798b2793e5bff390)
---
 pkgs/by-name/gi/git-absorb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-absorb/package.nix b/pkgs/by-name/gi/git-absorb/package.nix
index 43afc6408275..4c9a5803ecbb 100644
--- a/pkgs/by-name/gi/git-absorb/package.nix
+++ b/pkgs/by-name/gi/git-absorb/package.nix
@@ -9,7 +9,7 @@
   which,
   pkg-config,
   libgit2,
-  libz,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libgit2
-    libz
+    zlib
   ];
 
   postInstall = ''
