From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mariadb_114: 11.4.9 -> 11.4.12
Date: Wed, 24 Jun 2026 07:31:18 +0000
Message-ID: <534838.patch.8f78c941e8be@nixpkgs.nixlore.dev>
In-Reply-To: <534838@nixpkgs.nixlore.dev>
References: <534838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534838/commits/8f78c941e8be75ae860ce6944e7abc226f682f5e
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://mariadb.com/docs/release-notes/community-server/11.4/11.4.10
- https://mariadb.com/docs/release-notes/community-server/11.4/11.4.11
- https://mariadb.com/docs/release-notes/community-server/11.4/11.4.12

(cherry picked from commit 0fe0c7d6ad5fcf6c6ec289c762e77c736938e9e3)
---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 493351935fdf..4038823ed0f9 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -396,8 +396,8 @@ self: {
   };
   mariadb_114 = self.callPackage generic {
     # Supported until 2029-05-29
-    version = "11.4.8";
-    hash = "sha256-UvpNyixfgK/BZn1SOifAYXbZhTIpimsMMe1zUF9J4Vw=";
+    version = "11.4.12";
+    hash = "sha256-WreIPbUZv86/3SqsCbxVRKEs4yjznt1G0L8BaQYV72w=";
   };
   mariadb_118 = self.callPackage generic {
     # Supported until 2028-06-04
