From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] superlu: 7.0.0 -> 7.0.1
Date: Sat, 04 Oct 2025 01:27:01 +0000
Message-ID: <448396.patch.7c30eb51bcd2@nixpkgs.nixlore.dev>
In-Reply-To: <448396@nixpkgs.nixlore.dev>
References: <448396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448396/commits/7c30eb51bcd2012e4fb12a7fc42c16a39ebdfe29
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xiaoyeli/superlu/compare/v7.0.0...v7.0.1
ChangeLog: https://github.com/xiaoyeli/superlu/releases/tag/v7.0.1
---
 pkgs/by-name/su/superlu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superlu/package.nix b/pkgs/by-name/su/superlu/package.nix
index 13c8a51830ca..96efcd9c83a1 100644
--- a/pkgs/by-name/su/superlu/package.nix
+++ b/pkgs/by-name/su/superlu/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlu";
-  version = "7.0.0";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "xiaoyeli";
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     # * <https://github.com/xiaoyeli/superlu/blob/0bbd6571bd839d866bff6a8ff1eaa812a8c31463/License.txt#L32-L65>
     # * <https://salsa.debian.org/science-team/superlu/-/blob/0acab1b41f332f2f2e3b0b5d28ba7fc9f7539533/debian/copyright>
     postFetch = "rm $out/SRC/mc64ad.* $out/DOC/*.pdf";
-    hash = "sha256-iJiVyY+/vr6kll8FCunvZ8rKBj+w+Rnj4F696XW9xFc=";
+    hash = "sha256-MiQPhYIGZbvmtpIojrNzTG4Xao7lc4Ks/FtxlfdAKmQ=";
   };
 
   patches = [
