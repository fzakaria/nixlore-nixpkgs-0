From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] percona-xtrabackup: 8.4.0-4 -> 8.4.0-7
Date: Fri, 09 Oct 2026 12:43:29 +0000
Message-ID: <572111.patch.04f1981d39d4@nixpkgs.nixlore.dev>
In-Reply-To: <572111@nixpkgs.nixlore.dev>
References: <572111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572111/commits/04f1981d39d4b2b4a62a2904419c7972ceebb996
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.percona.com/percona-xtrabackup/8.4/release-notes/8.4.0-5.html
https://docs.percona.com/percona-xtrabackup/8.4/release-notes/8.4.0-6.html
https://docs.percona.com/percona-xtrabackup/8.4/release-notes/8.4.0-7.html
---
 pkgs/tools/backup/percona-xtrabackup/8_4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/percona-xtrabackup/8_4.nix b/pkgs/tools/backup/percona-xtrabackup/8_4.nix
index 28b21a7d7b8f..82bca0696e61 100644
--- a/pkgs/tools/backup/percona-xtrabackup/8_4.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/8_4.nix
@@ -3,8 +3,8 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "8.4.0-4";
-    hash = "sha256-ws+si8bpalL8y7l9W+R4B02GnnGOou50txtS6ktntP4=";
+    version = "8.4.0-7";
+    hash = "sha256-cDMWnk7SOZKnkjf+QVNAh69anr9Q9OSG89nm85tRhao=";
 
     # includes https://github.com/Percona-Lab/libkmip.git
     fetchSubmodules = true;
