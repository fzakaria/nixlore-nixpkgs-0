From: "aln730" <arnavgawas707@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocksdb: 10.10.1 -> 11.0.4
Date: Sun, 12 Jul 2026 16:07:36 +0000
Message-ID: <541089.patch.6974d9f5a70c@nixpkgs.nixlore.dev>
In-Reply-To: <541089@nixpkgs.nixlore.dev>
References: <541089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541089/commits/6974d9f5a70cbcdd4b608c59b9f830ee37e8ca6b
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/ro/rocksdb/package.nix | 5 +++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 09a2d77eebc9..16a0bd701891 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1463,6 +1463,12 @@
     githubId = 60479013;
     name = "Alma Cemerlic";
   };
+  aln730 = {
+    email = "arnsg730@proton.me";
+    github = "aln730";
+    githubId = 94751172;
+    name = "AGawas";
+  };
   Alper-Celik = {
     email = "alper@alper-celik.dev";
     name = "Alper Çelik";
diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 0162fa8da010..f5e3a3b31064 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocksdb";
-  version = "10.10.1";
+  version = "11.0.4";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "rocksdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=";
+    hash = "sha256-j7+IXVyQGDNE2xHGn4iaZv5v2ez/jnOBU0qwhr08ATU=";
   };
 
   patches = lib.optional (
@@ -131,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       adev
+      aln730
     ];
   };
 })
