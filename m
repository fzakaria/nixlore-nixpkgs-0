From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] git-cliff: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:35 +0000
Message-ID: <597089.patch.cc91d89d9599@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/cc91d89d9599851d7fdd2797f0b87d560068e7b1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-cliff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-cliff/package.nix b/pkgs/by-name/gi/git-cliff/package.nix
index 7db48b5914ec..9aa4bd26127d 100644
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
 
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libgit2
-    libz
+    zlib
     zstd
   ];
 
