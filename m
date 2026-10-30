From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2repro: 0-unstable-2026-09-27 -> 0-unstable-2026-10-07
Date: Fri, 30 Oct 2026 13:39:18 +0000
Message-ID: <580986.patch.c2fae3bca716@nixpkgs.nixlore.dev>
In-Reply-To: <580986@nixpkgs.nixlore.dev>
References: <580986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580986/commits/c2fae3bca7167bdd5713baa258d6965cfba5b4e7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2repro/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/q2/q2repro/package.nix b/pkgs/by-name/q2/q2repro/package.nix
index a08127a318be..97f7afe54294 100644
--- a/pkgs/by-name/q2/q2repro/package.nix
+++ b/pkgs/by-name/q2/q2repro/package.nix
@@ -9,7 +9,7 @@
   libpng,
   libjpeg,
   curl,
-  SDL2,
+  sdl3,
   openal-soft,
   libGL,
   fmt,
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "q2repro";
-  version = "0-unstable-2026-09-27";
+  version = "0-unstable-2026-10-07";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,14 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Paril";
     repo = "q2repro";
-    rev = "e6b9273672a1d6ea65038ce9033979b25f1b94be";
+    rev = "2f77156bc0a98e62a866043af7a3ee01a75b48af";
     fetchSubmodules = true;
-    hash = "sha256-PeA2EuA7XBH9fhorkPtMD6UvHgajYwMtf8MRBXnCr28=";
+    hash = "sha256-x4q5c2BJaY9+2ujEdQwpWe6KmdOk6fEt4Bm7Y0l+teg=";
   };
 
   # build date and rev number is displayed in the game's console
-  revCount = "4613"; # git rev-list --count ${src.rev}
-  env.SOURCE_DATE_EPOCH = "1790475158"; # git show -s --format=%ct ${src.rev}
+  revCount = "4621"; # git rev-list --count ${src.rev}
+  env.SOURCE_DATE_EPOCH = "1791403645"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs = [
     meson
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libjpeg
     curl
-    SDL2
+    sdl3
     libGL
     ffmpeg
     openal-soft
