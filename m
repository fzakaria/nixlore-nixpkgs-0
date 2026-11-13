From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_1011: 10.11.18 -> 10.11.19
Date: Fri, 13 Nov 2026 13:26:49 +0000
Message-ID: <587677.patch.193672eb7db5@nixpkgs.nixlore.dev>
In-Reply-To: <587677@nixpkgs.nixlore.dev>
References: <587677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587677/commits/193672eb7db5fc15e1104a813a63098f37a1802d
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/docs/release-notes/community-server/10.11/10.11.19
---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 5b410f5c56a9..bbc5b851f1e2 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -415,8 +415,8 @@ self: {
   };
   mariadb_1011 = self.callPackage generic {
     # Supported until 2028-02-16
-    version = "10.11.18";
-    hash = "sha256-pGhSxoB1vnwxx7M/7iM8W1oAyMKBF/UgTRJOTy/Vb6g=";
+    version = "10.11.19";
+    hash = "sha256-uOVD7mnTgPsc/VYyJvSeD+luTWfnt6kEXuUUoWjtIGY=";
   };
   mariadb_114 = self.callPackage generic {
     # Supported until 2029-05-29
