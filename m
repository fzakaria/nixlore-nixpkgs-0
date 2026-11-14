From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_1011: 10.11.18 -> 10.11.19
Date: Sat, 14 Nov 2026 11:12:04 +0000
Message-ID: <588085.patch.080cbfd4f47f@nixpkgs.nixlore.dev>
In-Reply-To: <588085@nixpkgs.nixlore.dev>
References: <588085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588085/commits/080cbfd4f47f0b12f8edeb2dde49471616c40854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/docs/release-notes/community-server/10.11/10.11.19

(cherry picked from commit 193672eb7db5fc15e1104a813a63098f37a1802d)
---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 6d100f4ac718..500e8fc08cb8 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -404,8 +404,8 @@ self: {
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
