From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] ivm: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:43 +0000
Message-ID: <597089.patch.33c35aebe4aa@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/33c35aebe4aa53922957fd186e2f8b2e7f626cd3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
