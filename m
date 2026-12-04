From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] git-branchless: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:22 +0000
Message-ID: <597288.patch.d0339b180b3f@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/d0339b180b3fb899a71822e818ea7abefeeac842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e61592b90b1432ae3f3c2a5637fec709059355bb)
---
 pkgs/by-name/gi/git-branchless/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index 9176f5389bb9..0de88a15f504 100644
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
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     ncurses
     libgit2
-    libz
+    zlib
     openssl
     sqlite
   ];
