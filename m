From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/42] inko: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:31 +0000
Message-ID: <597288.patch.d242c1a50171@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/d242c1a5017179435c0aca76de319a6e7ecff6e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 616ce6bf177d097cc2f885f9ab09f945eb0cd624)
---
 pkgs/by-name/in/inko/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
index 0926cf00221d..ea68ebd95668 100644
--- a/pkgs/by-name/in/inko/package.nix
+++ b/pkgs/by-name/in/inko/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   llvm,
   libffi,
-  libz,
+  zlib,
   libxml2,
   ncurses,
   stdenv,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libffi
-    libz
+    zlib
     libxml2
     ncurses
     (lib.getLib stdenv.cc.cc)
