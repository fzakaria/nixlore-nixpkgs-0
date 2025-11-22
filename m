From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sql-migrate: 1.8.0 -> 1.8.1
Date: Sat, 22 Nov 2025 00:50:41 +0000
Message-ID: <463889.patch.03b1aae6966b@nixpkgs.nixlore.dev>
In-Reply-To: <463889@nixpkgs.nixlore.dev>
References: <463889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463889/commits/03b1aae6966b033f6bbbfe0f5acdb92278cd3dd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-migrate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
index 3d84128bf142..5fd03cda9c0f 100644
--- a/pkgs/by-name/sq/sql-migrate/package.nix
+++ b/pkgs/by-name/sq/sql-migrate/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "sql-migrate";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "rubenv";
     repo = "sql-migrate";
     tag = "v${version}";
-    hash = "sha256-zk1ryQSjmO1ziZvMeb3BOb5rvZWgbZm39Sz1N9dJ8dM=";
+    hash = "sha256-hq0qpg9KE7Gb8W5ur1kKSFGJOwsUujIuc+XUykdgEQ0=";
   };
 
-  vendorHash = "sha256-p/7oKqvbCNWom9q6UaY89GZ4sv0hx1IuzCIw0CH1EwQ=";
+  vendorHash = "sha256-+2Sr/1SJwyUnSgmLGdqnw24wwndHwtwsFGanX6aVVKU=";
 
   meta = {
     description = "SQL Schema migration tool for Go. Based on gorp and goose";
