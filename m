From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] git-cliff: libz -> zlib
Date: Sun, 06 Dec 2026 01:23:36 +0000
Message-ID: <598159.patch.956dd04b81d2@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/956dd04b81d25ea36212757bca52b6a6a7fbb37e
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc91d89d9599851d7fdd2797f0b87d560068e7b1)
---
 pkgs/by-name/gi/git-cliff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-cliff/package.nix b/pkgs/by-name/gi/git-cliff/package.nix
index 826784a7a7fe..08ce050f8ec0 100644
--- a/pkgs/by-name/gi/git-cliff/package.nix
+++ b/pkgs/by-name/gi/git-cliff/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
   pkg-config,
   libgit2,
-  libz,
+  zlib,
   zstd,
 }:
 
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libgit2
-    libz
+    zlib
     zstd
   ];
 
