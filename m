From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mariadb_106: 10.6.24 -> 10.6.27
Date: Wed, 24 Jun 2026 07:31:16 +0000
Message-ID: <534838.patch.e161ccdd2e24@nixpkgs.nixlore.dev>
In-Reply-To: <534838@nixpkgs.nixlore.dev>
References: <534838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534838/commits/e161ccdd2e24f3ee6aa33a851042cf708df9707f
X-GitHub-Login: Conni2461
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
index 9c26ce8bb6e5..496471fde117 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -374,8 +374,8 @@ self: {
   # see https://mariadb.org/about/#maintenance-policy for EOLs
   mariadb_106 = self.callPackage generic {
     # Supported until 2026-07-06
-    version = "10.6.23";
-    hash = "sha256-uvS/N6BR6JLnFyTudSiRrbfPxpzSjQhzXDYH0wxpPCM=";
+    version = "10.6.27";
+    hash = "sha256-jrdq07Gz0UxWYRzMkQQoFB/lYWAEOBnmR0FgOF9pZl4=";
   };
   mariadb_1011 = self.callPackage generic {
     # Supported until 2028-02-16
