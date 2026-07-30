From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glusterfs: fuse -> fuse3
Date: Thu, 30 Jul 2026 01:56:29 +0000
Message-ID: <547278.patch.4907dd61418b@nixpkgs.nixlore.dev>
In-Reply-To: <547278@nixpkgs.nixlore.dev>
References: <547278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547278/commits/4907dd61418b5094892d84e40699698e5b075dfb
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glusterfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glusterfs/package.nix b/pkgs/by-name/gl/glusterfs/package.nix
index b8bae4bc7c0f..cbe98c3ffbac 100644
--- a/pkgs/by-name/gl/glusterfs/package.nix
+++ b/pkgs/by-name/gl/glusterfs/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fuse,
+  fuse3,
   bison,
   flex,
   openssl,
@@ -52,7 +52,7 @@ let
   #       can help with finding new Python scripts.
 
   buildInputs = [
-    fuse
+    fuse3
     openssl
     ncurses
     readline
