From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] ivm: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:32 +0000
Message-ID: <597288.patch.a08b6c56f2b4@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/a08b6c56f2b43dfcf3fbff2d1c2aaa8695d483a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33c35aebe4aa53922957fd186e2f8b2e7f626cd3)
---
 pkgs/by-name/iv/ivm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/iv/ivm/package.nix b/pkgs/by-name/iv/ivm/package.nix
index 5291768b236a..68410424e3ca 100644
--- a/pkgs/by-name/iv/ivm/package.nix
+++ b/pkgs/by-name/iv/ivm/package.nix
@@ -7,7 +7,7 @@
   llvm,
   stdenv,
   libffi,
-  libz,
+  zlib,
   libxml2,
   ncurses,
   nix-update-script,
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix LIBRARY_PATH : ${
         lib.makeLibraryPath [
           libffi
-          libz
+          zlib
           libxml2
           ncurses
         ]
