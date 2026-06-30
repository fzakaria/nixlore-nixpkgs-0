From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] autotier: update rocksdb dependency
Date: Tue, 30 Jun 2026 15:41:14 +0000
Message-ID: <537105.patch.5d45052b6a15@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/5d45052b6a150d13f2e60f09efa4f128b27bc999
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* pin rocksdb to `rocksdb_10_10`

Related to: #536878
---
 pkgs/by-name/au/autotier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
index 77a5eb87119f..4496660e8567 100644
--- a/pkgs/by-name/au/autotier/package.nix
+++ b/pkgs/by-name/au/autotier/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   pkg-config,
-  rocksdb,
+  rocksdb_10_10,
   boost,
   fuse3,
   lib45d,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.EXTRA_CFLAGS = "-std=c++20 -fno-char8_t";
 
   buildInputs = [
-    rocksdb
+    rocksdb_10_10
     boost
     fuse3
     lib45d
