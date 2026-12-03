From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] git-branchless: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:33 +0000
Message-ID: <597089.patch.e61592b90b14@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/e61592b90b1432ae3f3c2a5637fec709059355bb
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-branchless/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index c1b2f34a3db3..39d945745e10 100644
--- a/pkgs/by-name/gi/git-branchless/package.nix
+++ b/pkgs/by-name/gi/git-branchless/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   rustPlatform,
   libgit2,
-  libz,
+  zlib,
   sqlite,
   stdenv,
   versionCheckHook,
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     ncurses
     libgit2
-    libz
+    zlib
     openssl
     sqlite
   ];
