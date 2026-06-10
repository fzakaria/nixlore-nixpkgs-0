From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] percona-xtrabackup_8_0: 8.0.35-34 -> 8.0.35-36
Date: Wed, 10 Jun 2026 19:23:18 +0000
Message-ID: <530483.patch.4b8fa6555f66@nixpkgs.nixlore.dev>
In-Reply-To: <530483@nixpkgs.nixlore.dev>
References: <530483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530483/commits/4b8fa6555f66ca452a32afe2d238a461632cabaa
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.percona.com/percona-xtrabackup/8.0/release-notes/8.0/8.0.35-36.0.html

Not-cherry-picked-because: Dropped on 26.05, unstable already
---
 pkgs/tools/backup/percona-xtrabackup/8_0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/percona-xtrabackup/8_0.nix b/pkgs/tools/backup/percona-xtrabackup/8_0.nix
index 5136aed309df..cc04fc7f5eeb 100644
--- a/pkgs/tools/backup/percona-xtrabackup/8_0.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/8_0.nix
@@ -3,8 +3,8 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "8.0.35-34";
-    hash = "sha256-DqjDBLSQqlWazWJjdb+n7RwqSe/OMlZI2ca/JNTX2W8=";
+    version = "8.0.35-36";
+    hash = "sha256-5PCIsQMx5xMdI1CwbcaPWZd8HEd1tsFVSKy6+xTWdSI=";
 
     # includes https://github.com/Percona-Lab/libkmip.git
     fetchSubmodules = true;
