From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unixodbcDrivers.mariadb: add hythera as maintainer
Date: Thu, 09 Apr 2026 16:07:32 +0000
Message-ID: <508355.patch.11737cb0a430@nixpkgs.nixlore.dev>
In-Reply-To: <508355@nixpkgs.nixlore.dev>
References: <508355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508355/commits/11737cb0a4307728a7d8ca4c40798020bef8415b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 3e2bda487a73..80ce13b7d5fa 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -92,6 +92,7 @@
       description = "MariaDB ODBC database driver";
       homepage = "https://downloads.mariadb.org/connector-odbc/";
       license = lib.licenses.gpl2;
+      maintainers = with lib.maintainers; [ hythera ];
       platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
   });
