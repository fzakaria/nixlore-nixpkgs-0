From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mariadb_106: 10.6.24 -> 10.6.27
Date: Tue, 23 Jun 2026 18:02:26 +0000
Message-ID: <534684.patch.d30ce91effef@nixpkgs.nixlore.dev>
In-Reply-To: <534684@nixpkgs.nixlore.dev>
References: <534684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534684/commits/d30ce91effef97f43f6c7760aeaded0af74d7b54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://mariadb.com/docs/release-notes/community-server/10.6/10.6.25
- https://mariadb.com/docs/release-notes/community-server/10.6/10.6.26
- https://mariadb.com/docs/release-notes/community-server/10.6/10.6.27

(cherry picked from commit 9ce3ec1b92c7922f57fbecc673c07c3de28df792)
---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 4f44473df795..d68105b9857d 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -382,8 +382,8 @@ self: {
   # see https://mariadb.org/about/#maintenance-policy for EOLs
   mariadb_106 = self.callPackage generic {
     # Supported until 2026-07-06
-    version = "10.6.24";
-    hash = "sha256-SeK63GdFcMhg48t6LAFhJKpmKMlfMBMwMEEeXImqFy8=";
+    version = "10.6.27";
+    hash = "sha256-jrdq07Gz0UxWYRzMkQQoFB/lYWAEOBnmR0FgOF9pZl4=";
   };
   mariadb_1011 = self.callPackage generic {
     # Supported until 2028-02-16
